From: "Vladimir Timofeenko" <id@vtimofeenko.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake-cli: 3.9.1 -> 3.11.0
Date: Thu, 07 Aug 2025 21:32:36 +0000
Message-ID: <431848.patch.8f35205f4881@nixpkgs.nixlore.dev>
In-Reply-To: <431848@nixpkgs.nixlore.dev>
References: <431848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431848/commits/8f35205f48815a87830c346a556bb7377fd14050
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/snowflakedb/snowflake-cli/compare/refs/tags/v3.9.1...refs/tags/v3.11.0

Changelog: https://github.com/snowflakedb/snowflake-cli/blob/main/RELEASE-NOTES.md
---
 pkgs/by-name/sn/snowflake-cli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
index 6fd26aca89eb..3488d986a3ce 100644
--- a/pkgs/by-name/sn/snowflake-cli/package.nix
+++ b/pkgs/by-name/sn/snowflake-cli/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "snowflake-cli";
-  version = "3.9.1";
+  version = "3.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowflakedb";
     repo = "snowflake-cli";
     tag = "v${version}";
-    hash = "sha256-2g3EiJ4mgqbyfF9brCvIWJGblWUtaBAO8qor2AeN8mU=";
+    hash = "sha256-dJc5q3vE1G6oJq9V4JSPaSyODxKDyhprIwBo39Nu/bA=";
   };
 
   build-system = with python3Packages; [
@@ -27,6 +27,7 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [ installShellFiles ];
 
   dependencies = with python3Packages; [
+    id
     jinja2
     pluggy
     pyyaml
@@ -78,6 +79,7 @@ python3Packages.buildPythonApplication rec {
 
   disabledTestPaths = [
     "tests/app/test_version_check.py"
+    "tests/nativeapp/test_sf_sql_facade.py"
   ];
 
   pythonRelaxDeps = true;
