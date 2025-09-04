From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.cyclonedx-python-lib: fix build
Date: Thu, 04 Sep 2025 22:52:37 +0000
Message-ID: <440268.patch.f576436295d1@nixpkgs.nixlore.dev>
In-Reply-To: <440268@nixpkgs.nixlore.dev>
References: <440268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440268/commits/f576436295d1a3f35bda992a531e96f5ae648ab8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cyclonedx-python-lib/default.nix          | 39 +++++++------------
 1 file changed, 14 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
index 2b3b5c5c27b8..bc8cc788656e 100644
--- a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
+++ b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
@@ -3,8 +3,8 @@
   buildPythonPackage,
   ddt,
   fetchFromGitHub,
-  importlib-metadata,
   jsonschema,
+  referencing,
   license-expression,
   lxml,
   packageurl-python,
@@ -12,12 +12,8 @@
   poetry-core,
   pytestCheckHook,
   pythonOlder,
-  requirements-parser,
   sortedcontainers,
-  setuptools,
-  toml,
-  types-setuptools,
-  types-toml,
+  typing-extensions,
   xmldiff,
 }:
 
@@ -40,25 +36,25 @@ buildPythonPackage rec {
   build-system = [ poetry-core ];
 
   dependencies = [
-    importlib-metadata
-    license-expression
     packageurl-python
-    requirements-parser
-    setuptools
-    sortedcontainers
-    toml
     py-serializable
-    types-setuptools
-    types-toml
+    sortedcontainers
+    license-expression
+  ]
+  ++ lib.optionals (pythonOlder "3.13") [
+    typing-extensions
   ];
 
   optional-dependencies = {
     validation = [
       jsonschema
+      referencing
       lxml
-    ];
+    ]
+    ++ jsonschema.optional-dependencies.format-nongpl;
     json-validation = [
       jsonschema
+      referencing
     ];
     xml-validation = [
       lxml
@@ -84,20 +80,13 @@ buildPythonPackage rec {
     # These tests require network access
     "test_bom_v1_3_with_metadata_component"
     "test_bom_v1_4_with_metadata_component"
-    # AssertionError: <ValidationError: "{'algorithm': 'ES256', ...
-    "TestJson"
-  ];
-
-  disabledTestPaths = [
-    # Test failures seem py-serializable related
-    "tests/test_output_xml.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python library for generating CycloneDX SBOMs";
     homepage = "https://github.com/CycloneDX/cyclonedx-python-lib";
     changelog = "https://github.com/CycloneDX/cyclonedx-python-lib/releases/tag/${src.tag}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
