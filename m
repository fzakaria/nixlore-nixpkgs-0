From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-cccl: init at 1.2.0
Date: Sun, 09 Aug 2026 23:12:36 +0000
Message-ID: <550937.patch.5088bc9cc3fc@nixpkgs.nixlore.dev>
In-Reply-To: <550937@nixpkgs.nixlore.dev>
References: <550937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550937/commits/5088bc9cc3fc824cb96087bd54ae9f68ab1fb982
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cuda-cccl/default.nix      | 146 ++++++++++++++++++
 .../cuda-cccl/patch-nvidia-libs-paths.patch   |  27 ++++
 .../cuda-cccl/skip-missing-jit-backend.patch  |  18 +++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 193 insertions(+)
 create mode 100644 pkgs/development/python-modules/cuda-cccl/default.nix
 create mode 100644 pkgs/development/python-modules/cuda-cccl/patch-nvidia-libs-paths.patch
 create mode 100644 pkgs/development/python-modules/cuda-cccl/skip-missing-jit-backend.patch

diff --git a/pkgs/development/python-modules/cuda-cccl/default.nix b/pkgs/development/python-modules/cuda-cccl/default.nix
new file mode 100644
index 000000000000..92785a0ea478
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-cccl/default.nix
@@ -0,0 +1,146 @@
+{
+  lib,
+  config,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cudaPackages,
+  replaceVars,
+
+  # build-system
+  cmake,
+  cython,
+  ninja,
+  scikit-build-core,
+  setuptools-scm,
+
+  # dependencies
+  cuda-bindings,
+  cuda-core,
+  cuda-pathfinder,
+  numpy,
+  typing-extensions,
+
+  # tests
+  cupy,
+  pytestCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+
+buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
+  pname = "cuda-cccl";
+  version = "1.2.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "cccl";
+    tag = "python-${finalAttrs.version}";
+    hash = "sha256-0Qsf3l9VvSxYVVWQG0ST7S33s7LdsNyWoV6Q2f0Ru6o=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python/cuda_cccl";
+
+  patches = [
+    (replaceVars ./patch-nvidia-libs-paths.patch {
+      libcudart = lib.getLib cudaPackages.cuda_cudart;
+      libnvjitlink = lib.getLib cudaPackages.libnvjitlink;
+      libnvrtc = lib.getLib cudaPackages.cuda_nvrtc;
+    })
+
+    # Disable all tests requiring unpackaged `numba-cuda-mlir` through `cuda.compute`
+    ./skip-missing-jit-backend.patch
+  ];
+  # Apply patch relative to python/cuda_cccl
+  patchFlags = [ "-p3" ];
+
+  postPatch = ''
+    substituteInPlace cuda/cccl/headers/include_paths.py \
+      --replace-fail \
+        'find_nvidia_header_directory("cudart")' \
+        '"${lib.getInclude cudaPackages.cuda_cudart}/include"'
+  '';
+
+  build-system = [
+    cmake
+    cython
+    ninja
+    scikit-build-core
+    setuptools-scm
+  ];
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = with cudaPackages; [
+    cuda_cudart # cuda_runtime.h
+    cuda_nvrtc # nvrtc.h
+    libnvjitlink
+  ];
+
+  dependencies = [
+    cuda-bindings
+    cuda-core
+    cuda-pathfinder
+    numpy
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "cuda.cccl"
+    "cuda.compute"
+  ];
+
+  nativeCheckInputs = [
+    cupy
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    rm -rf cuda
+  ''
+  # Otherwise, cupy will try to write in $HOME (/homeless-shelter)
+  + ''
+    export CUPY_CACHE_DIR=$(mktemp -d)
+  '';
+
+  disabledTests = [
+    # Sorts 2**28 elements, which does not fit in the test runner's memory pool
+    #   RuntimeError: Failed to allocate memory from pool
+    "test_radix_sort_large_num_items"
+  ];
+
+  disabledTestPaths = [
+    # Require the unpackaged `numba-cuda-mlir` JIT backend
+    #   ModuleNotFoundError: No module named 'numba_cuda_mlir'
+    "tests/compute/test_jit_backend.py"
+    "tests/compute/test_void_ptr_wrapper_validation.py"
+  ];
+
+  # Tests require access to a GPU
+  doCheck = false;
+  passthru = {
+    gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+      requiredSystemFeatures = [ "cuda" ];
+      doInstallCheck = true;
+    };
+
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=python-(.*)" ];
+    };
+  };
+
+  meta = {
+    description = "CUDA Core Compute Libraries for Python";
+    homepage = "https://github.com/NVIDIA/cccl/tree/main/python/cuda_cccl";
+    changelog = "https://github.com/NVIDIA/cccl/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.cuda ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    broken = !config.cudaSupport;
+  };
+})
diff --git a/pkgs/development/python-modules/cuda-cccl/patch-nvidia-libs-paths.patch b/pkgs/development/python-modules/cuda-cccl/patch-nvidia-libs-paths.patch
new file mode 100644
index 000000000000..50b5bfbfbbc1
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-cccl/patch-nvidia-libs-paths.patch
@@ -0,0 +1,27 @@
+diff --git a/python/cuda_cccl/cuda/compute/_bindings.py b/python/cuda_cccl/cuda/compute/_bindings.py
+index 81aacebfbb..3947a4ac81 100644
+--- a/python/cuda_cccl/cuda/compute/_bindings.py
++++ b/python/cuda_cccl/cuda/compute/_bindings.py
+@@ -27,9 +27,7 @@ from __future__ import annotations
+ import importlib
+ import os
+ 
+-from cuda.pathfinder import (  # type: ignore[import-not-found]
+-    load_nvidia_dynamic_lib,
+-)
++from ctypes import CDLL
+ 
+ from cuda.cccl._cuda_version_utils import detect_cuda_version, get_recommended_extra
+ 
+@@ -43,8 +41,9 @@ def _load_cuda_libraries():
+     # nvJitLink. Without this preload the extension imports only where a system
+     # CUDA toolkit happens to be installed; a plain `pip install cuda-cccl[cu13]`
+     # fails to find it even though cuda-toolkit[cudart] is a declared dependency.
+-    for libname in ("nvrtc", "nvJitLink", "cudart"):
+-        load_nvidia_dynamic_lib(libname)
++    CDLL("@libnvrtc@/lib/libnvrtc.so")
++    CDLL("@libnvjitlink@/lib/libnvJitLink.so")
++    CDLL("@libcudart@/lib/libcudart.so")
+ 
+ 
+ _load_cuda_libraries()
diff --git a/pkgs/development/python-modules/cuda-cccl/skip-missing-jit-backend.patch b/pkgs/development/python-modules/cuda-cccl/skip-missing-jit-backend.patch
new file mode 100644
index 000000000000..83bb36fc86f4
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-cccl/skip-missing-jit-backend.patch
@@ -0,0 +1,18 @@
+diff --git a/python/cuda_cccl/tests/conftest.py b/python/cuda_cccl/tests/conftest.py
+new file mode 100644
+index 0000000000..3a7cd12f7b
+--- /dev/null
++++ b/python/cuda_cccl/tests/conftest.py
+@@ -0,0 +1,12 @@
++import pytest
++
++
++@pytest.hookimpl(wrapper=True)
++def pytest_runtest_makereport(item, call):
++    report = yield
++    if report.failed:
++        text = getattr(report, "capstdout", "") + str(report.longrepr)
++        if "numba_cuda_mlir" in text or "numba-cuda-mlir" in text:
++            report.outcome = "skipped"
++            report.longrepr = (str(item.path), 0, "Skipped: numba-cuda-mlir is not packaged")
++    return report
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4c63e32eba85..51f2712c3ab9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3877,6 +3877,8 @@ self: super: with self; {
 
   cuda-bindings = callPackage ../development/python-modules/cuda-bindings { };
 
+  cuda-cccl = callPackage ../development/python-modules/cuda-cccl { };
+
   cuda-core = callPackage ../development/python-modules/cuda-core { };
 
   cuda-pathfinder = callPackage ../development/python-modules/cuda-pathfinder { };
