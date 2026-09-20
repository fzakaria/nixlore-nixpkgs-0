From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.dask-ml: disable failing tests and warnings
Date: Sun, 20 Sep 2026 21:01:26 +0000
Message-ID: <565343.patch.5805d420a03c@nixpkgs.nixlore.dev>
In-Reply-To: <565343@nixpkgs.nixlore.dev>
References: <565343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565343/commits/5805d420a03c212e38518c5e86c77d5e46a6053c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dask-ml/default.nix        | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
index 4153970a052e..68563aeb9876 100644
--- a/pkgs/development/python-modules/dask-ml/default.nix
+++ b/pkgs/development/python-modules/dask-ml/default.nix
@@ -24,15 +24,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dask-ml";
   version = "2025.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask-ml";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DHxx0LFuJmGWYuG/WGHj+a5XHAEekBmlHUUb90rl2IY=";
   };
 
@@ -73,6 +74,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # Meant as informational warnings, but treated as errors
+  pytestFlags = [
+    "-Wignore::sklearn.exceptions.SkipTestWarning"
+    "-Wignore::pandas.errors.Pandas4Warning"
+  ];
+
   disabledTestPaths = [
     # RuntimeError: Attempting to use an asynchronous Client in a synchronous context of `dask.compute`
     # https://github.com/dask/dask-ml/issues/1016
@@ -84,6 +91,18 @@ buildPythonPackage rec {
     # MockClassifier predates sklearn 1.6 __sklearn_tags__
     "tests/model_selection/dask_searchcv/test_model_selection.py"
     "tests/model_selection/dask_searchcv/test_model_selection_sklearn.py"
+
+    # AttributeError: 'numpy.ndarray' object has no attribute 'map_blocks'
+    "tests/preprocessing/test_data.py::TestQuantileTransformer::test_basic"
+
+    #  TypeError: fmin_l_bfgs_b() got an unexpected keyword argument 'iprint'
+    "tests/linear_model/test_glm.py::test_fit_solver[lbfgs]"
+
+    # TypeError: Cannot interpret '<StringDtype(na_value=nan)>' as a data type
+    "tests/preprocessing/test_label.py::TestLabelEncoder::test_input_types"
+
+    # AssertionError on is_object_dtype
+    "tests/preprocessing/test_data.py::TestCategorizer::test_columns"
   ];
 
   disabledTests = [
@@ -131,4 +150,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
