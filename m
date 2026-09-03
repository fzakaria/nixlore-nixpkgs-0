From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.shap: 0.50.0 -> 0.52.0
Date: Thu, 03 Sep 2026 11:24:10 +0000
Message-ID: <559496.patch.eb04e719954e@nixpkgs.nixlore.dev>
In-Reply-To: <559496@nixpkgs.nixlore.dev>
References: <559496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559496/commits/eb04e719954e009895a17365f67b13f145833d26
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/slundberg/shap/compare/v0.50.0...v0.52.0

Changelog: https://github.com/slundberg/shap/releases/tag/v0.52.0
---
 .../python-modules/shap/default.nix           | 68 +++++++++++--------
 1 file changed, 38 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index c8ae99419eef..8e010ce39a0b 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -2,61 +2,74 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  python,
+
+  # build-system
+  cmake,
+  nanobind,
+  ninja,
+  numpy,
+  packaging,
+  scikit-build-core,
+  setuptools-scm,
+
+  # dependencies
+  cloudpickle,
+  llvmlite,
+  numba,
+  pandas,
+  scikit-learn,
+  scipy,
+  slicer,
+  tqdm,
+
   pytestCheckHook,
   writeText,
   catboost,
-  cloudpickle,
-  cython,
   ipython,
   lightgbm,
   lime,
   matplotlib,
-  numba,
-  numpy,
   opencv4,
-  pandas,
   pyspark,
   pytest-mpl,
-  scikit-learn,
-  scipy,
   sentencepiece,
-  setuptools,
-  setuptools-scm,
-  slicer,
-  tqdm,
   transformers,
   xgboost,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "shap";
-  version = "0.50.0";
+  version = "0.52.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "slundberg";
     repo = "shap";
-    tag = "v${version}";
-    hash = "sha256-sf9EYa15/5xEOtHSesuq97dFP4frtteoGSpHE8kGP9Q=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/U/FdJlsLcu4m1X4R5rr4S7Q79L57Q6MKIVQppW/LR0=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "cython>=3.0.11" cython \
-      --replace-fail "numpy>=2.0" "numpy"
-  '';
-
   build-system = [
-    cython
+    cmake
+    nanobind
+    ninja
     numpy
-    setuptools
+    packaging
+    scikit-build-core
     setuptools-scm
   ];
+  dontUseCmakeConfigure = true;
+
+  env.CMAKE_PREFIX_PATH = "${nanobind}/${python.sitePackages}/nanobind";
 
   dependencies = [
     cloudpickle
+    llvmlite
     numba
     numpy
+    packaging
     pandas
     scikit-learn
     scipy
@@ -64,11 +77,6 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  pythonRelaxDeps = [
-    "numba"
-    "llvmlite"
-  ];
-
   optional-dependencies = {
     plots = [
       matplotlib
@@ -152,11 +160,11 @@ buildPythonPackage rec {
   meta = {
     description = "Unified approach to explain the output of any machine learning model";
     homepage = "https://github.com/slundberg/shap";
-    changelog = "https://github.com/slundberg/shap/releases/tag/${src.tag}";
+    changelog = "https://github.com/slundberg/shap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       evax
       natsukium
     ];
   };
-}
+})
