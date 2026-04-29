From: "Chad Gregory" <chad_gregory@moriroku-na.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php.extensions.pdo_sqlsrv, php.extensions.sqlsrv: fix formatting
Date: Wed, 29 Apr 2026 12:51:06 +0000
Message-ID: <514726.patch.e218e534c476@nixpkgs.nixlore.dev>
In-Reply-To: <514726@nixpkgs.nixlore.dev>
References: <514726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514726/commits/e218e534c47635ad246ff0b051e36a0257f1ce6d
X-GitHub-Login: shaqaruden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/pdo_sqlsrv/default.nix | 6 +++---
 pkgs/development/php-packages/sqlsrv/default.nix     | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/php-packages/pdo_sqlsrv/default.nix b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
index 61721e810fd0..7fd2f57c1f8f 100644
--- a/pkgs/development/php-packages/pdo_sqlsrv/default.nix
+++ b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
@@ -12,15 +12,15 @@ buildPecl {
   version = "5.13.0";
   sha256 = "sha256-76hZvMSNl/JSaNvevx2yXyVhDX+jaz7pEHPByZQR4kw=";
 
-  internalDeps = [php.extensions.pdo];
+  internalDeps = [ php.extensions.pdo ];
 
-  buildInputs = [unixodbc] ++ lib.optionals stdenv.hostPlatform.isDarwin [libiconv];
+  buildInputs = [ unixodbc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   meta = {
     description = "Microsoft Drivers for PHP for SQL Server";
     license = lib.licenses.mit;
     homepage = "https://github.com/Microsoft/msphpsql";
-    teams = [lib.teams.php];
+    teams = [ lib.teams.php ];
     broken = lib.versionAtLeast php.version "8.5";
   };
 }
diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
index 17c7bd613a25..fe2f77e5a245 100644
--- a/pkgs/development/php-packages/sqlsrv/default.nix
+++ b/pkgs/development/php-packages/sqlsrv/default.nix
@@ -11,12 +11,12 @@ buildPecl {
   version = "5.13.0";
   sha256 = "sha256-MdbCg1oFp7btDw3bZ1VsqRRlKlelccJokfAtitmbflw=";
 
-  buildInputs = [unixodbc] ++ lib.optionals stdenv.hostPlatform.isDarwin [libiconv];
+  buildInputs = [ unixodbc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   meta = {
     description = "Microsoft Drivers for PHP for SQL Server";
     license = lib.licenses.mit;
     homepage = "https://github.com/Microsoft/msphpsql";
-    teams = [lib.teams.php];
+    teams = [ lib.teams.php ];
   };
 }
