
create database project_2;
use project_2;
select * from project_data;
select * from crowdfunding_category;
select * from crowdfunding_creator;
select * from crowdfunding_location;
select * from projects;
commit;

--  5. Project Overview KPI's 
 -- 1.1 Total Number Of Project Based On Outcome
SELECT 
    state AS Outcome,
    COUNT(ProjectID) AS Total_Projects
FROM projects
GROUP BY state
ORDER BY Total_Projects DESC;

select distinct state 
from projects;

-- 1.2 Total Number Of Project Based On Location
select 
     COUNT(location_id) AS Total_Project_Location
from projects
order by Total_Project_Location desc;

SELECT 
    location_id,
    COUNT(ProjectID) AS Total_Projects
FROM Projects
GROUP BY location_id
ORDER BY Total_Projects DESC;	


-- 1.3 Total Number Of Project Based on Category
select
     c1.name as Categoryname,
     count(p1.ProjectID) as Total_Project
from crowdfunding_category c1
join projects p1
 ON c1.category_id = p1.category_id
group by Categoryname
order by Total_Project desc;

SELECT 
    FROM_UNIXTIME(created_at) AS created_date
FROM Project_data;


-- 1.4 Total Number Of Project created by Year, Month ,Quarter
-- Year
SELECT 
    YEAR(FROM_UNIXTIME(created_at)) AS year,
    COUNT(*) AS total_projects
FROM Project_data
GROUP BY YEAR(FROM_UNIXTIME(created_at))
ORDER BY year desc;

-- Month
SELECT 
    YEAR(FROM_UNIXTIME(created_at)) AS year,
    MONTH(FROM_UNIXTIME(created_at)) AS month,
    COUNT(*) AS total_projects
FROM Project_data
GROUP BY YEAR(FROM_UNIXTIME(created_at)), MONTH(FROM_UNIXTIME(created_at))
ORDER BY year, month;

-- Quarter
SELECT 
    YEAR(FROM_UNIXTIME(created_at)) AS year,
    QUARTER(FROM_UNIXTIME(created_at)) AS quarter,
    COUNT(*) AS total_projects
FROM Project_data
GROUP BY YEAR(FROM_UNIXTIME(created_at)), QUARTER(FROM_UNIXTIME(created_at))
ORDER BY year, quarter;


-- 6. Successful Project 

 -- 1.1 Amount Raised
 select CONCAT("$","" ,sum(usd_pledged)) as Amount_Raised
 from projects;
 
 -- 1.2 Number Of Backers Top 20
 select name,
     sum(backers_count)as backers
from projects
group by name
order by backers desc
limit 20;   

-- 1.3 Avg Number Of Days For Successful Projects
SELECT 
    AVG(DATEDIFF(FROM_UNIXTIME(DeadLine), FROM_UNIXTIME(created_at))) AS avg_days_successful_projects
FROM Projects
WHERE state = 'successful';


select  distinct state 
from crowdfunding_projects_1;

--  7. Top Successful Projects

-- 1.1 Based On Number Of Backers Top 10
 select name,
     sum(backers_count)as backers
from projects
where state ="successful"
group by name
order by backers desc
limit 10;

-- 1.2 Based On Amount Raised
select
  name as Project_Name,
  usd_pledged as Amount_Raised
from projects
where state ="successful"
order by usd_pledged desc
limit 10;  

-- 8. percentage Of Successful Project Overall

-- 1.1 Percentage Of Successful Project By Category
SELECT 
    C.name AS Category,
    CONCAT(ROUND(COUNT(CASE WHEN P.state = 'successful' THEN 1 END) * 100.0 / COUNT(ProjectID),2),"%") AS Success_Percentage
FROM Projects P
JOIN crowdfunding_category C 
    ON P.category_id = C.category_id
GROUP BY C.name
ORDER BY Success_Percentage DESC;

-- 1.2 Percentage Of Successful Project by Year, Month etc..
SELECT 
    YEAR(FROM_UNIXTIME(created_at)) AS year,
    ROUND(100.0 * SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) / COUNT(*), 2) AS success_percentage
FROM Projects
GROUP BY YEAR(FROM_UNIXTIME(created_at))
ORDER BY year;


-- 1.3 Perentage Of Successful Project For Goal range

SELECT 
    CASE 
        WHEN goal < 1000 THEN '< 1K'
        WHEN goal BETWEEN 1000 AND 9999 THEN '1K - 10K'
        WHEN goal BETWEEN 10000 AND 49999 THEN '10K - 50K'
        WHEN goal BETWEEN 50000 AND 99999 THEN '50K - 100K'
        ELSE '100K+'
    END AS Goal_Range,
    CONCAT(ROUND(COUNT(CASE WHEN state = 'successful' THEN 1 END) * 100.0 / COUNT(*),2),"%") AS Success_Percentage,
    COUNT(*) AS Total_Projects
FROM Projects
GROUP BY Goal_Range
ORDER BY Success_Percentage DESC;