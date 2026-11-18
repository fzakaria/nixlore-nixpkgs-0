From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.earth2studio: 0.20.0 -> 1.0.0
Date: Wed, 18 Nov 2026 22:05:10 +0000
Message-ID: <590101.patch.fb037c4d6e04@nixpkgs.nixlore.dev>
In-Reply-To: <590101@nixpkgs.nixlore.dev>
References: <590101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590101/commits/fb037c4d6e04ebc01177e89ee33cd58ef21b0f12
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/earth2studio/compare/0.20.0...1.0.0

Changelog: https://github.com/NVIDIA/earth2studio/blob/1.0.0/CHANGELOG.md
---
 .../python-modules/earth2studio/default.nix   | 50 ++++++++++++-------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/earth2studio/default.nix b/pkgs/development/python-modules/earth2studio/default.nix
index 5408f6b7c9d1..9788ea7cc88c 100644
--- a/pkgs/development/python-modules/earth2studio/default.nix
+++ b/pkgs/development/python-modules/earth2studio/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  config,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -9,6 +10,7 @@
 
   # dependencies
   cftime,
+  cupy,
   fsspec,
   gcsfs,
   h5netcdf,
@@ -21,6 +23,7 @@
   pandas,
   pyarrow,
   pygrib,
+  pyproj,
   python-dotenv,
   rich,
   s3fs,
@@ -30,29 +33,24 @@
   zarr,
 
   # tests
-  aiofiles,
   eccodes,
-  fastapi,
-  hydra-core,
-  pydantic,
   pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
-  redis,
-  rq,
+  scipy,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "earth2studio";
-  version = "0.20.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "earth2studio";
     tag = finalAttrs.version;
-    hash = "sha256-cNnQgs2DHTAmGBzgcktxRpW2lpe8Xe4A/68tThXHwMw=";
+    hash = "sha256-qN4pzsGBuNkOR+ehswdSoQzdGr53TvF5jx3qorNeisQ=";
   };
 
   postPatch =
@@ -60,7 +58,7 @@ buildPythonPackage (finalAttrs: {
     ''
       substituteInPlace earth2studio/__init__.py \
         --replace-fail \
-          '__version__ = "${finalAttrs.version}rc0"' \
+          '__version__ = "${finalAttrs.version}a0"' \
           '__version__ = "${finalAttrs.version}"'
     '';
 
@@ -71,6 +69,11 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "netcdf4"
   ];
+  pythonRemoveDeps = [
+    # CUDA-specific wheel names; `cupy` is provided under `cudaSupport` and `rmm` is optional
+    "cupy-cuda13x"
+    "rmm-cu13"
+  ];
   dependencies = [
     cftime
     fsspec
@@ -85,6 +88,7 @@ buildPythonPackage (finalAttrs: {
     pandas
     pyarrow
     pygrib
+    pyproj
     python-dotenv
     rich
     s3fs
@@ -92,21 +96,18 @@ buildPythonPackage (finalAttrs: {
     tqdm
     xarray
     zarr
-  ];
+  ]
+  ++ xarray.optional-dependencies.parallel
+  ++ lib.optionals config.cudaSupport [ cupy ];
 
   pythonImportsCheck = [ "earth2studio" ];
 
   nativeCheckInputs = [
-    aiofiles
     eccodes
-    fastapi
-    hydra-core
-    pydantic
     pytest-asyncio
     pytest-xdist
     pytestCheckHook
-    redis
-    rq
+    scipy
     writableTmpDirAsHomeHook
   ];
 
@@ -125,26 +126,37 @@ buildPythonPackage (finalAttrs: {
     "test_netcdf4_exceptions"
     "test_netcdf4_fields"
     "test_netcdf4_fields_multidim"
+    "test_netcdf4_memory_store"
     "test_netcdf4_variable"
 
     # The `cuda:0` device parametrization is not covered by the `cuda` mark
     "cuda"
+    # ImportError: cupy is required for CUDA DataArrays
+    "test_native_mapping_preserves_storage_and_rejects_wrong_geometry"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # oneDNN's aarch64 JIT fails to assemble the convolution kernel:
     # https://github.com/pytorch/pytorch/issues/179710
     "test_fss"
+
+    # RuntimeError: Failed to initialize cpuinfo! (no sysfs in the sandbox)
+    "test_derived_pressure_levels_in_half_precision"
+    "test_derived_rh_float16_pressure_precision"
+    "test_moments_float16_large_reduction"
   ];
 
   disabledTestPaths = [
+    # Tests for upstream's CI data-test runner, which spawns pytest with custom plugins
+    "test/_ci"
+
     # Require network access
     "test/data"
     "test/models/test_auto_models.py"
-
-    # Requires `dask`
-    "test/utils/test_cupy.py"
   ];
 
+  # Distributed pipeline tests bind a local port for `torchrun`
+  __darwinAllowLocalNetworking = true;
+
   passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs (prev: {
     requiredSystemFeatures = [ "cuda" ];
     disabledTestMarks = [ ];
