DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales(
 transactions_id INT PRIMARY KEY,
 sale_date	DATE,
 sale_time	TIME,
 customer_id INT,	
 gender VARCHAR(15),
 age INT,
 category VARCHAR(50),
 quantity INT,
 price_per_unit NUMERIC(10,2),
 cogs	NUMERIC(10,2),
 total_sale NUMERIC(10,2)
);


-- Import the CSV file into retail_sales before running the queries below

--VIEW DATA
SELECT * FROM retail_sales
LIMIT 5;

--COUNT TOTAL RECORDS

SELECT COUNT(*) FROM retail_sales;

--CHECK TABLE STRUCTURE

SELECT
	COLUMN_NAME,
	DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'retail_sales';

--CHECK UNIQUE CATEGORY

SELECT DISTINCT category FROM retail_sales;

--CHECK DATE RANGE

SELECT MIN(sale_date) AS min_date,
       MAX(sale_date) AS max_date
FROM retail_sales;
-----------------------------------------------------------------------------
----DATA CLEANING-----
-----------------------------------------------------------------------------

SELECT * FROM retail_sales;

-- CHECKING MISSING VALUES
SELECT * FROM retail_saLes
WHERE transactions_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR customer_id IS NULL
    OR gender IS NULL
     OR age IS NULL
    OR category IS NULL
    OR quantity IS NULL
   OR price_per_unit IS NULL
	OR cogs IS NULL
    OR total_sale IS NULL;

--Count Null value
SELECT COUNT(*) FROM retail_saLes
WHERE transactions_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR customer_id IS NULL
    OR gender IS NULL
     OR age IS NULL
    OR category IS NULL
    OR quantity IS NULL
   OR price_per_unit IS NULL
	OR cogs IS NULL
    OR total_sale IS NULL;

--REMOVE NULL VALUES
DELETE   FROM retail_sales
WHERE transactions_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR customer_id IS NULL
    OR gender IS NULL
     OR age IS NULL
    OR category IS NULL
    OR quantity IS NULL
   OR price_per_unit IS NULL
	OR cogs IS NULL
    OR total_sale IS NULL;

--CHECK DUPLICATE VALUES

SELECT transactions_id, COUNT(*) AS duplicate_value
FROM retail_sales 
GROUP BY transactions_id
HAVING COUNT(*) >1;

---AFTER CLEANING TOTAL RECORDS

SELECT COUNT(*) AS final_record
FROM retail_sales;

----------------------------------------------------------------------------------------
--BASIC DATA ANALYSIS
----------------------------------------------------------------------------------------

-- 1. Find Total Transactions

SELECT COUNT(*) AS final_records
FROM retail_sales;

-- 2. Find Total Revenue
SELECT SUM(total_sale) AS total_revenue
FROM retail_sales;

SELECT * FROM retail_sales
-- 3. Find Total Unique Customers
SELECT COUNT(DISTINCT customer_id) AS unique_customer
FROM retail_sales;

-- 4. Find Total Quantity Sold

SELECT SUM(quantity) AS total_quantity_sold
FROM retail_sales;

-- 5. Find Highest and Lowest Transaction

SELECT 
  MAX(total_sale) AS highest_sale,
  MIN(total_sale) AS lowest_sale
FROM retail_sales;
-----------------------------------------------------------------------------------------
-- 35 BUSINESS QUESTIONS
-----------------------------------------------------------------------------------------

-- LEVEL 1: BASIC DATA EXPLORATION

-- Question 1: Retrieve all records
SELECT * 
FROM retail_sales;

-- Question 2: Find the total number of transactions
SELECT COUNT(*) AS total_transaction
FROM retail_sales;

-- Question 3: Find all unique product categories
SELECT DISTINCT category AS unique_product_category
FROM retail_sales;

-- Question 4: Find the total number of unique customers
    SELECT COUNT(DISTINCT customer_id)
	FROM retail_sales;
	
-- Question 5: Find the minimum and maximum customer age
SELECT 
   MAX(age) AS maximum_age,
   MIN(age) AS minimum_age
FROM retail_sales;

-- Question 6: Find the first and last sale date

SELECT 
   MIN(sale_date) AS first_sale_date,
   MAX(sale_date) AS last_sale_date
FROM retail_sales;

-- Question 7: Find the highest transaction amount
SELECT MAX(total_sale) AS highest_ampunt
FROM retail_sales;

-- Question 8: Find the lowest transaction amount

SELECT MIN(total_sale) AS lowest_amount
FROM retail_sales;

-----------------------------------------------------------------------------------
-- LEVEL 2: FILTERING AND SORTING
-----------------------------------------------------------------------------------

-- Question 9: Find all transactions from the Beauty category

SELECT * FROM retail_sales
WHERE category ='Beauty';

-- Question 10: Find customers older than 40

SELECT * FROM retail_sales
WHERE age >40;

-- Question 11: Find transactions where total sale is greater than 1,000

SELECT * FROM retail_sales
WHERE total_sale >1000;

-- Question 12: Find transactions between two specific dates (2022-11-01 to 2022-11-30)

SELECT * FROM retail_sales
   WHERE sale_date 
      BETWEEN '2022-11-01' AND '2022-11-30';
	
-- Question 13: Find the top 10 highest-value transactions

SELECT * FROM retail_sales
ORDER BY total_sale DESC
LIMIT 10;

-- Question 14: Find transactions where customers purchased more than 3 items

SELECT * FROM retail_sales
WHERE quantity >3;

--------------------------------------------------------------------------------------
-- LEVEL 3: AGGREGATION AND ANALYSIS
---------------------------------------------------------------------------------------

-- Question 15: Find the total revenue

SELECT 
       SUM(total_sale) AS total_revenue
FROM retail_sales;

-- Question 16: Find total revenue by category

SELECT 
   category, SUM(total_sale) AS category_by_total_revenue
      FROM retail_sales
  GROUP BY category;
  
-- Question 17: Find the number of transactions by gender

SELECT 
   gender, COUNT(customer_id) AS gender_by_transactions
FROM retail_sales
GROUP BY gender;

-- Question 18: Find the average sale amount by category

SELECT 
  category, 
  ROUND(AVG(total_sale),2) AS average_amount
FROM retail_sales
GROUP BY category;

-- Question 19: Find the top 5 customers based on total spending

SELECT 
customer_id, SUM(total_sale) AS total_spending
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 5;

-- Question 20: Find the total profit by category
-- PROFIT = TOTAL SALE - COGS

SELECT 
category,
   SUM(total_sale - cogs) AS profit
 FROM retail_sales
 GROUP BY category
 ORDER BY profit DESC;

 ------------------------------------------------------------------
 -- LEVEL 4: CASE WHEN AND BUSINESS ANALYSIS
 ------------------------------------------------------------------

 --Question 21: Categorize transactions as High, Medium, or Low value
-- Rules:
	-- High: ₹1,000 or above
	-- Medium: ₹500 to ₹999
	-- Low: Below ₹500
	
SELECT 
transactions_id,
total_sale,
  CASE 
   WHEN total_sale >= 1000 THEN 'High'
   WHEN total_sale >= 500 THEN 'Medium'
   ELSE 'Low'
   END transactions_category
  FROM 
retail_sales;
	
-- Question 22: Find which age group generates the highest sales
-- Rules:
	--Young: Below 30
	-- Adult: 30 to 50
	--Senior: Above 50

SELECT 
CASE 
     WHEN age < 30 THEN 'Young'
	  WHEN age  BETWEEN 30 AND 50 THEN 'Adult'
	  --WHEN age > 30 AND age < 50 THEN 'Adult'
	  ELSE 'Senior'
	  END age_group,
	  SUM(total_sale) AS total_sale
FROM retail_sales
GROUP BY age_group
ORDER BY total_sale DESC;

-- Question 23: Find which time of day generates the highest revenue
-- Rules:
	-- Morning: Before 12 PM
	-- Afternoon: 12 PM to before 5 PM
	-- Evening: 5 PM onwards

	SELECT 
	CASE
	    WHEN sale_time < '12:00:00' THEN 'Morning'
		WHEN sale_time < '17:00:00' THEN 'Afternoon'
		ELSE 'Evening'
		END time_of_day,
		COUNT(*) AS total_transctions,
		SUM(total_sale) AS total_revenue
		FROM retail_sales
		GROUP BY time_of_day
		ORDER BY total_revenue DESC;

-- Question 24: Analyze sales based on order size
-- Rules:
	--Small Order: 1–2 items
	--Medium Order: 3–4 items
	--Large Order: 5 or more items

SELECT 
CASE
    WHEN quantity <= 2 THEN 'Small Order'
	 WHEN quantity <= 4 THEN 'Medium Order'
	 ELSE 'Large Order'
	 END AS order_size,
	 SUM(total_sale) AS total_sales
	 FROM retail_sales
	 GROUP BY order_size
	 ORDER BY total_sales DESC;

-- Question 25: Identify the most profitable product category

SELECT category,
     SUM(total_sale - cogs) AS profit
	 FROM retail_sales
	 GROUP BY category
	 ORDER BY profit DESC
	 LIMIT 1;

-----------------------------------------------------------------------------------
------BONUS BUSINESS ANALYSIS
-----------------------------------------------------------------------------------

-- Question 26: Find categories with more than 500 transactions

SELECT 
category,
COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY category
HAVING COUNT(transactions_id)>500
ORDER BY total_transactions DESC;

-- Question 27: Find customers whose total spending is greater than ₹5,000

SELECT 
customer_id,
SUM(total_sale) AS total_spending
FROM retail_sales
GROUP BY customer_id
HAVING SUM(total_sale)> 5000
ORDER BY total_spending DESC;

-- Question 28: Find monthly sales performance

--Option 1

SELECT
EXTRACT(YEAR FROM sale_date) AS year,
EXTRACT (MONTH FROM sale_date)AS month,
SUM(total_sale) AS total_sale
FROM retail_sales
GROUP BY year, month
ORDER BY year, month;

-- Question 29: Find the average quantity purchased by each gender

SELECT 
    gender,
	ROUND(AVG(quantity),2) AS average_quantity
	FROM retail_sales
	GROUP BY gender;
	
-- Question 30: Find the top 3 highest-selling categories

SELECT 
category,
  SUM(total_sale)AS highest_selling
 FROM retail_sales
 GROUP BY category
 ORDER BY highest_selling DESC
 LIMIT 3;

-- Question 31: Find total revenue generated each year

SELECT  
     EXTRACT (YEAR FROM sale_date) AS year,
	 SUM(total_sale) AS total_revenue_by_year
	 FROM retail_sales
	 GROUP BY year
	 ORDER BY total_revenue_by_year DESC;
	 
-- Question 32: Find the most popular category based on quantity sold

SELECT 
  category,
  SUM(quantity) AS total_quantity_sold
  FROM retail_sales
  GROUP BY category
  ORDER BY total_quantity_sold DESC;

-- Question 33: Find the average profit per transaction by category

SELECT 
      category,
	  ROUND(AVG(total_sale - cogs),2) AS profit
  FROM retail_sales
     GROUP BY category
	 ORDER BY profit DESC;

-- Question 34: Find transactions where profit is above the average profit

SELECT 
transactions_id,
category,
total_sale,
cogs,
total_sale - cogs AS profit
FROM retail_sales
WHERE (total_sale - cogs)> (SELECT AVG(total_sale - cogs) FROM retail_sales)
ORDER BY total_sale - cogs DESC;
  
-- Question 35: Create a complete sales summary

SELECT  
  COUNT(transactions_id) AS total_transactions,
  COUNT(DISTINCT customer_id) AS unique_customers,
  SUM(quantity) AS total_qty,
  SUM(total_sale) AS total_revenue,
  SUM(total_sale - cogs) AS total_profit,
  ROUND(AVG(total_sale),2) AS  total_avg
  FROM retail_sales;






