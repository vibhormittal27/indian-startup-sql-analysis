-- 1. Which city has the most startups?
SELECT headquarter, COUNT(*) as total_startups
FROM startup_funding2021
GROUP BY headquarter
ORDER BY total_startups DESC
LIMIT 10;

-- 2. Which sector raised the most total funding?
SELECT sector, SUM(CAST(REPLACE(REPLACE(amount, '$', ''), ',', '') AS REAL)) as total_funding
FROM startup_funding2021
GROUP BY sector
ORDER BY total_funding DESC
LIMIT 10;

-- 3. Top 5 investors by number of deals
SELECT investor, COUNT(*) as total_deals
FROM startup_funding2021
GROUP BY investor
ORDER BY total_deals DESC
LIMIT 5;

-- 4. Average funding by funding stage
SELECT stage, AVG(CAST(REPLACE(REPLACE(amount, '$', ''), ',', '') AS REAL)) as avg_funding
FROM startup_funding2021
GROUP BY stage
ORDER BY avg_funding DESC
LIMIT 5;

-- 5. Which year had the most startups founded?
SELECT founded, COUNT(*) as total
FROM startup_funding2021
GROUP BY founded
ORDER BY total DESC
LIMIT 5;

-- 6. Top 3 sectors in Bangalore
SELECT sector, COUNT(*) as famous
FROM startup_funding2021
WHERE headquarter = 'Bangalore'
GROUP BY sector
ORDER BY famous DESC
LIMIT 3;

-- 7. Which stage has highest average funding?
SELECT stage, AVG(CAST(REPLACE(REPLACE(amount, '$', ''), ',', '') AS REAL)) as avg_funding
FROM startup_funding2021
GROUP BY stage
ORDER BY avg_funding DESC
LIMIT 1;

-- 8. How many startups raised more than $1 million?
SELECT COUNT(*) as total_startups
FROM startup_funding2021
WHERE CAST(REPLACE(REPLACE(amount, '$', ''), ',', '') AS REAL) > 1000000;

-- 9. Rank cities by total funding
SELECT headquarter, SUM(CAST(REPLACE(REPLACE(amount, '$', ''), ',', '') AS REAL)) as total_funding
FROM startup_funding2021
GROUP BY headquarter
ORDER BY total_funding DESC
LIMIT 10;

-- 10. Which sector has most seed funded startups?
SELECT sector, COUNT(stage) as number_of_seed
FROM startup_funding2021
WHERE stage = 'Seed'
GROUP BY sector
ORDER BY number_of_seed DESC
LIMIT 5;