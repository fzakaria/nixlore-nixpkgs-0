From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] python313Packages.pysigma: 0.11.23 -> 1.0.2
Date: Mon, 22 Dec 2025 19:31:09 +0000
Message-ID: <473396.patch.094cbc69de00@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/094cbc69de005bda99a7894539bbd7b1b165bf62
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/SigmaHQ/pySigma/releases/tag/v1.0.2
---
 .../python-modules/pysigma/default.nix        | 34 ++++++++++++++-----
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma/default.nix b/pkgs/development/python-modules/pysigma/default.nix
index 2c45b9d91e3f..a635a6135f9c 100644
--- a/pkgs/development/python-modules/pysigma/default.nix
+++ b/pkgs/development/python-modules/pysigma/default.nix
@@ -1,52 +1,70 @@
 {
   lib,
   buildPythonPackage,
+  diskcache-stubs,
+  diskcache,
   fetchFromGitHub,
   jinja2,
   packaging,
   poetry-core,
   pyparsing,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   requests,
+  types-pyyaml,
+  typing-extensions,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "pysigma";
-  version = "0.11.23";
+  version = "1.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma";
     tag = "v${version}";
-    hash = "sha256-mRDevojeVHgp66RTB90XXeEGP8LYlWCLGmAMv9DW3SA=";
+    hash = "sha256-s/czHIwQzcDvK6PBEFflYnT0S97qDUoYiH5ZPlnhMGE=";
   };
 
   pythonRelaxDeps = [
+    "diskcache-stubs"
     "jinja2"
     "packaging"
+    "pyparsing"
+    "types-pyyaml"
   ];
 
   build-system = [ poetry-core ];
 
   dependencies = [
+    diskcache
+    diskcache-stubs
     jinja2
     packaging
     pyparsing
     pyyaml
     requests
+    types-pyyaml
+    typing-extensions
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   disabledTests = [
     # Tests require network connection
     "test_sigma_plugin_directory_default"
+    "test_sigma_plugin_directory_get_plugins_compatible"
+    "test_sigma_plugin_find_compatible_version"
     "test_sigma_plugin_installation"
+    "test_sigma_plugin_pysigma_version_from_pypi"
+    "test_sigma_plugin_version_compatible"
+    "test_validator_valid_attack_tags_online"
+    "test_validator_valid_d3fend_tags_online"
   ];
 
   pythonImportsCheck = [ "sigma" ];
@@ -54,8 +72,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to parse and convert Sigma rules into queries";
     homepage = "https://github.com/SigmaHQ/pySigma";
-    changelog = "https://github.com/SigmaHQ/pySigma/releases/tag/v${version}";
-    license = with lib.licenses; [ lgpl21Only ];
+    changelog = "https://github.com/SigmaHQ/pySigma/releases/tag/${src.tag}";
+    license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ fab ];
   };
 }
