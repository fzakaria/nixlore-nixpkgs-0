From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unixodbcDrivers.mariadb: modernize
Date: Thu, 09 Apr 2026 16:07:31 +0000
Message-ID: <508355.patch.d0c819d62ce3@nixpkgs.nixlore.dev>
In-Reply-To: <508355@nixpkgs.nixlore.dev>
References: <508355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508355/commits/d0c819d62ce3dcc71701ebb343d9d367b7a015ab
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/unixODBCDrivers/default.nix     | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 1c283249f061..3e2bda487a73 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -45,14 +45,14 @@
 
   duckdb = duckdb-odbc;
 
-  mariadb = stdenv.mkDerivation rec {
+  mariadb = stdenv.mkDerivation (finalAttrs: {
     pname = "mariadb-connector-odbc";
     version = "3.2.9";
 
     src = fetchFromGitHub {
       owner = "mariadb-corporation";
       repo = "mariadb-connector-odbc";
-      rev = version;
+      tag = finalAttrs.version;
       hash = "sha256-VPpQa17dj544G+kx8b93rErvRZxghvAbZN3povPKYrw=";
       # this driver only seems to build correctly when built against the mariadb-connect-c subrepo
       # (see https://github.com/NixOS/nixpkgs/issues/73258)
@@ -60,6 +60,7 @@
     };
 
     nativeBuildInputs = [ cmake ];
+
     buildInputs = [
       unixodbc
       openssl
@@ -69,20 +70,16 @@
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ libkrb5 ];
 
     cmakeFlags = [
-      "-DWITH_EXTERNAL_ZLIB=ON"
-      "-DODBC_LIB_DIR=${lib.getLib unixodbc}/lib"
-      "-DODBC_INCLUDE_DIR=${lib.getDev unixodbc}/include"
-      "-DWITH_OPENSSL=ON"
-      # on darwin this defaults to ON but we want to build against unixodbc
-      "-DWITH_IODBC=OFF"
+      # On darwin this defaults to ON but we want to build against unixodbc
+      (lib.cmakeBool "WITH_IODBC" false)
+      (lib.cmakeBool "WITH_OPENSSL" true)
+      (lib.cmakeBool "WITH_EXTERNAL_ZLIB" true)
+      (lib.cmakeFeature "ODBC_LIB_DIR" "${lib.getLib unixodbc}/lib")
+      (lib.cmakeFeature "ODBC_INCLUDE_DIR" "${lib.getDev unixodbc}/include")
     ];
 
     buildFlags = if stdenv.hostPlatform.isDarwin then [ "maodbc" ] else null;
 
-    env = lib.optionalAttrs stdenv.cc.isGNU {
-      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-    };
-
     installTargets = if stdenv.hostPlatform.isDarwin then [ "install/fast" ] else null;
 
     # see the top of the file for an explanation
@@ -97,7 +94,7 @@
       license = lib.licenses.gpl2;
       platforms = lib.platforms.linux ++ lib.platforms.darwin;
     };
-  };
+  });
 
   sqlite = stdenv.mkDerivation rec {
     pname = "sqlite-connector-odbc";
