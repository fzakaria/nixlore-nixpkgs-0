From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/61] python3Packages.cachier: 4.1.0 -> 4.2.0
Date: Sun, 07 Jun 2026 16:47:18 +0000
Message-ID: <529192.patch.432ff0c84d45@nixpkgs.nixlore.dev>
In-Reply-To: <529192@nixpkgs.nixlore.dev>
References: <529192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529192/commits/432ff0c84d4529074a91c12a035aba6f82fe43fb
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/python-cachier/cachier/releases/tag/v4.2.0
---
 pkgs/development/python-modules/cachier/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cachier/default.nix b/pkgs/development/python-modules/cachier/default.nix
index 1db5698775c6..cf13e7cf360f 100644
--- a/pkgs/development/python-modules/cachier/default.nix
+++ b/pkgs/development/python-modules/cachier/default.nix
@@ -6,9 +6,12 @@
   setuptools,
   click,
   watchdog,
+  pympler,
   portalocker,
   pytestCheckHook,
   pytest-cov-stub,
+  pytest-asyncio,
+  aiosqlite,
   sqlalchemy,
   pymongo,
   dnspython,
@@ -19,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "cachier";
-  version = "4.1.0";
+  version = "4.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-cachier";
     repo = "cachier";
     tag = "v${version}";
-    hash = "sha256-FmrwH5Ksmgt0HA5eUN5LU36P5sY4PymRKsUWVkQlvBo=";
+    hash = "sha256-hiyevLMtKV8M8znB2mznHLRM+pVN6uCxZZVf3H0gjTI=";
   };
 
   pythonRemoveDeps = [ "setuptools" ];
@@ -37,6 +40,7 @@ buildPythonPackage rec {
 
   dependencies = [
     watchdog
+    pympler
     portalocker
     # not listed as dep, but needed to run main script entrypoint
     click
@@ -45,6 +49,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
+    pytest-asyncio
+    aiosqlite
     sqlalchemy
     pymongo
     dnspython
@@ -83,7 +89,7 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Keeps breaking due to concurrent access or failing to close the db between tests.
-    "tests/test_sql_core.py"
+    "tests/sql_tests/test_sql_core.py"
   ];
 
   preBuild = ''
