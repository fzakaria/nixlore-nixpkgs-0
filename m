From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.earth2studio: init at 0.18.0
Date: Mon, 04 May 2026 23:21:57 +0000
Message-ID: <516677.patch.5bc307f98b19@nixpkgs.nixlore.dev>
In-Reply-To: <516677@nixpkgs.nixlore.dev>
References: <516677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516677/commits/5bc307f98b196f5e37bf02d5c3bab8b219c51b75
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/earth2studio/default.nix   | 162 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/development/python-modules/earth2studio/default.nix

diff --git a/pkgs/development/python-modules/earth2studio/default.nix b/pkgs/development/python-modules/earth2studio/default.nix
new file mode 100644
index 000000000000..c60187f9f119
--- /dev/null
+++ b/pkgs/development/python-modules/earth2studio/default.nix
@@ -0,0 +1,162 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  cftime,
+  fsspec,
+  gcsfs,
+  h5netcdf,
+  h5py,
+  huggingface-hub,
+  loguru,
+  netcdf4,
+  obspec,
+  obstore,
+  pandas,
+  pyarrow,
+  pygrib,
+  python-dotenv,
+  rich,
+  s3fs,
+  torch,
+  tqdm,
+  xarray,
+  zarr,
+
+  # tests
+  aiofiles,
+  eccodes,
+  fastapi,
+  hydra-core,
+  pydantic,
+  pytest-asyncio,
+  pytest-xdist,
+  pytestCheckHook,
+  redis,
+  rq,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "earth2studio";
+  version = "0.18.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "earth2studio";
+    tag = finalAttrs.version;
+    hash = "sha256-7YXuqlfKB91uwPP/1GOThpnHS/VjPYYb/kCuFqebOVk=";
+  };
+
+  postPatch =
+    # Upstream tags the release without dropping the rc suffix from the version source
+    ''
+      substituteInPlace earth2studio/__init__.py \
+        --replace-fail \
+          '__version__ = "${finalAttrs.version}rc0"' \
+          '__version__ = "${finalAttrs.version}"'
+    '';
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonRelaxDeps = [
+    "netcdf4"
+  ];
+  dependencies = [
+    cftime
+    fsspec
+    gcsfs
+    h5netcdf
+    h5py
+    huggingface-hub
+    loguru
+    netcdf4
+    obspec
+    obstore
+    pandas
+    pyarrow
+    pygrib
+    python-dotenv
+    rich
+    s3fs
+    torch
+    tqdm
+    xarray
+    zarr
+  ];
+
+  pythonImportsCheck = [ "earth2studio" ];
+
+  nativeCheckInputs = [
+    aiofiles
+    eccodes
+    fastapi
+    hydra-core
+    pydantic
+    pytest-asyncio
+    pytest-xdist
+    pytestCheckHook
+    redis
+    rq
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTestMarks = [
+    # Disable all tests that require GPU access
+    "cuda"
+  ];
+
+  disabledTests = [
+    # Flaky: races two timings against each other
+    "test_async_zarr_non_blocking"
+
+    # netCDF4 compares library versions as strings, so `diskless` support is wrongly rejected with
+    # netcdf-c 4.10:
+    # https://github.com/Unidata/netcdf4-python/issues/1475
+    "test_netcdf4_exceptions"
+    "test_netcdf4_fields"
+    "test_netcdf4_fields_multidim"
+    "test_netcdf4_variable"
+
+    # The `cuda:0` device parametrization is not covered by the `cuda` mark
+    "cuda"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # oneDNN's aarch64 JIT fails to assemble the convolution kernel:
+    # https://github.com/pytorch/pytorch/issues/179710
+    "test_fss"
+  ];
+
+  disabledTestPaths = [
+    # Require network access
+    "test/data"
+    "test/models/test_auto_models.py"
+
+    # Requires `dask`
+    "test/utils/test_cupy.py"
+  ];
+
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs (prev: {
+    requiredSystemFeatures = [ "cuda" ];
+    disabledTestMarks = [ ];
+    disabledTests = lib.remove "cuda" prev.disabledTests;
+  });
+
+  meta = {
+    description = "Open-source deep-learning framework for exploring, building and deploying AI weather/climate workflows";
+    homepage = "https://github.com/NVIDIA/earth2studio";
+    changelog = "https://github.com/NVIDIA/earth2studio/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6622e0c36f7..b518d3c17f86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5340,6 +5340,8 @@ self: super: with self; {
 
   earn-e-p1 = callPackage ../development/python-modules/earn-e-p1 { };
 
+  earth2studio = callPackage ../development/python-modules/earth2studio { };
+
   easy-thumbnails = callPackage ../development/python-modules/easy-thumbnails { };
 
   easydict = callPackage ../development/python-modules/easydict { };
