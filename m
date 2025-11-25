From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ds-{reporting,analysis,xbom}: build from dep-scan
Date: Tue, 25 Nov 2025 08:34:31 +0000
Message-ID: <464841.patch.ecf8e65d8457@nixpkgs.nixlore.dev>
In-Reply-To: <464841@nixpkgs.nixlore.dev>
References: <464841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464841/commits/ecf8e65d8457dfe17e2d41f81b5f653ac4d14ef6
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source, which also means they're updated from `6.0.0b3` to `6.0.0b5`.
---
 .../ds-analysis-lib/default.nix               | 37 +++++++++----------
 .../ds-reporting-lib/default.nix              | 27 +++++++-------
 .../python-modules/ds-xbom-lib/default.nix    | 27 +++++++-------
 3 files changed, 46 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
index 66df91b9d28e..c9b9442bca1c 100644
--- a/pkgs/development/python-modules/ds-analysis-lib/default.nix
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -1,13 +1,19 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  dep-scan,
+
+  # build
   setuptools,
+
+  # deps
   appthreat-vulnerability-db,
   custom-json-diff,
   cvss,
   rich,
   toml,
+
+  # test
   writableTmpDirAsHomeHook,
   pytestCheckHook,
   pytest-cov-stub,
@@ -15,17 +21,14 @@
 
 buildPythonPackage rec {
   pname = "ds-analysis-lib";
-  version = "6.0.0b3";
+  inherit (dep-scan) version src;
   pyproject = true;
 
-  # pypi because library is embedded into another project's repo
-  src = fetchPypi {
-    inherit version;
-    pname = "ds_analysis_lib";
-    hash = "sha256-XZZzAxQJk65Xoq6z2OadlHUN0REYTjKmSvwz17tvVqc=";
-  };
+  sourceRoot = "${src.name}/packages/analysis-lib";
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+  ];
 
   dependencies = [
     appthreat-vulnerability-db
@@ -37,12 +40,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "analysis_lib" ];
 
-  # relies on data files that pypi doesn't include
-  disabledTestPaths = [
-    "tests/test_analysis.py"
-    "tests/test_csaf.py"
-  ];
-
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
     pytestCheckHook
@@ -51,9 +48,11 @@ buildPythonPackage rec {
 
   meta = {
     description = "Analysis library for owasp depscan";
-    homepage = "https://pypi.org/project/ds-analysis-lib/";
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
-    teams = [ lib.teams.ngi ];
-    license = with lib.licenses; [ mit ];
+    inherit (dep-scan.meta)
+      homepage
+      license
+      maintainers
+      teams
+      ;
   };
 }
diff --git a/pkgs/development/python-modules/ds-reporting-lib/default.nix b/pkgs/development/python-modules/ds-reporting-lib/default.nix
index 45477ea9dd8c..61c75c41bc80 100644
--- a/pkgs/development/python-modules/ds-reporting-lib/default.nix
+++ b/pkgs/development/python-modules/ds-reporting-lib/default.nix
@@ -1,23 +1,22 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  dep-scan,
+
+  # build
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ds-reporting-lib";
-  version = "6.0.0b5";
+  inherit (dep-scan) version src;
   pyproject = true;
 
-  # pypi because library is embedded into another project's repo
-  src = fetchPypi {
-    inherit version;
-    pname = "ds_reporting_lib";
-    hash = "sha256-hxjNRUOorjjbuJkFpscTN3VB5NJywLZ6Ux+dB1Q1FyU=";
-  };
+  sourceRoot = "${src.name}/packages/reporting-lib";
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+  ];
 
   pythonImportsCheck = [ "reporting_lib" ];
 
@@ -26,9 +25,11 @@ buildPythonPackage rec {
 
   meta = {
     description = "Reporting library for owasp depscan";
-    homepage = "https://pypi.org/project/ds-reporting-lib/";
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
-    teams = [ lib.teams.ngi ];
-    license = with lib.licenses; [ mit ];
+    inherit (dep-scan.meta)
+      homepage
+      license
+      maintainers
+      teams
+      ;
   };
 }
diff --git a/pkgs/development/python-modules/ds-xbom-lib/default.nix b/pkgs/development/python-modules/ds-xbom-lib/default.nix
index c903f2e0a20f..96aa18f76817 100644
--- a/pkgs/development/python-modules/ds-xbom-lib/default.nix
+++ b/pkgs/development/python-modules/ds-xbom-lib/default.nix
@@ -1,23 +1,22 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  dep-scan,
+
+  # build
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ds-xbom-lib";
-  version = "6.0.0b5";
+  inherit (dep-scan) version src;
   pyproject = true;
 
-  # pypi because library is embedded into another project's repo
-  src = fetchPypi {
-    inherit version;
-    pname = "ds_xbom_lib";
-    hash = "sha256-IAqKqwetoQu1Fwb2tr4UjA3WztIIq5so/WE++Ov0VTw=";
-  };
+  sourceRoot = "${src.name}/packages/xbom-lib";
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+  ];
 
   pythonImportsCheck = [ "xbom_lib" ];
 
@@ -26,9 +25,11 @@ buildPythonPackage rec {
 
   meta = {
     description = "xBOM library for owasp depscan";
-    homepage = "https://pypi.org/project/ds-xbom-lib/";
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
-    teams = [ lib.teams.ngi ];
-    license = with lib.licenses; [ mit ];
+    inherit (dep-scan.meta)
+      homepage
+      license
+      maintainers
+      teams
+      ;
   };
 }
