From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.arviz: 0.23.4 -> 1.1.0
Date: Mon, 02 Mar 2026 23:47:59 +0000
Message-ID: <496016.patch.b39810cd2650@nixpkgs.nixlore.dev>
In-Reply-To: <496016@nixpkgs.nixlore.dev>
References: <496016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496016/commits/b39810cd26500e0af5c3bd3401111b0a76787fab
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/v0.23.4...v1.1.0

Changelog: https://github.com/arviz-devs/arviz/blob/v1.1.0/CHANGELOG.md
---
 .../python-modules/arviz-plots/default.nix    |   1 +
 .../python-modules/arviz/default.nix          | 113 ++----------------
 2 files changed, 14 insertions(+), 100 deletions(-)

diff --git a/pkgs/development/python-modules/arviz-plots/default.nix b/pkgs/development/python-modules/arviz-plots/default.nix
index 77c0eaf4a6a8..5e7a4a87e052 100644
--- a/pkgs/development/python-modules/arviz-plots/default.nix
+++ b/pkgs/development/python-modules/arviz-plots/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage (finalAttrs: {
   pname = "arviz-plots";
   version = "1.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 098d412a1908..abfabf9053ae 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -1,135 +1,48 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
-  # nativeBuildInputs
-  writableTmpDirAsHomeHook,
-
   # build-system
-  packaging,
-  setuptools,
+  flit-core,
 
   # dependencies
-  h5netcdf,
-  matplotlib,
-  numpy,
-  pandas,
-  platformdirs,
-  scipy,
-  typing-extensions,
-  xarray,
-  xarray-einstats,
+  arviz-base,
+  arviz-plots,
+  arviz-stats,
 
   # tests
-  bokeh,
-  cloudpickle,
-  emcee,
-  ffmpeg,
-  h5py,
-  jax,
-  jaxlib,
-  numba,
-  numpyro,
-  #, pymc3 (circular dependency)
-  pyro-ppl,
-  #, pystan (not packaged)
   pytestCheckHook,
-  torchvision,
-  zarr,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz";
-  version = "0.23.4";
+  version = "1.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YQ5i+CSuznbWAQ29jgqrOs+zgOAS5U4wSNEIquJQkvY=";
+    hash = "sha256-M9tj1X65hiLpI32X+t/gPYZHGwmAQ+9n52e8lVptg7k=";
   };
 
-  nativeBuildInputs = [
-    # Arviz wants to write a stamp file to the homedir at import time.
-    # Without $HOME being writable, `pythonImportsCheck` fails.
-    # https://github.com/arviz-devs/arviz/commit/4db612908f588d89bb5bfb6b83a08ada3d54fd02
-    writableTmpDirAsHomeHook
-  ];
-
   build-system = [
-    packaging
-    setuptools
+    flit-core
   ];
 
   dependencies = [
-    h5netcdf
-    h5py
-    matplotlib
-    numpy
-    pandas
-    platformdirs
-    scipy
-    typing-extensions
-    xarray
-    xarray-einstats
-  ];
+    arviz-base
+    arviz-plots
+    arviz-stats
+  ]
+  ++ arviz-stats.optional-dependencies.xarray;
 
   nativeCheckInputs = [
-    bokeh
-    cloudpickle
-    emcee
-    ffmpeg
-    jax
-    jaxlib
-    numba
-    numpyro
-    # pymc3 (circular dependency)
-    pyro-ppl
-    # pystan (not packaged)
     pytestCheckHook
-    torchvision
-    zarr
   ];
 
-  enabledTestPaths = [
-    "arviz/tests/base_tests/"
-  ];
-
-  disabledTestPaths = [
-    # AttributeError: module 'zarr.storage' has no attribute 'DirectoryStore'
-    # https://github.com/arviz-devs/arviz/issues/2357
-    "arviz/tests/base_tests/test_data_zarr.py::TestDataZarr::test_io_function"
-    "arviz/tests/base_tests/test_data_zarr.py::TestDataZarr::test_io_method"
-  ];
-
-  disabledTests = [
-    # TypeError: only 0-dimensional arrays can be converted to Python scalars
-    "test_deterministic"
-    "test_mcse_array"
-    "test_mcse_dataset"
-    "test_mcse_nan"
-    "test_multichain_summary_array"
-    "test_numba_mcse"
-    "test_plot_mcse"
-
-    # Tests require network access
-    "test_plot_ppc_transposed"
-    "test_plot_separation"
-    "test_plot_trace_legend"
-    "test_cov"
-
-    # countourpy is not available at the moment
-    "test_plot_kde"
-    "test_plot_kde_2d"
-    "test_plot_pair"
-  ];
-
-  # Tests segfault on darwin
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   pythonImportsCheck = [ "arviz" ];
 
   meta = {
