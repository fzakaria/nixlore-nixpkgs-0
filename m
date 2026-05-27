From: "Laurent Arnoud" <laurent.arnoud@platform.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.{pdo_sqlsrv,sqlsrv}: 5.13.0 -> 5.13.3
Date: Wed, 27 May 2026 08:17:18 +0000
Message-ID: <524727.patch.9a026d283954@nixpkgs.nixlore.dev>
In-Reply-To: <524727@nixpkgs.nixlore.dev>
References: <524727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524727/commits/9a026d28395493154bf96a0ec9a776fd6af0f835
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/microsoft/msphpsql/releases/tag/v5.13.1
- https://github.com/microsoft/msphpsql/releases/tag/v5.13.2
- https://github.com/microsoft/msphpsql/releases/tag/v5.13.3

pdo_sqlsrv builds and loads on PHP 8.5 since 5.13.0, so relax its
broken marker to PHP 8.6, which neither extension supports yet.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/php-packages/pdo_sqlsrv/default.nix | 6 +++---
 pkgs/development/php-packages/sqlsrv/default.nix     | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/php-packages/pdo_sqlsrv/default.nix b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
index 7fd2f57c1f8f..865376eba6bc 100644
--- a/pkgs/development/php-packages/pdo_sqlsrv/default.nix
+++ b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
@@ -9,8 +9,8 @@
 buildPecl {
   pname = "pdo_sqlsrv";
 
-  version = "5.13.0";
-  sha256 = "sha256-76hZvMSNl/JSaNvevx2yXyVhDX+jaz7pEHPByZQR4kw=";
+  version = "5.13.3";
+  sha256 = "sha256-GYp7N9oGWNNqk9FYoOwXmxN7Ok0kHJCmZQrp7o+R7Eo=";
 
   internalDeps = [ php.extensions.pdo ];
 
@@ -21,6 +21,6 @@ buildPecl {
     license = lib.licenses.mit;
     homepage = "https://github.com/Microsoft/msphpsql";
     teams = [ lib.teams.php ];
-    broken = lib.versionAtLeast php.version "8.5";
+    broken = lib.versionAtLeast php.version "8.6";
   };
 }
diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
index cc318b7e536f..8f31d06628e4 100644
--- a/pkgs/development/php-packages/sqlsrv/default.nix
+++ b/pkgs/development/php-packages/sqlsrv/default.nix
@@ -9,8 +9,8 @@
 buildPecl {
   pname = "sqlsrv";
 
-  version = "5.13.0";
-  sha256 = "sha256-MdbCg1oFp7btDw3bZ1VsqRRlKlelccJokfAtitmbflw=";
+  version = "5.13.3";
+  sha256 = "sha256-HDCSynk7tnACygIsQSqsq7eaMpfucAXjt8yRsecWbSI=";
 
   buildInputs = [ unixodbc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
