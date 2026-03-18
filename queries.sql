-- =============================================
-- Project: Sales Data Analysis
-- Author: Vivek Vishwakarma
-- Description: SQL-based analysis of retail sales data
-- =============================================

-- =========================
-- 1. CREATE TABLE
-- =========================
CREATE TABLE sales_data (
    order_id INT,
    order_date DATE,
    region VARCHAR(50),
    product VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    price_per_unit DECIMAL(10,2),
    customer_id INT
);

-- =========================
-- 2. INSERT SAMPLE DATA
-- =========================
INSERT INTO sales_data VALUES
(1, '2024-01-01', 'North', 'Laptop', 'Electronics', 2, 50000, 101),
(2, '2024-01-02', 'South', 'Shirt', 'Clothing', 5, 1000, 102),
(3, '2024-01-03', 'East', 'Mobile', 'Electronics', 3, 20000, 103),
(4, '2024-01-04', 'West', 'Headphones', 'Electronics', 4, 2000, 104),
(5, '2024-01-05', 'North', 'Shoes', 'Footwear', 2, 3000, 105),
(6, '2024-02-01', 'South', 'Laptop', 'Electronics', 1, 52000, 106),
(7, '2024-02-03', 'East', 'Shirt', 'Clothing', 6, 1200, 107),
(8, '2024-02-05', 'West', 'Mobile', 'Electronics', 2, 21000, 108),
(9, '2024-02-10', 'North', 'Headphones', 'Electronics', 5, 1800, 109),
(10, '2024-02-12', 'South', 'Shoes', 'Footwear', 3, 2800, 110);

-- =========================
-- 3. DATA ANALYSIS QUERIES
-- =========================

-- 3.1 Total Revenue
SELECT SUM(quantity * price_per_unit) AS total_revenue
FROM sales_data;

-- 3.2 Revenue by Region
SELECT region,
       SUM(quantity * price_per_unit) AS revenue
FROM sales_data
GROUP BY region
ORDER BY revenue DESC;

-- 3.3 Top 5 Products by Quantity Sold
SELECT product,
       SUM(quantity) AS total_sold
FROM sales_data
GROUP BY product
ORDER BY total_sold DESC
LIMIT 5;

-- 3.4 Category-wise Revenue
SELECT category,
       SUM(quantity * price_per_unit) AS revenue
FROM sales_data
GROUP BY category
ORDER BY revenue DESC;

-- 3.5 Monthly Sales Trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(quantity * price_per_unit) AS revenue
FROM sales_data
GROUP BY month
ORDER BY month;

-- 3.6 Top 5 Customers by Spending
SELECT customer_id,
       SUM(quantity * price_per_unit) AS total_spent
FROM sales_data
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- 3.7 Average Order Value
SELECT AVG(quantity * price_per_unit) AS avg_order_value
FROM sales_data;

-- 3.8 Orders Count by Region
SELECT region,
       COUNT(order_id) AS total_orders
FROM sales_data
GROUP BY region
ORDER BY total_orders DESC;
