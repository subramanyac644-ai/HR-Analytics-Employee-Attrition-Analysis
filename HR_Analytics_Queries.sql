USE HR_Analytics;

-- Query 1: Total employees
SELECT COUNT(*) AS Total_Employees
FROM employee;

-- Query 2: Department-wise
SELECT Department,
       COUNT(*) AS Total_Employees
FROM employee
GROUP BY Department;

SELECT Gender,
       COUNT(*) AS Total_Employees
FROM employee
GROUP BY Gender;

SELECT AVG(Age) AS Average_Age
FROM employee;

SELECT MaritalStatus,
       COUNT(*) AS Total_Employees
FROM employee
GROUP BY MaritalStatus;

SELECT Attrition,
       COUNT(*) AS Employee_Count
FROM employee
GROUP BY Attrition;

SELECT
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Percentage
FROM employee;

SELECT Department,
       COUNT(*) AS Employees_Left
FROM employee
WHERE Attrition = 'Yes'
GROUP BY Department;

SELECT Gender,
       COUNT(*) AS Employees_Left
FROM employee
WHERE Attrition = 'Yes'
GROUP BY Gender;

SELECT OverTime,
       COUNT(*) AS Employees_Left
FROM employee
WHERE Attrition = 'Yes'
GROUP BY OverTime;

SELECT ROUND(AVG(MonthlyIncome), 2)
AS Average_Monthly_Salary
FROM employee;

SELECT MAX(MonthlyIncome)
AS Highest_Salary
FROM employee;

SELECT MIN(MonthlyIncome)
AS Lowest_Salary
FROM employee;

SELECT Department,
       ROUND(AVG(MonthlyIncome), 2)
       AS Average_Salary
FROM employee
GROUP BY Department;

SELECT EmployeeNumber,
       Department,
       JobRole,
       MonthlyIncome
FROM employee
WHERE MonthlyIncome > 10000
ORDER BY MonthlyIncome DESC;

SELECT JobSatisfaction,
       COUNT(*) AS Employee_Count
FROM employee
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

SELECT AVG(TotalWorkingYears)
AS Average_Working_Years
FROM employee;

SELECT EmployeeNumber,
       Age,
       Department,
       TotalWorkingYears
FROM employee
WHERE TotalWorkingYears > 10;

SELECT JobRole,
       COUNT(*) AS Employees_Left
FROM employee
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY Employees_Left DESC;

SELECT Department,
       COUNT(*) AS Total_Employees,
       ROUND(AVG(Age), 2) AS Average_Age
FROM employee
GROUP BY Department
ORDER BY Total_Employees DESC;