From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unixodbcDrivers.mariadb: 3.2.6 -> 3.2.9
Date: Thu, 09 Apr 2026 16:07:30 +0000
Message-ID: <508355.patch.0ce7459b96b3@nixpkgs.nixlore.dev>
In-Reply-To: <508355@nixpkgs.nixlore.dev>
References: <508355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508355/commits/0ce7459b96b32d416a608efdda21047bcfa8261b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://mariadb.com/docs/release-notes/connectors/odbc/3.2/3.2.9

diff: https://github.com/mariadb-corporation/mariadb-connector-odbc/compare/3.2.6...3.2.9
---
 .../libraries/unixODBCDrivers/default.nix     | 19 +--------
 .../mariadb-connector-odbc-musl.patch         | 41 -------------------
 .../mariadb-connector-odbc-unistd.patch       | 12 ------
 3 files changed, 2 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch
 delete mode 100644 pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-unistd.patch

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 5b1c363f26ea..1c283249f061 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -47,33 +47,18 @@
 
   mariadb = stdenv.mkDerivation rec {
     pname = "mariadb-connector-odbc";
-    version = "3.2.6";
+    version = "3.2.9";
 
     src = fetchFromGitHub {
       owner = "mariadb-corporation";
       repo = "mariadb-connector-odbc";
       rev = version;
-      hash = "sha256-FdnA3/xDxnk2910LCMPWQTcUUSYfUsnnZ3Hqj0uey5s=";
+      hash = "sha256-VPpQa17dj544G+kx8b93rErvRZxghvAbZN3povPKYrw=";
       # this driver only seems to build correctly when built against the mariadb-connect-c subrepo
       # (see https://github.com/NixOS/nixpkgs/issues/73258)
       fetchSubmodules = true;
     };
 
-    patches = [
-      # Fix `call to undeclared function 'sleep'` with clang 16
-      ./mariadb-connector-odbc-unistd.patch
-
-      ./mariadb-connector-odbc-musl.patch
-
-      # Fix build with gcc15
-      # https://github.com/mariadb-corporation/mariadb-connector-odbc/pull/63
-      (fetchpatch {
-        name = "mariadb-connector-odbc-add-include-cstdint-gcc15.patch";
-        url = "https://github.com/mariadb-corporation/mariadb-connector-odbc/commit/a3ced654db2ef93de0a818f2d66171f6084e5f2d.patch";
-        hash = "sha256-GZITSryfRdAgNxZehasoBModGNZo575Dd5aokwNWzpY=";
-      })
-    ];
-
     nativeBuildInputs = [ cmake ];
     buildInputs = [
       unixodbc
diff --git a/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch b/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch
deleted file mode 100644
index 67445813fb86..000000000000
--- a/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-musl.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From fe6e6412ac0fb155843585647c045a1fba2ee3f2 Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Sat, 20 Sep 2025 14:11:13 +0200
-Subject: [PATCH] Add missing <cstdint> includes
-
-These files use types from <cstdint> without including it.  Without
-the includes, the build fails for musl.
----
-Link: https://github.com/mariadb-corporation/mariadb-connector-odbc/pull/65
-
- driver/interface/Exception.h | 1 +
- driver/template/CArray.h     | 1 +
- 2 files changed, 2 insertions(+)
-
-diff --git a/driver/interface/Exception.h b/driver/interface/Exception.h
-index 1b2eb847..82f06273 100644
---- a/driver/interface/Exception.h
-+++ b/driver/interface/Exception.h
-@@ -21,6 +21,7 @@
- #ifndef _EXCEPTION_H_
- #define _EXCEPTION_H_
- 
-+#include <cstdint>
- #include <stdexcept>
- #include "class/SQLString.h"
- 
-diff --git a/driver/template/CArray.h b/driver/template/CArray.h
-index 2c4be514..bd0e9912 100644
---- a/driver/template/CArray.h
-+++ b/driver/template/CArray.h
-@@ -24,6 +24,7 @@
- #include <initializer_list>
- #include <vector>
- #include <stdexcept>
-+#include <cstdint>
- #include <cstring>
- #include <string>
- 
--- 
-2.51.0
-
diff --git a/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-unistd.patch b/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-unistd.patch
deleted file mode 100644
index 8c976885eb62..000000000000
--- a/pkgs/development/libraries/unixODBCDrivers/mariadb-connector-odbc-unistd.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ur a/test/use_result.c b/test/use_result.c
---- a/test/use_result.c	1969-12-31 19:00:01.000000000 -0500
-+++ b/test/use_result.c	2023-09-05 00:08:12.979889343 -0400
-@@ -23,6 +23,8 @@
-   51 Franklin St, Fifth Floor, Boston, MA 02110-1301  USA
- */
- 
-+#include <unistd.h>
-+
- #include "tap.h"
- 
- SQLINTEGER my_max_rows= 100;
