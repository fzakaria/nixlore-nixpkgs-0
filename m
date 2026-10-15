From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-learn: 1.9.0 -> 1.9.1
Date: Thu, 15 Oct 2026 06:21:26 +0000
Message-ID: <574275.patch.a9a58bfde78f@nixpkgs.nixlore.dev>
In-Reply-To: <574275@nixpkgs.nixlore.dev>
References: <574275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574275/commits/a9a58bfde78fc4312320029779ccaff08b77aa80
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://scikit-learn.org/stable/whats_new/v1.9.html#version-1-9-1
---
 .../python-modules/scikit-learn/default.nix   | 32 ++++---------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 24f6debf7c26..e7cb14b894f5 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -3,7 +3,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
 
   # build-system
   cython,
@@ -25,25 +24,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scikit-learn";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "scikit_learn";
     inherit (finalAttrs) version;
-    hash = "sha256-iDMmaYnTpREBeKn64weDZ1Rgck0OHvsTsUkB0sZgxVc=";
+    hash = "sha256-Ypyto+M+K5vzds3HYUpHpBQLiu3B2DZXnjWXNvvYKXc=";
   };
 
-  patches = [
-    # Fix HTML display performance when user has many features
-    # https://github.com/scikit-learn/scikit-learn/pull/34362
-    # TODO: remove when updating to the next release.
-    (fetchpatch {
-      url = "https://github.com/scikit-learn/scikit-learn/commit/aeadb51af96556dd0f884c0037c9dc9993449538.patch";
-      hash = "sha256-J7igLpK8pdcbgMwxFqaAGDEwm87VrLHb+ckg/pEh6IY=";
-    })
-  ];
-
   pythonRelaxDeps = [
     "numpy"
     "scipy"
@@ -54,10 +43,10 @@ buildPythonPackage (finalAttrs: {
       "run_command('sklearn/_build_utils/version.py', check: true).stdout().strip()," \
       "'${finalAttrs.version}',"
     substituteInPlace pyproject.toml \
-      --replace-fail "cython>=3.1.2,<3.3.0" cython \
-      --replace-fail "meson-python>=0.17.1,<0.20.0" meson-python \
-      --replace-fail "numpy>=2,<2.5.0" numpy \
-      --replace-fail "scipy>=1.10.0,<1.18.0" scipy
+      --replace-fail "cython>=3.1.2,<3.2.6" cython \
+      --replace-fail "meson-python>=0.17.1,<0.22.0" meson-python \
+      --replace-fail "numpy>=2,<2.6.0" numpy \
+      --replace-fail "scipy>=1.10.0,<1.19.0" scipy
   '';
 
   buildInputs = [
@@ -98,15 +87,6 @@ buildPythonPackage (finalAttrs: {
     # Skip test_feature_importance_regression - does web fetch
     "test_feature_importance_regression"
 
-    # Fail due to new deprecation warnings in scipy
-    # FIXME: reenable when fixed upstream
-    "test_logistic_regression_path_convergence_fail"
-    "test_linalg_warning_with_newton_solver"
-    "test_newton_cholesky_fallback_to_lbfgs"
-
-    #  _pickle.PicklingError: Could not pickle the task to send it to the workers.
-    "test_function_no_callback_support"
-
     # NuSVC memmap tests causes segmentation faults in certain environments
     # (e.g. Hydra Darwin machines) related to a long-standing joblib issue
     # (https://github.com/joblib/joblib/issues/563). See also:
