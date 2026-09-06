From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numba-cuda: init at 0.30.4
Date: Sun, 06 Sep 2026 14:33:25 +0000
Message-ID: <560567.patch.6fe9a6eefb4e@nixpkgs.nixlore.dev>
In-Reply-To: <560567@nixpkgs.nixlore.dev>
References: <560567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560567/commits/6fe9a6eefb4e908c402b3a2bd27d01e99e7234b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba-cuda/default.nix     | 204 ++++++++++++++++++
 .../numba-cuda/nvidia-libs-paths.patch        |  94 ++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 300 insertions(+)
 create mode 100644 pkgs/development/python-modules/numba-cuda/default.nix
 create mode 100644 pkgs/development/python-modules/numba-cuda/nvidia-libs-paths.patch

diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
new file mode 100644
index 000000000000..b1d67a4e0a84
--- /dev/null
+++ b/pkgs/development/python-modules/numba-cuda/default.nix
@@ -0,0 +1,204 @@
+{
+  lib,
+  config,
+  addDriverRunpath,
+  buildPythonPackage,
+  cudaPackages,
+  fetchFromGitHub,
+  python,
+  replaceVars,
+
+  # build-system
+  numpy,
+  setuptools,
+
+  # dependencies
+  cuda-bindings,
+  cuda-core,
+  cuda-pathfinder,
+  numba,
+  packaging,
+
+  # tests
+  cffi,
+  filecheck,
+  ml-dtypes,
+  pytest-benchmark,
+  pytest-subtests,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  # `libnvvm` is bundled in `cuda_nvcc` up to CUDA 12.x, and standalone from 13.0 onwards
+  nvvmRoot =
+    if cudaPackages.cudaOlder "13.0" then
+      "${lib.getLib cudaPackages.cuda_nvcc}/nvvm"
+    else
+      lib.getLib cudaPackages.libnvvm;
+
+  libCudaPath =
+    # `cuda_compat` provides `libcuda.so` on pre-Thor Jetsons
+    if (cudaPackages.cuda_compat.meta.available or false) then
+      cudaPackages.cuda_compat
+    # Else: the host driver library
+    else
+      addDriverRunpath.driverLink;
+
+  cudartInclude = "${lib.getInclude cudaPackages.cuda_cudart}/include";
+  # `cuda/atomic` & al., to compile the NRT headers with NVRTC
+  ccclInclude = "${lib.getInclude cudaPackages.cccl}/include";
+in
+
+buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
+  pname = "numba-cuda";
+  version = "0.30.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "numba-cuda";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wk5pf5gh7lUgai50KEazpfdyYu0k7dcDN7lhCJfjWEM=";
+  };
+
+  patches = [
+    # Resolve the CUDA components from the store instead of walking a toolkit root, which nixpkgs
+    # does not have. Mirrors `cuda-bindings`' `patch-nvidia-libs-paths_*.patch`.
+    (replaceVars ./nvidia-libs-paths.patch {
+      inherit cudartInclude;
+      cccl = ccclInclude;
+      libcudart = lib.getLib cudaPackages.cuda_cudart;
+      libcudartStatic = lib.getOutput "static" cudaPackages.cuda_cudart;
+      libnvrtc = lib.getLib cudaPackages.cuda_nvrtc;
+      libnvvm = nvvmRoot;
+    })
+  ];
+
+  postPatch =
+    # numpy 2.5 removed `np.row_stack`; numba guards its own copy the same way
+    ''
+      substituteInPlace numba_cuda/numba/cuda/np/arrayobj.py \
+        --replace-fail \
+          "if numpy_version >= (2, 0):" \
+          "if (2, 0) <= numpy_version < (2, 5):"
+    ''
+    # `libcuda.so` is looked up in hardcoded FHS dirs, and the `NUMBA_CUDA_DRIVER` override is gone
+    + ''
+      substituteInPlace numba_cuda/numba/cuda/cudadrv/driver.py \
+        --replace-fail \
+          'dldir = ["/usr/lib", "/usr/lib64"]' \
+          'dldir = ["${libCudaPath}/lib"]'
+    ''
+    # Expanded at parse time even when overridden, making the build log look like `make` failed
+    + ''
+      substituteInPlace testing/Makefile \
+        --replace-fail "GPU_CC := " "GPU_CC ?= "
+    ''
+    # `determine_include_flags()` wants a single `INCLUDES=` line from `nvcc -v`; nixpkgs' prints
+    # two, neither carrying the runtime headers
+    + ''
+      substituteInPlace testing/generate_raw_ltoir.py \
+        --replace-fail \
+          "cuda_include_flags = determine_include_flags() + (" \
+          "cuda_include_flags = [\"-I${cudartInclude}\", \"-I${ccclInclude}\"] + ("
+    '';
+
+  build-system = [
+    numpy
+    setuptools
+  ];
+
+  dependencies = [
+    cuda-bindings
+    cuda-core
+    cuda-pathfinder
+    numba
+    packaging
+  ];
+
+  env = {
+    # No GPU in the sandbox, so only the simulator runs here; devices: `passthru.gpuCheck`
+    NUMBA_ENABLE_CUDASIM = "1";
+  };
+
+  pythonImportsCheck = [ "numba_cuda" ];
+
+  nativeCheckInputs = [
+    cffi
+    filecheck
+    ml-dtypes
+    pytest-benchmark
+    pytest-subtests
+    pytestCheckHook
+    # `test_non_*_pycache` fall back to the user-wide numba cache
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck =
+    # `numba_cuda/numba/` in the source root shadows the installed package, which `testing/`
+    # collects instead through `--pyargs`
+    ''
+      cd testing
+      export NUMBA_CUDA_TEST_BIN_DIR="$PWD"
+    ''
+    # The `.pth` redirecting `numba.cuda` is only honoured for `NIX_PYTHONPATH`, not `PYTHONPATH`
+    + ''
+      export NIX_PYTHONPATH="$out/${python.sitePackages}''${NIX_PYTHONPATH:+:$NIX_PYTHONPATH}"
+    ''
+    # pytest 9 hides rootdir `conftest.py` fixtures from tests collected elsewhere: load it as a
+    # plugin instead
+    + ''
+      mv conftest.py numba_cuda_pytest_plugin.py
+    ''
+    # `sitecustomize.py` pops `NIX_PYTHONPATH`, so interpreters spawned by tests skip the `.pth`
+    # above and import numba's own `numba.cuda`. Put it back.
+    + ''
+      echo "import os; os.environ['NIX_PYTHONPATH'] = '$NIX_PYTHONPATH'" \
+        > nix_pythonpath_plugin.py
+    '';
+
+  pytestFlags = [
+    "-pnix_pythonpath_plugin"
+    "-pnumba_cuda_pytest_plugin"
+    # Upstream turns warnings into errors, tripping over numba's own import-time deprecations
+    "-ofilterwarnings="
+  ];
+
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs (old: {
+    requiredSystemFeatures = [ "cuda" ];
+
+    nativeBuildInputs = old.nativeBuildInputs ++ [
+      # `inspect_obj_content` shells out to `cuobjdump` on `PATH`
+      cudaPackages.cuda_cuobjdump
+      cudaPackages.cuda_nvcc
+    ];
+
+    # cuda_runtime.h, cuda_fp16.h
+    buildInputs = old.buildInputs ++ [ cudaPackages.cuda_cudart ];
+
+    env = old.env // {
+      NUMBA_ENABLE_CUDASIM = "0";
+    };
+
+    preCheck =
+      old.preCheck
+      # Build the fixtures the `cudadrv` and `nrt` tests link against. They hold SASS for a single
+      # capability, so it must be the test GPU's, and `nvidia-smi` is not in the sandbox.
+      + ''
+        make GPU_CC=$(python -c \
+          'from numba import cuda; print("%d%d" % cuda.get_current_device().compute_capability)')
+      '';
+  });
+
+  meta = {
+    description = "The CUDA target for Numba";
+    homepage = "https://github.com/NVIDIA/numba-cuda";
+    changelog = "https://github.com/NVIDIA/numba-cuda/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    teams = [ lib.teams.cuda ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    broken = !config.cudaSupport;
+  };
+})
diff --git a/pkgs/development/python-modules/numba-cuda/nvidia-libs-paths.patch b/pkgs/development/python-modules/numba-cuda/nvidia-libs-paths.patch
new file mode 100644
index 000000000000..813c64f0a40f
--- /dev/null
+++ b/pkgs/development/python-modules/numba-cuda/nvidia-libs-paths.patch
@@ -0,0 +1,94 @@
+diff --git a/numba_cuda/numba/cuda/cuda_paths.py b/numba_cuda/numba/cuda/cuda_paths.py
+index 1c7f8e8..4880614 100644
+--- a/numba_cuda/numba/cuda/cuda_paths.py
++++ b/numba_cuda/numba/cuda/cuda_paths.py
+@@ -101,10 +101,7 @@ def _get_libdevice_path_decision():
+ 
+ 
+ def _get_libdevice_path():
+-    by, out = _get_libdevice_path_decision()
+-    if not out:
+-        return _env_path_tuple(by, None)
+-    return _env_path_tuple(by, out)
++    return _env_path_tuple("Nixpkgs", "@libnvvm@/libdevice/libdevice.10.bc")
+ 
+ 
+ def _cuda_static_libdir():
+@@ -177,13 +174,11 @@ def _get_static_cudalib_dir_path_decision():
+ 
+ 
+ def _get_cudalib_dir():
+-    by, libdir = _get_cudalib_dir_path_decision()
+-    return _env_path_tuple(by, libdir)
++    return _env_path_tuple("Nixpkgs", "@libcudart@/lib")
+ 
+ 
+ def _get_static_cudalib_dir():
+-    by, libdir = _get_static_cudalib_dir_path_decision()
+-    return _env_path_tuple(by, libdir)
++    return _env_path_tuple("Nixpkgs", "@libcudartStatic@/lib")
+ 
+ 
+ def get_system_ctk(*subdirs):
+@@ -425,23 +420,7 @@ def get_current_cuda_target_name():
+ 
+ def _get_include_dir():
+     """Find the root include directory."""
+-    located_header_dir = pathfinder.locate_nvidia_header_directory("cudart")
+-    if located_header_dir is not None:
+-        if not os.path.exists(
+-            os.path.join(
+-                located_header_dir.abs_path, "cuda_device_runtime_api.h"
+-            )
+-        ):
+-            return _env_path_tuple("Unknown", None)
+-        return _env_path_tuple(
+-            located_header_dir.found_via, located_header_dir.abs_path
+-        )
+-    else:
+-        if config.CUDA_INCLUDE_PATH:
+-            return _env_path_tuple(
+-                "CUDA_INCLUDE_PATH Config entry", config.CUDA_INCLUDE_PATH
+-            )
+-    return _env_path_tuple("Unknown", None)
++    return _env_path_tuple("Nixpkgs", "@cudartInclude@")
+ 
+ 
+ def _find_cuda_home_from_lib_path(lib_path):
+@@ -522,12 +501,8 @@ def _get_nvrtc():
+ 
+ 
+ def _get_nvrtc_path():
+-    # the pathfinder API will either find the library or raise
+-    nvrtc = _get_nvrtc()
+-    return _env_path_tuple(nvrtc.found_via, nvrtc.abs_path)
++    return _env_path_tuple("Nixpkgs", "@libnvrtc@/lib/libnvrtc.so")
+ 
+ 
+ def _get_nvvm_path():
+-    # the pathfinder API will either find the library or raise
+-    nvvm = _get_nvvm()
+-    return _env_path_tuple(nvvm.found_via, nvvm.abs_path)
++    return _env_path_tuple("Nixpkgs", "@libnvvm@/lib/libnvvm.so")
+diff --git a/numba_cuda/numba/cuda/cudadrv/nvrtc.py b/numba_cuda/numba/cuda/cudadrv/nvrtc.py
+index 8eb881b..73e05ae 100644
+--- a/numba_cuda/numba/cuda/cudadrv/nvrtc.py
++++ b/numba_cuda/numba/cuda/cudadrv/nvrtc.py
+@@ -115,13 +115,10 @@ def compile(src, name, cc, ltoir=False, lineinfo=False, debug=False):
+     elif nvrtc_ver_major == 13:
+         numba_include = f"{os.path.join(numba_cuda_path, 'include', '13')}"
+ 
+-    cccl_found_header_dir = pathfinder.locate_nvidia_header_directory("cccl")
+-    if cccl_found_header_dir is not None:
+-        # TODO: Not every kernel needs cccl, so it shouldn't
+-        # be added to the include path for every kernel.
+-        # Needs to be flagged during compilation if NRT is included.
+-        cccl_include_dir = cccl_found_header_dir.abs_path
+-        cuda_includes.append(cccl_include_dir)
++    # TODO: Not every kernel needs cccl, so it shouldn't
++    # be added to the include path for every kernel.
++    # Needs to be flagged during compilation if NRT is included.
++    cuda_includes.append("@cccl@")
+ 
+     if config.CUDA_NVRTC_EXTRA_SEARCH_PATHS:
+         extra_includes = config.CUDA_NVRTC_EXTRA_SEARCH_PATHS.split(":")
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38c9e74c71e9..25fb064eaa41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12248,6 +12248,8 @@ self: super: with self; {
 
   numba = callPackage ../development/python-modules/numba { inherit (pkgs.config) cudaSupport; };
 
+  numba-cuda = callPackage ../development/python-modules/numba-cuda { };
+
   numba-scipy = callPackage ../development/python-modules/numba-scipy { };
 
   numbaWithCuda = self.numba.override { cudaSupport = true; };
