From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-survival: 0.27.0 -> 0.28.0
Date: Tue, 01 Sep 2026 00:51:15 +0000
Message-ID: <558637.patch.49acaf0f7441@nixpkgs.nixlore.dev>
In-Reply-To: <558637@nixpkgs.nixlore.dev>
References: <558637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558637/commits/49acaf0f74415d4f0ec91f3549d901f53c04fcec
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scikit-survival/default.nix               | 64 +++++++++++++------
 1 file changed, 44 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
index 78ce097cbe35..602357de643b 100644
--- a/pkgs/development/python-modules/scikit-survival/default.nix
+++ b/pkgs/development/python-modules/scikit-survival/default.nix
@@ -22,19 +22,42 @@
   scipy,
 
   # tests
+  polars,
   pytestCheckHook,
 }:
 
+let
+  # very long tests, skipped in the main build and exercised by passthru.tests
+  slowTests = [
+    "test_coxph"
+    "test_datasets"
+    "test_ensemble_selection"
+    "test_minlip"
+    "test_pandas_inputs"
+    "test_survival_svm"
+    "test_tree"
+  ];
+  flakyTests =
+    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+      # Flaky numerical assertion (AssertionError)
+      "test_baseline_predict"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      # floating point mismatch on aarch64
+      # 27079905.88052468 too far from 27079905.880496684
+      "test_coxnet"
+    ];
+in
 buildPythonPackage (finalAttrs: {
   pname = "scikit-survival";
-  version = "0.27.0";
+  version = "0.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sebp";
     repo = "scikit-survival";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BP4kfYt4W9QCklkJ5DDE6Zquca2LhRZGFsKmD9qb7vk=";
+    hash = "sha256-vqBKw/CvYg4VLsdxm9CjeN2sfT5keeg1oWTGaFM1MZg=";
   };
 
   postPatch = ''
@@ -75,26 +98,27 @@ buildPythonPackage (finalAttrs: {
     rm -rf sksurv
   '';
 
-  disabledTests = [
-    # very long tests, unnecessary for a leaf package
-    "test_coxph"
-    "test_datasets"
-    "test_ensemble_selection"
-    "test_minlip"
-    "test_pandas_inputs"
-    "test_survival_svm"
-    "test_tree"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # Flaky numerical assertion (AssertionError)
-    "test_baseline_predict"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    # floating point mismatch on aarch64
-    # 27079905.88052468 to far from 27079905.880496684
-    "test_coxnet"
+  # These tests require polars, which is heavy; exercised via passthru
+  disabledTestPaths = [
+    "tests/test_dataframe.py"
+    "tests/test_io.py"
+    "tests/test_polars_clinical_kernel.py"
+    "tests/test_polars_column.py"
+    "tests/test_polars_datasets.py"
+    "tests/test_polars_estimators.py"
+    "tests/test_polars_preprocessing.py"
+    "tests/test_polars_util.py"
   ];
 
+  disabledTests = slowTests ++ flakyTests;
+
+  passthru.tests.full = finalAttrs.finalPackage.overridePythonAttrs (old: {
+    pname = old.pname + "-full-tests";
+    nativeCheckInputs = old.nativeCheckInputs ++ [ polars ];
+    disabledTests = flakyTests;
+    disabledTestPaths = [ ];
+  });
+
   meta = {
     description = "Survival analysis built on top of scikit-learn";
     homepage = "https://github.com/sebp/scikit-survival";
