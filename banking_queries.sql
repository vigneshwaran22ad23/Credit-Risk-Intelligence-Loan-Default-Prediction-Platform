CREATE DATABASE banking_analytics;
CREATE TABLE loan_applications (
    Loan_ID VARCHAR(20) PRIMARY KEY,
    Gender VARCHAR(10),
    Married VARCHAR(10),
    Dependents VARCHAR(10),
    Education VARCHAR(50),
    Self_Employed VARCHAR(10),
    ApplicantIncome INT,
    CoapplicantIncome DECIMAL(12,2),
    LoanAmount DECIMAL(12,2),
    Loan_Amount_Term DECIMAL(12,2),
    Credit_History DECIMAL(5,2),
    Property_Area VARCHAR(20),
    Loan_Status VARCHAR(5)
);SELECT * 
FROM loan_applications
LIMIT 5;
SELECT COUNT(*) AS total_applications
FROM loan_applications;

SELECT COUNT(*) AS approved_loans
FROM loan_applications
WHERE Loan_Status = 'Y';
SELECT COUNT(*) AS rejected_loans
FROM loan_applications
WHERE Loan_Status = 'N';
SELECT ROUND(
    SUM(CASE WHEN Loan_Status='Y' THEN 1 ELSE 0 END)
    *100.0/COUNT(*),
    2
) AS approval_rate
FROM loan_applications;
SELECT
    Education,
    ROUND(AVG(LoanAmount),2) AS avg_loan_amount
FROM loan_applications
GROUP BY Education;
SELECT
    Credit_History,
    COUNT(*) AS applicants,
    SUM(CASE WHEN Loan_Status='Y' THEN 1 ELSE 0 END) AS approved
FROM loan_applications
GROUP BY Credit_History;
