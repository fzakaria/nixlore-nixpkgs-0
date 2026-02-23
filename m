From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.skops: fix, cleanup
Date: Mon, 23 Feb 2026 23:29:38 +0000
Message-ID: <493480.patch.b63911f725ee@nixpkgs.nixlore.dev>
In-Reply-To: <493480@nixpkgs.nixlore.dev>
References: <493480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493480/commits/b63911f725ee3c77c3b1c29e17e977f9e290ca24
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/skops/default.nix          | 33 ++++++++++++++-----
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/skops/default.nix b/pkgs/development/python-modules/skops/default.nix
index 27784318853d..c381c19c15e0 100644
--- a/pkgs/development/python-modules/skops/default.nix
+++ b/pkgs/development/python-modules/skops/default.nix
@@ -3,23 +3,28 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
-  huggingface-hub,
-  matplotlib,
+
+  # dependencies
   numpy,
   packaging,
-  pandas,
   prettytable,
+  scikit-learn,
+  tabulate,
+
+  # tests
+  matplotlib,
+  pandas,
   pytest-cov-stub,
   pytestCheckHook,
   pyyaml,
   rich,
-  scikit-learn,
   streamlit,
-  tabulate,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "skops";
   version = "0.13.0";
   pyproject = true;
@@ -27,7 +32,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "skops-dev";
     repo = "skops";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1550LIVyChqP5q4VZmflCXPyXXg4eHJU5AlVQJD2M8c=";
   };
 
@@ -59,8 +64,14 @@ buildPythonPackage rec {
   disabledTests = [
     # flaky
     "test_base_case_works_as_expected"
+
     # fairlearn is not available in nixpkgs
     "TestAddFairlearnMetricFrame"
+
+    # numpy.linalg.LinAlgError: The covariance matrix of class 0 is not full rank.
+    # Increase the value of `reg_param` to reduce the collinearity.
+    "test_can_persist_fitted"
+
   ];
 
   disabledTestPaths = [
@@ -76,6 +87,10 @@ buildPythonPackage rec {
     # Warning from scipy.optimize in skops/io/tests/test_persist.py::test_dump_and_load_with_file_wrapper
     # https://github.com/skops-dev/skops/issues/479
     "-Wignore::DeprecationWarning"
+
+    # FutureWarning: Class PassiveAggressiveClassifier is deprecated; this is deprecated in version
+    # 1.8 and will be removed in 1.10. Use `SGDClassifier(...)` instead.
+    "-Wignore::FutureWarning"
   ];
 
   pythonImportsCheck = [ "skops" ];
@@ -83,9 +98,9 @@ buildPythonPackage rec {
   meta = {
     description = "Library for saving/loading, sharing, and deploying scikit-learn based models";
     homepage = "https://skops.readthedocs.io/en/stable";
-    changelog = "https://github.com/skops-dev/skops/releases/tag/${src.tag}";
+    changelog = "https://github.com/skops-dev/skops/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.bcdarwin ];
     mainProgram = "skops";
   };
-}
+})
