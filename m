From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beanhub-cli: fix build
Date: Sun, 24 Aug 2025 18:29:34 +0000
Message-ID: <436541.patch.7bb0ec5357cb@nixpkgs.nixlore.dev>
In-Reply-To: <436541@nixpkgs.nixlore.dev>
References: <436541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436541/commits/7bb0ec5357cbf8c13cc208ad2b858d70a70d8d78
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanhub-cli/default.nix           | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
index 178476f284b9..44e60ffd23e5 100644
--- a/pkgs/development/python-modules/beanhub-cli/default.nix
+++ b/pkgs/development/python-modules/beanhub-cli/default.nix
@@ -4,16 +4,18 @@
   buildPythonPackage,
   pythonOlder,
   pytestCheckHook,
+  versionCheckHook,
 
   # dependencies
   beancount-black,
   beancount-parser,
   beanhub-forms,
   beanhub-import,
+  beanhub-inbox,
   click,
   fastapi,
   jinja2,
-  poetry-core,
+  hatchling,
   pydantic-settings,
   pydantic,
   pyyaml,
@@ -31,8 +33,8 @@
   tomli,
 
   # tests
-  pytest,
   pytest-asyncio,
+  pytest-factoryboy,
   pytest-httpx,
   pytest-mock,
 }:
@@ -55,13 +57,14 @@ buildPythonPackage rec {
     "rich"
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     beancount-black
     beancount-parser
     beanhub-forms
     beanhub-import
+    beanhub-inbox
     click
     fastapi
     jinja2
@@ -95,11 +98,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-factoryboy
     pytest-httpx
     pytest-mock
     pytestCheckHook
+    versionCheckHook
   ]
   ++ lib.flatten (lib.attrValues optional-dependencies);
+  versionCheckProgramArg = "--version";
 
   pythonImportsCheck = [ "beanhub_cli" ];
 
