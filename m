From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "unixodbcDrivers.mariadb: 3.2.6 -> 3.2.8, adopt"
Date: Sun, 06 Sep 2026 17:34:48 +0000
Message-ID: <560612.patch.311a15ebb5f6@nixpkgs.nixlore.dev>
In-Reply-To: <560612@nixpkgs.nixlore.dev>
References: <560612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560612/commits/311a15ebb5f6023b108e44113df3d9da6772bd65
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/unixODBCDrivers/default.nix     | 43 +++++++++++++------
 .../mariadb-connector-odbc-musl.patch         | 41 ++++++++++++++++++
 .../mariadb-connector-odbc-unistd.patch       | 12 ++++++
 3 files changed, 83 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch
 create mode 100644 pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-unistd.patch

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 80ce13b7d5fa..5b1c363f26ea 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -45,22 +45,36 @@
 
   duckdb = duckdb-odbc;
 
-  mariadb = stdenv.mkDerivation (finalAttrs: {
+  mariadb = stdenv.mkDerivation rec {
     pname = "mariadb-connector-odbc";
-    version = "3.2.9";
+    version = "3.2.6";
 
     src = fetchFromGitHub {
       owner = "mariadb-corporation";
       repo = "mariadb-connector-odbc";
-      tag = finalAttrs.version;
-      hash = "sha256-VPpQa17dj544G+kx8b93rErvRZxghvAbZN3povPKYrw=";
+      rev = version;
+      hash = "sha256-FdnA3/xDxnk2910LCMPWQTcUUSYfUsnnZ3Hqj0uey5s=";
       # this driver only seems to build correctly when built against the mariadb-connect-c subrepo
       # (see https://github.com/NixOS/nixpkgs/issues/73258)
       fetchSubmodules = true;
     };
 
-    nativeBuildInputs = [ cmake ];
+    patches = [
+      # Fix `call to undeclared function 'sleep'` with clang 16
+      ./mariadb-connector-odbc-unistd.patch
 
+      ./mariadb-connector-odbc-musl.patch
+
+      # Fix build with gcc15
+      # https://github.com/mariadb-corporation/mariadb-connector-odbc/pull/63
+      (fetchpatch {
+        name = "mariadb-connector-odbc-add-include-cstdint-gcc15.patch";
+        url = "https://github.com/mariadb-corporation/mariadb-connector-odbc/commit/a3ced654db2ef93de0a818f2d66171f6084e5f2d.patch";
+        hash = "sha256-GZITSryfRdAgNxZehasoBModGNZo575Dd5aokwNWzpY=";
+      })
+    ];
+
+    nativeBuildInputs = [ cmake ];
     buildInputs = [
       unixodbc
       openssl
@@ -70,16 +84,20 @@
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ libkrb5 ];
 
     cmakeFlags = [
-      # On darwin this defaults to ON but we want to build against unixodbc
-      (lib.cmakeBool "WITH_IODBC" false)
-      (lib.cmakeBool "WITH_OPENSSL" true)
-      (lib.cmakeBool "WITH_EXTERNAL_ZLIB" true)
-      (lib.cmakeFeature "ODBC_LIB_DIR" "${lib.getLib unixodbc}/lib")
-      (lib.cmakeFeature "ODBC_INCLUDE_DIR" "${lib.getDev unixodbc}/include")
+      "-DWITH_EXTERNAL_ZLIB=ON"
+      "-DODBC_LIB_DIR=${lib.getLib unixodbc}/lib"
+      "-DODBC_INCLUDE_DIR=${lib.getDev unixodbc}/include"
+      "-DWITH_OPENSSL=ON"
+      # on darwin this defaults to ON but we want to build against unixodbc
+      "-DWITH_IODBC=OFF"
     ];
 
     buildFlags = if stdenv.hostPlatform.isDarwin then [ "maodbc" ] else null;
 
+    env = lib.optionalAttrs stdenv.cc.isGNU {
+      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+    };
+
     installTargets = if stdenv.hostPlatform.isDarwin then [ "install/fast" ] else null;
 
     # see the top of the file for an explanation
@@ -92,10 +110,9 @@
       description = "MariaDB ODBC database driver";
       homepage = "https://downloads.mariadb.org/connector-odbc/";
       license = lib.licenses.gpl2;
-      maintainers = with lib.maintainers; [ hythera ];
       platforms = lib.platforms.linux ++ lib.platforms.darwin;
     };
-  });
+  };
 
   sqlite = stdenv.mkDerivation rec {
     pname = "sqlite-connector-odbc";
diff --git a/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch b/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch
new file mode 100644
index 000000000000..67445813fb86
--- /dev/null
+++ b/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch
@@ -0,0 +1,41 @@
+From fe6e6412ac0fb155843585647c045a1fba2ee3f2 Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Sat, 20 Sep 2025 14:11:13 +0200
+Subject: [PATCH] Add missing <cstdint> includes
+
+These files use types from <cstdint> without including it.  Without
+the includes, the build fails for musl.
+---
+Link: https://github.com/mariadb-corporation/mariadb-connector-odbc/pull/65
+
+ driver/interface/Exception.h | 1 +
+ driver/template/CArray.h     | 1 +
+ 2 files changed, 2 insertions(+)
+
+diff --git a/driver/interface/Exception.h b/driver/interface/Exception.h
+index 1b2eb847..82f06273 100644
+--- a/driver/interface/Exception.h
++++ b/driver/interface/Exception.h
+@@ -21,6 +21,7 @@
+ #ifndef _EXCEPTION_H_
+ #define _EXCEPTION_H_
+ 
++#include <cstdint>
+ #include <stdexcept>
+ #include "class/SQLString.h"
+ 
+diff --git a/driver/template/CArray.h b/driver/template/CArray.h
+index 2c4be514..bd0e9912 100644
+--- a/driver/template/CArray.h
++++ b/driver/template/CArray.h
+@@ -24,6 +24,7 @@
+ #include <initializer_list>
+ #include <vector>
+ #include <stdexcept>
++#include <cstdint>
+ #include <cstring>
+ #include <string>
+ 
+-- 
+2.51.0
+
diff --git a/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-unistd.patch b/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-unistd.patch
new file mode 100644
index 000000000000..8c976885eb62
--- /dev/null
+++ b/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-unistd.patch
@@ -0,0 +1,12 @@
+diff -ur a/test/use_result.c b/test/use_result.c
+--- a/test/use_result.c	1969-12-31 19:00:01.000000000 -0500
++++ b/test/use_result.c	2023-09-05 00:08:12.979889343 -0400
+@@ -23,6 +23,8 @@
+   51 Franklin St, Fifth Floor, Boston, MA 02110-1301  USA
+ */
+ 
++#include <unistd.h>
++
+ #include "tap.h"
+ 
+ SQLINTEGER my_max_rows= 100;
