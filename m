From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixODBCDrivers.mariadb: fix build for musl
Date: Sat, 20 Sep 2025 13:17:38 +0000
Message-ID: <444631.patch.e2b11cbf5a3a@nixpkgs.nixlore.dev>
In-Reply-To: <444631@nixpkgs.nixlore.dev>
References: <444631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444631/commits/e2b11cbf5a3acb5e5dfaec95bb0c41b4ad160763
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 9e4b2ce5c7c2 ("unixODBCDrivers.mariadb: 3.1.20 -> 3.2.6")
---
 .../libraries/unixODBCDrivers/default.nix     |  2 +
 .../mariadb-connector-odbc-musl.patch         | 41 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 42b9e2682686..cfd4595bcdae 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -57,6 +57,8 @@
     patches = [
       # Fix `call to undeclared function 'sleep'` with clang 16
       ./mariadb-connector-odbc-unistd.patch
+
+      ./mariadb-connector-odbc-musl.patch
     ];
 
     nativeBuildInputs = [ cmake ];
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
