From: "dthelegend" <dthelegend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlalchemy-utils: revert to existing version
Date: Sun, 14 Dec 2025 23:45:13 +0000
Message-ID: <470875.patch.d765e1ba94e3@nixpkgs.nixlore.dev>
In-Reply-To: <470875@nixpkgs.nixlore.dev>
References: <470875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470875/commits/d765e1ba94e312e29bb2e523b0eeb87bc52b089d
X-GitHub-Login: dthelegend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sqlalchemy-utils/default.nix              |  4 +-
 .../skip-database-tests.patch                 | 48 +++++++++++++------
 2 files changed, 35 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
index 0bb84e7e4574..dd41dd541360 100644
--- a/pkgs/development/python-modules/sqlalchemy-utils/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "sqlalchemy-utils";
-  version = "0.42.2";
+  version = "0.42.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     owner = "kvesteri";
     repo = "sqlalchemy-utils";
     tag = version;
-    hash = "sha256-jC8onlCiuzpMlJ3EzpzCnQ128xpkLzrZEuGWQv7pvVE=";
+    hash = "sha256-lqtuIOeRqjaDohejZOQv6uXQ6JG/WpdcfrSBK8q4wVs=";
   };
 
   patches = [ ./skip-database-tests.patch ];
diff --git a/pkgs/development/python-modules/sqlalchemy-utils/skip-database-tests.patch b/pkgs/development/python-modules/sqlalchemy-utils/skip-database-tests.patch
index d5f9a46ecb88..9812bf76c8d5 100644
--- a/pkgs/development/python-modules/sqlalchemy-utils/skip-database-tests.patch
+++ b/pkgs/development/python-modules/sqlalchemy-utils/skip-database-tests.patch
@@ -1,16 +1,13 @@
-diff --git a/conftest.py b/conftest.py
-index 4426e02..1f84096 100644
---- a/conftest.py
-+++ b/conftest.py
-@@ -73,17 +73,12 @@ def mysql_db_user():
- @pytest.fixture
- def postgresql_dsn(postgresql_db_user, postgresql_db_password, postgresql_db_host,
-                    db_name):
+diff --git a/tests/conftest.py b/tests/conftest.py
+index c63468c..4c1c061 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -64,29 +64,27 @@ def mysql_db_user():
+ def postgresql_dsn(
+     postgresql_db_user, postgresql_db_password, postgresql_db_host, db_name
+ ):
 -    return 'postgresql://{}:{}@{}/{}'.format(
--        postgresql_db_user,
--        postgresql_db_password,
--        postgresql_db_host,
--        db_name
+-        postgresql_db_user, postgresql_db_password, postgresql_db_host, db_name
 -    )
 +    pytest.skip()
  
@@ -22,12 +19,33 @@ index 4426e02..1f84096 100644
  
  
  @pytest.fixture
-@@ -121,8 +116,7 @@ def mssql_db_driver():
+ def sqlite_memory_dsn():
+-    return 'sqlite:///:memory:'
++    pytest.skip()
+ 
+ 
+ @pytest.fixture
+ def sqlite_none_database_dsn():
+-    return 'sqlite://'
++    pytest.skip()
+ 
+ 
+ @pytest.fixture
+ def sqlite_file_dsn(db_name):
+-    return f'sqlite:///{db_name}.db'
++    pytest.skip()
+ 
+ 
+ @pytest.fixture
+@@ -109,11 +107,7 @@ def mssql_db_driver():
  
  @pytest.fixture
  def mssql_dsn(mssql_db_user, mssql_db_password, mssql_db_driver, db_name):
--    return 'mssql+pyodbc://{}:{}@localhost/{}?driver={}'\
--        .format(mssql_db_user, mssql_db_password, db_name, mssql_db_driver)
+-    return (
+-        'mssql+pyodbc://{}:{}@localhost/{}?driver={}&TrustServerCertificate=yes'.format(
+-            mssql_db_user, mssql_db_password, db_name, mssql_db_driver
+-        )
+-    )
 +    pytest.skip()
  
  
