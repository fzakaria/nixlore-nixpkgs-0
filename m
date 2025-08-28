From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.skops: update inputs
Date: Thu, 28 Aug 2025 08:06:01 +0000
Message-ID: <437831.patch.fba9afc2f636@nixpkgs.nixlore.dev>
In-Reply-To: <437831@nixpkgs.nixlore.dev>
References: <437831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437831/commits/fba9afc2f63678462d7213b49840dd8d303e1fb5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skops/default.nix          | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
index 4356e4fe4983..2f6045014129 100644
--- a/pkgs/development/python-modules/skops/default.nix
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -1,16 +1,21 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   hatchling,
-  pytestCheckHook,
-  pytest-cov-stub,
   huggingface-hub,
   matplotlib,
+  numpy,
+  packaging,
   pandas,
+  prettytable,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  pyyaml,
+  rich,
   scikit-learn,
-  stdenv,
   streamlit,
   tabulate,
 }:
@@ -30,7 +35,9 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   dependencies = [
-    huggingface-hub
+    numpy
+    packaging
+    prettytable
     scikit-learn
     tabulate
   ];
@@ -38,19 +45,22 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     matplotlib
     pandas
-    pytestCheckHook
     pytest-cov-stub
+    pytestCheckHook
+    pyyaml
     streamlit
   ];
+  optional-dependencies = {
+    rich = [ rich ];
+  };  
   enabledTestPaths = [ "skops" ];
   disabledTests = [
     # flaky
     "test_base_case_works_as_expected"
+    # fairlearn is not available in nixpkgs
+    "TestAddFairlearnMetricFrame"
   ];
   disabledTestPaths = [
-    # try to download data from Huggingface Hub:
-    "skops/hub_utils/tests"
-    "skops/card/tests"
     # minor output formatting issue
     "skops/card/_model_card.py"
   ]
