From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.langchain-community: 0.4.1 -> 0.4.2
Date: Sat, 11 Jul 2026 19:38:45 +0000
Message-ID: <540836.patch.31d72a68f770@nixpkgs.nixlore.dev>
In-Reply-To: <540836@nixpkgs.nixlore.dev>
References: <540836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540836/commits/31d72a68f770442fa2e8c22ddb88b19e84bc87d7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-community/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index ccc254acac7d..8bf1c6cc0e4f 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -5,7 +5,7 @@
   pythonAtLeast,
 
   # build-system
-  pdm-backend,
+  hatchling,
 
   # dependencies
   aiohttp,
@@ -23,9 +23,6 @@
 
   # tests
   blockbuster,
-  duckdb,
-  duckdb-engine,
-  httpx,
   langchain-tests,
   lark,
   pandas,
@@ -43,19 +40,19 @@
 
 buildPythonPackage rec {
   pname = "langchain-community";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-community";
     tag = "libs/community/v${version}";
-    hash = "sha256-N92YDmej2shQQlktr0veFOKyGFWemFj0hdJIYu1rYSc=";
+    hash = "sha256-I9xULsg+tlXM3Brh6Xa5xvFENx8zn4FRZ1/evNEh8UY=";
   };
 
   sourceRoot = "${src.name}/libs/community";
 
-  build-system = [ pdm-backend ];
+  build-system = [ hatchling ];
 
   # Only needed for mixed python 3.12/3.13 builds
   pythonRelaxDeps = [
@@ -81,9 +78,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     blockbuster
-    duckdb
-    duckdb-engine
-    httpx
     langchain-tests
     lark
     pandas
