From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.beanhub-cli: add beanhub-inbox
Date: Sat, 06 Sep 2025 19:02:30 +0000
Message-ID: <440739.patch.26b22f45a658@nixpkgs.nixlore.dev>
In-Reply-To: <440739@nixpkgs.nixlore.dev>
References: <440739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440739/commits/26b22f45a65806ee1e140e9643a1d8de423465d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beanhub-cli/default.nix      | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
index 178476f284b9..5b814c7023c8 100644
--- a/pkgs/development/python-modules/beanhub-cli/default.nix
+++ b/pkgs/development/python-modules/beanhub-cli/default.nix
@@ -3,17 +3,17 @@
   fetchFromGitHub,
   buildPythonPackage,
   pythonOlder,
-  pytestCheckHook,
+  hatchling,
 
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
   pydantic-settings,
   pydantic,
   pyyaml,
@@ -31,10 +31,11 @@
   tomli,
 
   # tests
-  pytest,
   pytest-asyncio,
+  pytest-factoryboy,
   pytest-httpx,
   pytest-mock,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -51,17 +52,16 @@ buildPythonPackage rec {
     hash = "sha256-hreVGsptCGW6L3rj6Ec8+lefZWpQ4tZtUEJI+NxTO7w=";
   };
 
-  pythonRelaxDeps = [
-    "rich"
-  ];
+  pythonRelaxDeps = [ "rich" ];
 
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
@@ -95,6 +95,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest-asyncio
+    pytest-factoryboy
     pytest-httpx
     pytest-mock
     pytestCheckHook
@@ -105,10 +106,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Command line tools for BeanHub or Beancount users";
-    mainProgram = "bh";
     homepage = "https://github.com/LaunchPlatform/beanhub-cli/";
     changelog = "https://github.com/LaunchPlatform/beanhub-cli/releases/tag/${src.tag}";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ fangpen ];
+    mainProgram = "bh";
   };
 }
