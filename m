From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.snowflake-sqlalchemy: migrate to finalAttrs
Date: Mon, 30 Nov 2026 23:09:19 +0000
Message-ID: <595841.patch.333dad564794@nixpkgs.nixlore.dev>
In-Reply-To: <595841@nixpkgs.nixlore.dev>
References: <595841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595841/commits/333dad5647943d73afddf2e788b7b5ef2c7fac06
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-snowflake/default.nix | 6 +++---
 .../python-modules/snowflake-sqlalchemy/default.nix       | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index 47bf2eb4a2c7..1d1890e236ee 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -8,7 +8,7 @@
   snowflake-connector-python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dbt-snowflake";
   version = "1.12.0";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   # missing tags on GitHub
   src = fetchPypi {
     pname = "dbt_snowflake";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-04TC63zLXckfnB6JqAQbkSGrhgX1gKLpD4BubvAT0F4=";
   };
 
@@ -49,4 +49,4 @@ buildPythonPackage rec {
     changelog = "https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-snowflake/CHANGELOG.md";
     license = lib.licenses.asl20;
   };
-}
+})
diff --git a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
index 480dc5ffc0f8..90ceacc726d3 100644
--- a/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/snowflake-sqlalchemy/default.nix
@@ -7,7 +7,7 @@
   sqlalchemy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "snowflake-sqlalchemy";
   version = "1.8.2";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "snowflakedb";
     repo = "snowflake-sqlalchemy";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HxETZOHGfVcjopnoi8h37qanJa4pbjAmBk08u7HLRvA=";
   };
 
@@ -33,9 +33,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Snowflake SQLAlchemy Dialect";
-    changelog = "https://github.com/snowflakedb/snowflake-sqlalchemy/blob/${src.tag}/DESCRIPTION.md";
+    changelog = "https://github.com/snowflakedb/snowflake-sqlalchemy/blob/${finalAttrs.src.tag}/DESCRIPTION.md";
     homepage = "https://github.com/snowflakedb/snowflake-sqlalchemy";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sarahec ];
   };
-}
+})
