From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.mysql-connector-python: rename from mysql-connector
Date: Sun, 27 Sep 2026 18:06:53 +0000
Message-ID: <567581.patch.9608f9674614@nixpkgs.nixlore.dev>
In-Reply-To: <567581@nixpkgs.nixlore.dev>
References: <567581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567581/commits/9608f9674614412648c1da5452711ecfdecff7a2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project name (e.g. on PyPI) is mysql-connector-python.

(cherry picked from commit 3a0cd48f0c33f67d2c33f0a7e8d1f92fa94f6c9f)
---
 pkgs/by-name/sq/sqlit-tui/package.nix         |  2 +-
 pkgs/by-name/sq/sqlite3-to-mysql/package.nix  |  2 +-
 .../python-modules/logfire/default.nix        |  4 +-
 ...Revert-Fix-MacOS-wheels-platform-tag.patch | 22 ++++++
 .../mysql-connector-python/default.nix        | 75 +++++++++++++++++++
 ...Revert-Fix-MacOS-wheels-platform-tag.patch | 22 ------
 .../mysql-connector/default.nix               | 75 -------------------
 .../python-modules/peewee/default.nix         |  4 +-
 .../python-modules/sqlalchemy/1_4.nix         |  4 +-
 .../python-modules/sqlalchemy/default.nix     |  4 +-
 .../python-modules/web/default.nix            |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 13 files changed, 111 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/development/python-modules/mysql-connector-python/0001-Revert-Fix-MacOS-wheels-platform-tag.patch
 create mode 100644 pkgs/development/python-modules/mysql-connector-python/default.nix
 delete mode 100644 pkgs/development/python-modules/mysql-connector/0001-Revert-Fix-MacOS-wheels-platform-tag.patch
 delete mode 100644 pkgs/development/python-modules/mysql-connector/default.nix

diff --git a/pkgs/by-name/sq/sqlit-tui/package.nix b/pkgs/by-name/sq/sqlit-tui/package.nix
index 02b192d386f6..f5b8514c7db4 100644
--- a/pkgs/by-name/sq/sqlit-tui/package.nix
+++ b/pkgs/by-name/sq/sqlit-tui/package.nix
@@ -28,7 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     duckdb
     keyring
     mariadb
-    mysql-connector
+    mysql-connector-python
     oracledb
     paramiko
     psycopg2
diff --git a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
index 1cedbdeef6e5..c17a7372ba54 100644
--- a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
+++ b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3Packages; [
     click
-    mysql-connector
+    mysql-connector-python
     pytimeparse2
     pymysql
     pymysqlsa
diff --git a/pkgs/development/python-modules/logfire/default.nix b/pkgs/development/python-modules/logfire/default.nix
index e74853425256..6a7a080b2d6b 100644
--- a/pkgs/development/python-modules/logfire/default.nix
+++ b/pkgs/development/python-modules/logfire/default.nix
@@ -42,7 +42,7 @@
   inline-snapshot,
   logfire-api,
   loguru,
-  mysql-connector,
+  mysql-connector-python,
   openai-agents,
   pandas,
   psycopg,
@@ -138,7 +138,7 @@ buildPythonPackage (finalAttrs: {
     inline-snapshot
     logfire-api
     loguru
-    mysql-connector
+    mysql-connector-python
     openai-agents
     pandas
     psycopg
diff --git a/pkgs/development/python-modules/mysql-connector-python/0001-Revert-Fix-MacOS-wheels-platform-tag.patch b/pkgs/development/python-modules/mysql-connector-python/0001-Revert-Fix-MacOS-wheels-platform-tag.patch
new file mode 100644
index 000000000000..0e942f269f73
--- /dev/null
+++ b/pkgs/development/python-modules/mysql-connector-python/0001-Revert-Fix-MacOS-wheels-platform-tag.patch
@@ -0,0 +1,22 @@
+diff --git a/cpydist/__init__.py b/cpydist/__init__.py
+index 7fdbaf2..3c427da 100644
+--- a/cpydist/__init__.py
++++ b/cpydist/__init__.py
+@@ -37,7 +37,7 @@ import tempfile
+ from glob import glob
+ from pathlib import Path
+ from subprocess import PIPE, Popen
+-from sysconfig import get_config_vars, get_python_version
++from sysconfig import get_python_version
+
+ from setuptools import Command
+ from setuptools.command.build_ext import build_ext
+@@ -67,8 +67,6 @@ version_py = os.path.join("lib", "mysql", "connector", "version.py")
+ with open(version_py, "rb") as fp:
+     exec(compile(fp.read(), version_py, "exec"))
+
+-if "MACOSX_DEPLOYMENT_TARGET" in get_config_vars():
+-    get_config_vars()["MACOSX_DEPLOYMENT_TARGET"] = "11.0"
+
+ COMMON_USER_OPTIONS = [
+     (
diff --git a/pkgs/development/python-modules/mysql-connector-python/default.nix b/pkgs/development/python-modules/mysql-connector-python/default.nix
new file mode 100644
index 000000000000..162a7bea75aa
--- /dev/null
+++ b/pkgs/development/python-modules/mysql-connector-python/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  dnspython,
+  fetchFromGitHub,
+  protobuf,
+  mysql84,
+  openssl,
+  pkgs,
+}:
+
+buildPythonPackage rec {
+  pname = "mysql-connector-python";
+  version = "9.7.0";
+  format = "setuptools";
+
+  setupPyBuildFlags = [
+    "--with-mysql-capi=${mysql84}"
+    "--with-openssl-include-dir=${openssl.dev}/include"
+    "--with-openssl-lib-dir=${lib.getLib openssl}/lib"
+    "-L"
+    "${lib.getLib pkgs.zstd}/lib:${lib.getLib mysql84}/lib"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "mysql";
+    repo = "mysql-connector-python";
+    tag = version;
+    hash = "sha256-D4aAkdIfAcsQumjROA6/+KB6CcjVYcq7yo4FeVUZtX0=";
+  };
+
+  sourceRoot = "${src.name}/mysql-connector-python";
+
+  patches = [
+    # mysql-connector overrides MACOSX_DEPLOYMENT_TARGET to 11.
+    # This makes the installation with nixpkgs fail. I suspect, that's
+    # because stdenv.hostPlatform.darwinSdkVersion is (currently) set to
+    # 10.12. The patch reverts
+    # https://github.com/mysql/mysql-connector-python/commit/d1e89fd3d7391084cdf35b0806cb5d2a4b413654
+    ./0001-Revert-Fix-MacOS-wheels-platform-tag.patch
+  ];
+
+  nativeBuildInputs = [ mysql84 ];
+
+  buildInputs = [
+    mysql84
+    openssl
+    pkgs.zlib
+    pkgs.zstd
+  ];
+
+  propagatedBuildInputs = [
+    dnspython
+    protobuf
+  ];
+
+  pythonImportsCheck = [ "mysql" ];
+
+  # Tests require a running MySQL instance
+  doCheck = false;
+
+  meta = {
+    description = "MySQL driver";
+    longDescription = ''
+      A MySQL driver that does not depend on MySQL C client libraries and
+      implements the DB API v2.0 specification.
+    '';
+    homepage = "https://github.com/mysql/mysql-connector-python";
+    changelog = "https://raw.githubusercontent.com/mysql/mysql-connector-python/${src.tag}/CHANGES.txt";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      neosimsim
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/mysql-connector/0001-Revert-Fix-MacOS-wheels-platform-tag.patch b/pkgs/development/python-modules/mysql-connector/0001-Revert-Fix-MacOS-wheels-platform-tag.patch
deleted file mode 100644
index 0e942f269f73..000000000000
--- a/pkgs/development/python-modules/mysql-connector/0001-Revert-Fix-MacOS-wheels-platform-tag.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/cpydist/__init__.py b/cpydist/__init__.py
-index 7fdbaf2..3c427da 100644
---- a/cpydist/__init__.py
-+++ b/cpydist/__init__.py
-@@ -37,7 +37,7 @@ import tempfile
- from glob import glob
- from pathlib import Path
- from subprocess import PIPE, Popen
--from sysconfig import get_config_vars, get_python_version
-+from sysconfig import get_python_version
-
- from setuptools import Command
- from setuptools.command.build_ext import build_ext
-@@ -67,8 +67,6 @@ version_py = os.path.join("lib", "mysql", "connector", "version.py")
- with open(version_py, "rb") as fp:
-     exec(compile(fp.read(), version_py, "exec"))
-
--if "MACOSX_DEPLOYMENT_TARGET" in get_config_vars():
--    get_config_vars()["MACOSX_DEPLOYMENT_TARGET"] = "11.0"
-
- COMMON_USER_OPTIONS = [
-     (
diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
deleted file mode 100644
index 514afe45d2f7..000000000000
--- a/pkgs/development/python-modules/mysql-connector/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  dnspython,
-  fetchFromGitHub,
-  protobuf,
-  mysql84,
-  openssl,
-  pkgs,
-}:
-
-buildPythonPackage rec {
-  pname = "mysql-connector";
-  version = "9.7.0";
-  format = "setuptools";
-
-  setupPyBuildFlags = [
-    "--with-mysql-capi=${mysql84}"
-    "--with-openssl-include-dir=${openssl.dev}/include"
-    "--with-openssl-lib-dir=${lib.getLib openssl}/lib"
-    "-L"
-    "${lib.getLib pkgs.zstd}/lib:${lib.getLib mysql84}/lib"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "mysql";
-    repo = "mysql-connector-python";
-    tag = version;
-    hash = "sha256-D4aAkdIfAcsQumjROA6/+KB6CcjVYcq7yo4FeVUZtX0=";
-  };
-
-  sourceRoot = "${src.name}/mysql-connector-python";
-
-  patches = [
-    # mysql-connector overrides MACOSX_DEPLOYMENT_TARGET to 11.
-    # This makes the installation with nixpkgs fail. I suspect, that's
-    # because stdenv.hostPlatform.darwinSdkVersion is (currently) set to
-    # 10.12. The patch reverts
-    # https://github.com/mysql/mysql-connector-python/commit/d1e89fd3d7391084cdf35b0806cb5d2a4b413654
-    ./0001-Revert-Fix-MacOS-wheels-platform-tag.patch
-  ];
-
-  nativeBuildInputs = [ mysql84 ];
-
-  buildInputs = [
-    mysql84
-    openssl
-    pkgs.zlib
-    pkgs.zstd
-  ];
-
-  propagatedBuildInputs = [
-    dnspython
-    protobuf
-  ];
-
-  pythonImportsCheck = [ "mysql" ];
-
-  # Tests require a running MySQL instance
-  doCheck = false;
-
-  meta = {
-    description = "MySQL driver";
-    longDescription = ''
-      A MySQL driver that does not depend on MySQL C client libraries and
-      implements the DB API v2.0 specification.
-    '';
-    homepage = "https://github.com/mysql/mysql-connector-python";
-    changelog = "https://raw.githubusercontent.com/mysql/mysql-connector-python/${src.tag}/CHANGES.txt";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      neosimsim
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/peewee/default.nix b/pkgs/development/python-modules/peewee/default.nix
index f7b40872522a..79fdc6eee4c3 100644
--- a/pkgs/development/python-modules/peewee/default.nix
+++ b/pkgs/development/python-modules/peewee/default.nix
@@ -8,7 +8,7 @@
   python,
   sqlite,
   withMysql ? false,
-  mysql-connector,
+  mysql-connector-python,
   withPostgres ? false,
   psycopg2,
   setuptools,
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     apsw
   ]
   ++ lib.optionals withPostgres [ psycopg2 ]
-  ++ lib.optionals withMysql [ mysql-connector ];
+  ++ lib.optionals withMysql [ mysql-connector-python ];
 
   nativeCheckInputs = [ flask ];
 
diff --git a/pkgs/development/python-modules/sqlalchemy/1_4.nix b/pkgs/development/python-modules/sqlalchemy/1_4.nix
index c4d71b8624e3..6797b61694fb 100644
--- a/pkgs/development/python-modules/sqlalchemy/1_4.nix
+++ b/pkgs/development/python-modules/sqlalchemy/1_4.nix
@@ -17,7 +17,7 @@
   cx-oracle,
   mariadb,
   mypy,
-  mysql-connector,
+  mysql-connector-python,
   mysqlclient,
   pg8000,
   psycopg2,
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     ];
     mssql_pyodbc = [ pyodbc ];
     mysql = [ mysqlclient ];
-    mysql_connector = [ mysql-connector ];
+    mysql_connector = [ mysql-connector-python ];
     mariadb_connector = [ mariadb ];
     oracle = [ cx-oracle ];
     postgresql = [ psycopg2 ];
diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
index 43176c93edcd..984523ba1473 100644
--- a/pkgs/development/python-modules/sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy/default.nix
@@ -22,7 +22,7 @@
   cx-oracle,
   mariadb,
   mypy,
-  mysql-connector,
+  mysql-connector-python,
   mysqlclient,
   oracledb,
   pg8000,
@@ -74,7 +74,7 @@ buildPythonPackage (finalAttrs: {
     mssql_pymysql = [ pymssql ];
     mssql_pyodbc = [ pyodbc ];
     mysql = [ mysqlclient ];
-    mysql_connector = [ mysql-connector ];
+    mysql_connector = [ mysql-connector-python ];
     mariadb_connector = [ mariadb ];
     oracle = [ cx-oracle ];
     oracle_oracledb = [ oracledb ];
diff --git a/pkgs/development/python-modules/web/default.nix b/pkgs/development/python-modules/web/default.nix
index 19e68bdb2d8a..b9c660082aaa 100644
--- a/pkgs/development/python-modules/web/default.nix
+++ b/pkgs/development/python-modules/web/default.nix
@@ -8,7 +8,7 @@
   dbutils,
   mysqlclient,
   pymysql,
-  mysql-connector,
+  mysql-connector-python,
   psycopg2,
 }:
 
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     dbutils
     mysqlclient
     pymysql
-    mysql-connector
+    mysql-connector-python
     psycopg2
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0121b7106e4f..e2df6419e7a8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -355,6 +355,7 @@ mapAliases {
   mullvad-closest = throw "'mullvad-closest' has been removed as it was unmaintained. Consider using 'mullvad-compass' instead."; # Added 2026-01-13
   multi_key_dict = throw "'multi_key_dict' has been renamed to/replaced by 'multi-key-dict'"; # Converted to throw 2025-10-29
   mutag = throw "mutag has been removed because it is unmaintained since 2018"; # added 2025-05-25
+  mysql-connector = mysql-connector-python; # added 2026-06-21
   net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
   ninja-python = throw "'ninja-python' has been renamed to/replaced by 'ninja'"; # Converted to throw 2025-10-29
   nitpick = throw "'nitpick' has been removed because it was unmaintained upstream since 2017 and using python2"; # added 2025-08-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b523906ac21..a677bae4d627 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10934,7 +10934,7 @@ self: super: with self; {
 
   mypyllant = callPackage ../development/python-modules/mypyllant { };
 
-  mysql-connector = callPackage ../development/python-modules/mysql-connector { };
+  mysql-connector-python = callPackage ../development/python-modules/mysql-connector-python { };
 
   mysqlclient = callPackage ../development/python-modules/mysqlclient { };
 
