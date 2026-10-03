From: "Matthew Wilding" <mbwilding@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cfn-lint: 1.43.3 -> 1.57.1
Date: Sat, 03 Oct 2026 11:00:20 +0000
Message-ID: <569751.patch.cf66f7cc03d6@nixpkgs.nixlore.dev>
In-Reply-To: <569751@nixpkgs.nixlore.dev>
References: <569751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569751/commits/cf66f7cc03d6b62bda4d90ed3175337a11fa1aa4
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aws-cloudformation/cfn-lint/releases/tag/v1.57.1

Assisted-by: Claude Code:claude-sonnet-5-5
---
 .../python-modules/cfn-lint/default.nix       | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index a14902531efa..81dd2a18c4f1 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  aws-sam-translator,
+  boto3,
   buildPythonPackage,
   defusedxml,
   fetchFromGitHub,
@@ -21,20 +21,19 @@
 
 buildPythonPackage rec {
   pname = "cfn-lint";
-  version = "1.43.3";
+  version = "1.57.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws-cloudformation";
     repo = "cfn-lint";
     tag = "v${version}";
-    hash = "sha256-tolQ7O6J/pfmtw29t8SGBDEDGiTOsJdc/mI3ulUseKo=";
+    hash = "sha256-rk7CZOg7i/hgMZFk2hoMrTc6JR5dDRZyR5pMk7wcP1A=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    aws-sam-translator
     jsonpatch
     networkx
     pyyaml
@@ -54,6 +53,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    boto3
     defusedxml
     mock
     pytestCheckHook
@@ -67,15 +67,13 @@ buildPythonPackage rec {
   disabledTests = [
     # Requires git directory
     "test_update_docs"
+    # Requires network access
+    "test_update_force"
   ];
 
   disabledTestPaths = [
-    # unexpected exit code afer nodejs_24 24.16.0 update
-    "test/integration/test_quickstart_templates.py::TestQuickStartTemplates::test_templates"
-    "test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_module_integration"
-    "test/integration/test_quickstart_templates_non_strict.py::TestQuickStartTemplates::test_templates"
-    "test/integration/test_good_templates.py::TestQuickStartTemplates::test_module_integration"
-    "test/integration/test_good_templates.py::TestQuickStartTemplates::test_templates"
+    # Requires full schemas downloaded with `cfn-lint -u`
+    "test/integration"
   ];
 
   pythonImportsCheck = [ "cfnlint" ];
@@ -85,7 +83,7 @@ buildPythonPackage rec {
     mainProgram = "cfn-lint";
     homepage = "https://github.com/aws-cloudformation/cfn-lint";
     changelog = "https://github.com/aws-cloudformation/cfn-lint/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license = lib.licenses.mit0;
     maintainers = [ ];
   };
 }
