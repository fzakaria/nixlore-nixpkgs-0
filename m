From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.pydantic-settings: 2.12.0 -> 2.14.2
Date: Sun, 23 Aug 2026 23:50:47 +0000
Message-ID: <555900.patch.10705c93fd2c@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/10705c93fd2cac137bf50573b7c928ddb4d02e15
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/pydantic-settings/compare/v2.12.0...v2.14.2
---
 .../python-modules/pydantic-settings/default.nix  | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
index 206e8ff3b554..db68a58f7c94 100644
--- a/pkgs/development/python-modules/pydantic-settings/default.nix
+++ b/pkgs/development/python-modules/pydantic-settings/default.nix
@@ -5,7 +5,7 @@
   hatchling,
   pydantic,
   python-dotenv,
-  pytestCheckHook,
+  pytest9_0CheckHook,
   pytest-examples,
   pytest-mock,
 }:
@@ -13,14 +13,14 @@
 let
   self = buildPythonPackage rec {
     pname = "pydantic-settings";
-    version = "2.12.0";
+    version = "2.14.2";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "pydantic";
       repo = "pydantic-settings";
       tag = "v${version}";
-      hash = "sha256-5SfF5Wfs/iLThd5xL/5C+qOQfg8s/9WUCSc5qag7CY0=";
+      hash = "sha256-7h0Jr/0qGJmve6fav9hKR1npDz29zD6Cci8h1TmuK4M=";
     };
 
     build-system = [ hatchling ];
@@ -33,14 +33,15 @@ let
     pythonImportsCheck = [ "pydantic_settings" ];
 
     nativeCheckInputs = [
-      pytestCheckHook
+      pytest9_0CheckHook
       pytest-examples
       pytest-mock
     ];
 
-    disabledTests = [
-      # expected to fail
-      "test_docs_examples[docs/index.md:212-246]"
+    disabledTestPaths = [
+      # fail with our version of ruff, can be removed once we have
+      # https://github.com/pydantic/pydantic-settings/pull/924
+      "tests/test_docs.py::test_docs_examples"
     ];
 
     preCheck = ''
