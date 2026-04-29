From: "Chad Gregory" <chad_gregory@moriroku-na.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php.extensions.pdo_sqlsrv, php.extensions.sqlsrv: 5.10.1/5.12.0 -> 5.13.0
Date: Wed, 29 Apr 2026 12:51:05 +0000
Message-ID: <514726.patch.89d745e6dfaf@nixpkgs.nixlore.dev>
In-Reply-To: <514726@nixpkgs.nixlore.dev>
References: <514726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514726/commits/89d745e6dfaf978d59b7b00494619eed55bd1463
X-GitHub-Login: shaqaruden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdo_sqlsrv/default.nix | 11 +++++------
 pkgs/development/php-packages/sqlsrv/default.nix     |  9 ++++-----
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/php-packages/pdo_sqlsrv/default.nix b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
index 947e14216d53..61721e810fd0 100644
--- a/pkgs/development/php-packages/pdo_sqlsrv/default.nix
+++ b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
@@ -6,22 +6,21 @@
   unixodbc,
   php,
 }:
-
 buildPecl {
   pname = "pdo_sqlsrv";
 
-  version = "5.10.1";
-  sha256 = "sha256-x4VBlqI2vINQijRvjG7x35mbwh7rvYOL2wUTIV4GKK0=";
+  version = "5.13.0";
+  sha256 = "sha256-76hZvMSNl/JSaNvevx2yXyVhDX+jaz7pEHPByZQR4kw=";
 
-  internalDeps = [ php.extensions.pdo ];
+  internalDeps = [php.extensions.pdo];
 
-  buildInputs = [ unixodbc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+  buildInputs = [unixodbc] ++ lib.optionals stdenv.hostPlatform.isDarwin [libiconv];
 
   meta = {
     description = "Microsoft Drivers for PHP for SQL Server";
     license = lib.licenses.mit;
     homepage = "https://github.com/Microsoft/msphpsql";
-    teams = [ lib.teams.php ];
+    teams = [lib.teams.php];
     broken = lib.versionAtLeast php.version "8.5";
   };
 }
diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
index 7aa6f0047bae..17c7bd613a25 100644
--- a/pkgs/development/php-packages/sqlsrv/default.nix
+++ b/pkgs/development/php-packages/sqlsrv/default.nix
@@ -5,19 +5,18 @@
   unixodbc,
   libiconv,
 }:
-
 buildPecl {
   pname = "sqlsrv";
 
-  version = "5.12.0";
-  sha256 = "sha256-qeu4gLKlWNPWaE9uaALFPFv/pJ4e5g0Uc6cST8nLcq0=";
+  version = "5.13.0";
+  sha256 = "sha256-MdbCg1oFp7btDw3bZ1VsqRRlKlelccJokfAtitmbflw=";
 
-  buildInputs = [ unixodbc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+  buildInputs = [unixodbc] ++ lib.optionals stdenv.hostPlatform.isDarwin [libiconv];
 
   meta = {
     description = "Microsoft Drivers for PHP for SQL Server";
     license = lib.licenses.mit;
     homepage = "https://github.com/Microsoft/msphpsql";
-    teams = [ lib.teams.php ];
+    teams = [lib.teams.php];
   };
 }
