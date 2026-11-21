From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unixodbcDrivers.sqlite: enable strictDeps, enable structuredAttrs, use finalAttrs
Date: Sat, 21 Nov 2026 13:35:23 +0000
Message-ID: <591311.patch.efc27da52ba1@nixpkgs.nixlore.dev>
In-Reply-To: <591311@nixpkgs.nixlore.dev>
References: <591311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591311/commits/efc27da52ba10661472f5740f8550c8096b7f5e2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unixODBCDrivers/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 8804fa0a7331..f51bff0d462b 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -118,12 +118,12 @@
     };
   });
 
-  sqlite = stdenv.mkDerivation rec {
+  sqlite = stdenv.mkDerivation (finalAttrs: {
     pname = "sqlite-connector-odbc";
     version = "0.99991";
 
     src = fetchurl {
-      url = "http://www.ch-werner.de/sqliteodbc/sqliteodbc-${version}.tar.gz";
+      url = "http://www.ch-werner.de/sqliteodbc/sqliteodbc-${finalAttrs.version}.tar.gz";
       hash = "sha256-TZStuNPN4fqUoorrDfzHvnMUW8383z1eIlQ02zHcilw=";
     };
 
@@ -143,6 +143,8 @@
       libxml2
     ];
 
+    strictDeps = true;
+
     configureFlags = [
       "--with-odbc=${unixodbc}"
       "--with-sqlite3=${sqlite.dev}"
@@ -163,6 +165,8 @@
       driver = "lib/libsqlite3odbc.so";
     };
 
+    __structuredAttrs = true;
+
     meta = {
       description = "ODBC driver for SQLite";
       homepage = "http://www.ch-werner.de/sqliteodbc";
@@ -171,7 +175,7 @@
       platforms = lib.platforms.unix;
       maintainers = [ ];
     };
-  };
+  });
 
   msodbcsql17 = stdenv.mkDerivation rec {
     pname = "msodbcsql17";
