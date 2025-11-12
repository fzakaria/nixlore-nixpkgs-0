From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.langchain-mongodb: 0.2.0 -> 0.8.0
Date: Wed, 12 Nov 2025 19:23:32 +0000
Message-ID: <461021.patch.59ae77c9e1a3@nixpkgs.nixlore.dev>
In-Reply-To: <461021@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021/commits/59ae77c9e1a3d420e538cce8e682158693b13db0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-mongodb/default.nix             | 33 +++++++++++++++----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index a25566f7de56..bf8e928a4ef9 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -4,16 +4,24 @@
   fetchFromGitHub,
 
   # build-system
-  poetry-core,
+  hatchling,
 
   # dependencies
+  langchain,
+  langchain-classic,
   langchain-core,
+  langchain-text-splitters,
+  lark,
   numpy,
   pymongo,
 
   freezegun,
   httpx,
-  langchain,
+  langchain-community,
+  langchain-ollama,
+  langchain-openai,
+  langchain-tests,
+  mongomock,
   pytest-asyncio,
   pytestCheckHook,
   pytest-mock,
@@ -25,19 +33,19 @@
 
 buildPythonPackage rec {
   pname = "langchain-mongodb";
-  version = "0.2.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-mongodb";
     tag = "libs/langchain-mongodb/v${version}";
-    hash = "sha256-Jd9toXkS9dGtSIrJQ/5W+swV1z2BJOJKBtkyGzj3oSc=";
+    hash = "sha256-TpEiTQe4nZEhb7yWdm73oKaHGr58Ej3cNeD1sP5pAxA=";
   };
 
   sourceRoot = "${src.name}/libs/langchain-mongodb";
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   pythonRelaxDeps = [
     # Each component release requests the exact latest core.
@@ -47,7 +55,10 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    langchain
+    langchain-classic
     langchain-core
+    langchain-text-splitters
     numpy
     pymongo
   ];
@@ -55,7 +66,12 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     freezegun
     httpx
-    langchain
+    langchain-community
+    langchain-ollama
+    langchain-openai
+    langchain-tests
+    lark
+    mongomock
     pytest-asyncio
     pytestCheckHook
     pytest-mock
@@ -64,6 +80,11 @@ buildPythonPackage rec {
 
   enabledTestPaths = [ "tests/unit_tests" ];
 
+  disabledTestPaths = [
+    # Expects a MongoDB cluster and are very slow
+    "tests/unit_tests/test_index.py"
+  ];
+
   pythonImportsCheck = [ "langchain_mongodb" ];
 
   passthru = {
