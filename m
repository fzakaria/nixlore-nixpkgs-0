From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-core: fix gpuCheck
Date: Tue, 13 Oct 2026 03:12:35 +0000
Message-ID: <573466.patch.809eea01c752@nixpkgs.nixlore.dev>
In-Reply-To: <573466@nixpkgs.nixlore.dev>
References: <573466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573466/commits/809eea01c7520ba48dca4268a769afec050383f1
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gpuCheck variant (doCheck = true) never got as far as running the
tests:

- It added CCCL to the CUDA_HOME used for the build, which makes
  <cuda/tma> visible to cuda/core/_cpp/tensor_map.cpp. That compiles in
  a CCCL code path that needs crt/host_defines.h, then fails to import
  with "undefined symbol: cudaGetErrorString". Upstream never compiles
  that path (the CUDA Toolkit keeps CCCL in include/cccl/, which the
  build doesn't add), and has since disabled it explicitly; backport
  that change. The build's CUDA_HOME is now the cuda_cudart headers
  alone, without a symlinkJoin.
- The tests and two examples derive the include paths they pass to
  NVRTC from $CUDA_HOME/include and $CUDA_HOME/include/cccl, assuming a
  single toolkit root. Patch them to use the separate CCCL and cudart
  include directories instead.
- The tests import cuda.bindings._test_helpers, which the packaged
  cuda-bindings release doesn't ship; import the copy in the source tree.
- A trailing comma in a parametrize argument list makes pytest 9 unpack a
  NumPy array sample, failing collection of tests/test_utils.py.
- The checkpoint scenarios run in a child interpreter started with -I,
  which ignores PYTHONPATH and can't import pytest.

Also disable tests that fail because cuda-bindings 13.4 has enum members
this cuda.core release doesn't map yet, and one that assumes green
context SM partitions of at least 8 on GB10.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 .../cuda-core/cuda-include-paths.patch        | 71 +++++++++++++++
 .../python-modules/cuda-core/default.nix      | 89 +++++++++++++++----
 2 files changed, 141 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/development/python-modules/cuda-core/cuda-include-paths.patch

diff --git a/pkgs/development/python-modules/cuda-core/cuda-include-paths.patch b/pkgs/development/python-modules/cuda-core/cuda-include-paths.patch
new file mode 100644
index 000000000000..b00436553e85
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-core/cuda-include-paths.patch
@@ -0,0 +1,71 @@
+--- a/examples/thread_block_cluster.py
++++ b/examples/thread_block_cluster.py
+@@ -70,18 +70,8 @@
+         print("This example requires NumPy 2.2.5 or later", file=sys.stderr)
+         sys.exit(1)
+ 
+-    cuda_path = get_cuda_path_or_home()
+-    if cuda_path is None:
+-        print("This example requires CUDA_PATH or CUDA_HOME to point to a CUDA toolkit.", file=sys.stderr)
+-        sys.exit(1)
+-    cuda_include = os.path.join(cuda_path, "include")
+-    if not os.path.isdir(cuda_include):
+-        print(f"CUDA include directory not found: {cuda_include}", file=sys.stderr)
+-        sys.exit(1)
+-    include_path = [cuda_include]
+-    cccl_include = os.path.join(cuda_include, "cccl")
+-    if os.path.isdir(cccl_include):
+-        include_path.insert(0, cccl_include)
++    # Nixpkgs installs CCCL and the CUDA runtime headers in separate prefixes, not under one toolkit root.
++    include_path = ["@cccl@", "@cudartInclude@"]
+ 
+     dev = Device()
+     arch = dev.compute_capability
+--- a/examples/tma_tensor_map.py
++++ b/examples/tma_tensor_map.py
+@@ -108,21 +108,8 @@
+ 
+ 
+ def _get_cccl_include_paths():
+-    cuda_path = get_cuda_path_or_home()
+-    if cuda_path is None:
+-        print("This example requires CUDA_PATH or CUDA_HOME to point to a CUDA toolkit.", file=sys.stderr)
+-        sys.exit(1)
+-
+-    cuda_include = os.path.join(cuda_path, "include")
+-    if not os.path.isdir(cuda_include):
+-        print(f"CUDA include directory not found: {cuda_include}", file=sys.stderr)
+-        sys.exit(1)
+-
+-    include_path = [cuda_include]
+-    cccl_include = os.path.join(cuda_include, "cccl")
+-    if os.path.isdir(cccl_include):
+-        include_path.insert(0, cccl_include)
+-    return include_path
++    # Nixpkgs installs CCCL and the CUDA runtime headers in separate prefixes, not under one toolkit root.
++    return ["@cccl@", "@cudartInclude@"]
+ 
+ 
+ def main():
+--- a/tests/helpers/__init__.py
++++ b/tests/helpers/__init__.py
+@@ -10,16 +10,9 @@
+ from cuda_python_test_helpers import *
+ 
+ CUDA_PATH = get_cuda_path_or_home()
+-CUDA_INCLUDE_PATH = None
+-CCCL_INCLUDE_PATHS = None
+-if CUDA_PATH is not None:
+-    path = os.path.join(CUDA_PATH, "include")
+-    if os.path.isdir(path):
+-        CUDA_INCLUDE_PATH = path
+-        CCCL_INCLUDE_PATHS = (path,)
+-        path = os.path.join(path, "cccl")
+-        if os.path.isdir(path):
+-            CCCL_INCLUDE_PATHS = (path,) + CCCL_INCLUDE_PATHS
++# Nixpkgs installs CCCL and the CUDA runtime headers in separate prefixes, not under one toolkit root.
++CUDA_INCLUDE_PATH = "@cudartInclude@"
++CCCL_INCLUDE_PATHS = ("@cccl@", "@cudartInclude@")
+ 
+ 
+ @functools.cache
diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index 6eb6f075e1fa..eb6e1e74423e 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -4,7 +4,8 @@
   buildPythonPackage,
   cudaPackages,
   fetchFromGitHub,
-  symlinkJoin,
+  fetchpatch,
+  replaceVars,
 
   # build-system
   cuda-bindings,
@@ -44,21 +45,31 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
 
   sourceRoot = "${finalAttrs.src.name}/cuda_core";
 
-  env = {
-    CUDA_HOME = symlinkJoin {
-      name = "cuda-redist";
-      paths =
-        with cudaPackages;
-        [
-          # Used to detect CUDA MAJOR VERSION
-          (lib.getInclude cuda_cudart)
-        ]
-        ++ lib.optionals finalAttrs.doInstallCheck [
-          # Compilation tests include <cuda/atomic> etc. (found via $CUDA_HOME/include)
-          (lib.getInclude cccl)
-        ];
-    };
-  };
+  # The build reads the CUDA major version from $CUDA_HOME/include/cuda.h and adds $CUDA_HOME/include to the include
+  # path; every other header comes from buildInputs.
+  env.CUDA_HOME = lib.getInclude cudaPackages.cuda_cudart;
+
+  patches = [
+    # Compile out the CCCL-based TMA descriptor path. It's used whenever <cuda/tma> is found at build time, which upstream's
+    # own builds never do, and doesn't work: it references cudart symbols the extension doesn't link, so with CCCL on the
+    # include path importing cuda.core fails with "undefined symbol: cudaGetErrorString".
+    # https://github.com/NVIDIA/cuda-python/pull/2777
+    (fetchpatch {
+      name = "cuda-core-disable-cccl-tma.patch";
+      url = "https://github.com/NVIDIA/cuda-python/commit/c2fc72bf083564511f33ae94448665693d189b14.patch";
+      relative = "cuda_core";
+      hash = "sha256-bfy+CFp8PCu383qobuEb9undcMFmnW+WlkYHhloip3k=";
+    })
+  ]
+  # Tests and examples compile code with NVRTC against $CUDA_HOME/include and its cccl/ subdirectory, which assumes one
+  # CUDA Toolkit root. Point them at the separate CCCL and runtime header prefixes instead. Only when testing, so that
+  # the package itself doesn't depend on CCCL.
+  ++ lib.optionals finalAttrs.doInstallCheck [
+    (replaceVars ./cuda-include-paths.patch {
+      cccl = "${lib.getInclude cudaPackages.cccl}/include";
+      cudartInclude = "${lib.getInclude cudaPackages.cuda_cudart}/include";
+    })
+  ];
 
   build-system = [
     cuda-bindings
@@ -89,9 +100,40 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
 
   pythonImportsCheck = [ "cuda.core" ];
 
-  preCheck = ''
-    rm -rf cuda/core
-  '';
+  preCheck =
+    # Force tests to import `cuda.core` from `$out` instead of from `$PWD`
+    ''
+      rm -rf cuda/core
+    ''
+    # The tests import cuda.bindings._test_helpers, which cuda-bindings releases newer than the one packaged here ship.
+    # Import the copy in this source tree instead.
+    + ''
+      mkdir -p "$TMPDIR/test-helpers"
+      cp -r ../cuda_bindings/cuda/bindings/_test_helpers "$TMPDIR/test-helpers/cuda_bindings_test_helpers"
+      export PYTHONPATH="$TMPDIR/test-helpers''${PYTHONPATH:+:$PYTHONPATH}"
+      substituteInPlace \
+        tests/conftest.py \
+        tests/test_device.py \
+        tests/system/conftest.py \
+        tests/example_tests/test_basic_examples.py \
+        --replace-fail \
+          "cuda.bindings._test_helpers" \
+          "cuda_bindings_test_helpers"
+    ''
+    # A trailing comma in the argument names makes pytest 9 unpack a bare NumPy array sample into several values
+    + ''
+      substituteInPlace tests/test_utils.py \
+        --replace-fail '@pytest.mark.parametrize("in_arr,", _cpu_array_samples())' \
+          '@pytest.mark.parametrize("in_arr", _cpu_array_samples())'
+    ''
+    # The checkpoint scenarios run in a child interpreter started with -I, which ignores PYTHONPATH and so can't import
+    # pytest
+    + ''
+      substituteInPlace tests/test_checkpoint.py \
+        --replace-fail \
+          '[sys.executable, "-I", ' \
+          '[sys.executable, '
+    '';
 
   nativeCheckInputs = [
     cffi
@@ -110,6 +152,15 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     "test_device_pci_info"
     "test_to_cuda_device"
     "test_to_system_device"
+
+    # cuda-bindings 13.4 has enum members this release of cuda.core doesn't map yet (BRAND_NVIDIA_NPU,
+    # NvlinkVersion.VERSION_6_0, EVENT_REASON_BOARD_LIMIT, ...), and recent drivers report them:
+    #   ValueError: Unknown clock event reason bit: 1024
+    "test_wrapper_covers_all_binding_members"
+    "test_clock_event_reasons"
+
+    # Assumes green context SM partitions of at least 8 on compute capability >= 9.0; GB10 (12.1) reports 2
+    "test_arch_constraints_hopper_plus"
   ];
 
   disabledTestPaths = [
