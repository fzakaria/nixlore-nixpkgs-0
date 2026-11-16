From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cuda-core: 1.2.2 -> 1.3.0
Date: Mon, 16 Nov 2026 12:15:35 +0000
Message-ID: <588984.patch.8da452ee60a9@nixpkgs.nixlore.dev>
In-Reply-To: <588984@nixpkgs.nixlore.dev>
References: <588984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588984/commits/8da452ee60a9c98b70efe9138b042611d84545fb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/cuda-core-v1.2.2...cuda-core-v1.3.0

Changelog: https://nvidia.github.io/cuda-python/cuda-core/latest/release/1.3.0-notes.html
---
 .../cuda-core/cuda-include-paths.patch        | 59 ++---------------
 .../python-modules/cuda-core/default.nix      | 64 +++++++++----------
 2 files changed, 34 insertions(+), 89 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-core/cuda-include-paths.patch b/pkgs/development/python-modules/cuda-core/cuda-include-paths.patch
index b00436553e85..746a677d4508 100644
--- a/pkgs/development/python-modules/cuda-core/cuda-include-paths.patch
+++ b/pkgs/development/python-modules/cuda-core/cuda-include-paths.patch
@@ -1,57 +1,8 @@
---- a/examples/thread_block_cluster.py
-+++ b/examples/thread_block_cluster.py
-@@ -70,18 +70,8 @@
-         print("This example requires NumPy 2.2.5 or later", file=sys.stderr)
-         sys.exit(1)
- 
--    cuda_path = get_cuda_path_or_home()
--    if cuda_path is None:
--        print("This example requires CUDA_PATH or CUDA_HOME to point to a CUDA toolkit.", file=sys.stderr)
--        sys.exit(1)
--    cuda_include = os.path.join(cuda_path, "include")
--    if not os.path.isdir(cuda_include):
--        print(f"CUDA include directory not found: {cuda_include}", file=sys.stderr)
--        sys.exit(1)
--    include_path = [cuda_include]
--    cccl_include = os.path.join(cuda_include, "cccl")
--    if os.path.isdir(cccl_include):
--        include_path.insert(0, cccl_include)
-+    # Nixpkgs installs CCCL and the CUDA runtime headers in separate prefixes, not under one toolkit root.
-+    include_path = ["@cccl@", "@cudartInclude@"]
- 
-     dev = Device()
-     arch = dev.compute_capability
---- a/examples/tma_tensor_map.py
-+++ b/examples/tma_tensor_map.py
-@@ -108,21 +108,8 @@
- 
- 
- def _get_cccl_include_paths():
--    cuda_path = get_cuda_path_or_home()
--    if cuda_path is None:
--        print("This example requires CUDA_PATH or CUDA_HOME to point to a CUDA toolkit.", file=sys.stderr)
--        sys.exit(1)
--
--    cuda_include = os.path.join(cuda_path, "include")
--    if not os.path.isdir(cuda_include):
--        print(f"CUDA include directory not found: {cuda_include}", file=sys.stderr)
--        sys.exit(1)
--
--    include_path = [cuda_include]
--    cccl_include = os.path.join(cuda_include, "cccl")
--    if os.path.isdir(cccl_include):
--        include_path.insert(0, cccl_include)
--    return include_path
-+    # Nixpkgs installs CCCL and the CUDA runtime headers in separate prefixes, not under one toolkit root.
-+    return ["@cccl@", "@cudartInclude@"]
- 
- 
- def main():
 --- a/tests/helpers/__init__.py
 +++ b/tests/helpers/__init__.py
-@@ -10,16 +10,9 @@
- from cuda_python_test_helpers import *
- 
+@@ -9,16 +9,9 @@
+ from cuda_python_test_helpers import IS_LINUX, IS_WINDOWS, IS_WSL, libc, under_compute_sanitizer
+
  CUDA_PATH = get_cuda_path_or_home()
 -CUDA_INCLUDE_PATH = None
 -CCCL_INCLUDE_PATHS = None
@@ -66,6 +17,6 @@
 +# Nixpkgs installs CCCL and the CUDA runtime headers in separate prefixes, not under one toolkit root.
 +CUDA_INCLUDE_PATH = "@cudartInclude@"
 +CCCL_INCLUDE_PATHS = ("@cccl@", "@cudartInclude@")
- 
- 
+
+
  @functools.cache
diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index 8251a27fa3e6..aafbcfe25d27 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   cudaPackages,
   fetchFromGitHub,
-  fetchpatch,
   replaceVars,
   pythonOlder,
 
@@ -36,50 +35,40 @@
 }:
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "cuda-core";
-  version = "1.2.2";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cuda-python";
     tag = "cuda-core-v${finalAttrs.version}";
-    # GitHub expands the export-subst'd .git_archival.txt when generating the tarball. Its ref-names line lists every
-    # branch pointing at the tagged commit, so the hash changes when e.g. a release branch moves on, even though the tag
-    # did not. Keep only the tag, which setuptools-scm still resolves to the right version.
-    postFetch = ''
-      sed -i 's/^ref-names: .*$/ref-names: tag: cuda-core-v${finalAttrs.version}/' "$out/.git_archival.txt"
-      grep -qx 'ref-names: tag: cuda-core-v${finalAttrs.version}' "$out/.git_archival.txt"
-    '';
-    hash = "sha256-UH5fw08Y6a8uUtAuxxoahyVH6W58xdlWfrSsB4mMvPc=";
+    # The build requires the pinned CCCL submodule (cuda_core/third_party/cccl)
+    fetchSubmodules = true;
+    hash = "sha256-6flY8rPwBH+t9KuCkQsulfXDX1ZPY/kxe1uxN0IjbQ0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cuda_core";
 
-  # The build reads the CUDA major version from $CUDA_HOME/include/cuda.h and adds $CUDA_HOME/include to the include
-  # path; every other header comes from buildInputs.
-  env.CUDA_HOME = lib.getInclude cudaPackages.cuda_cudart;
-
-  patches = [
-    # Compile out the CCCL-based TMA descriptor path. It's used whenever <cuda/tma> is found at build time, which upstream's
-    # own builds never do, and doesn't work: it references cudart symbols the extension doesn't link, so with CCCL on the
-    # include path importing cuda.core fails with "undefined symbol: cudaGetErrorString".
-    # https://github.com/NVIDIA/cuda-python/pull/2777
-    (fetchpatch {
-      name = "cuda-core-disable-cccl-tma.patch";
-      url = "https://github.com/NVIDIA/cuda-python/commit/c2fc72bf083564511f33ae94448665693d189b14.patch";
-      relative = "cuda_core";
-      hash = "sha256-bfy+CFp8PCu383qobuEb9undcMFmnW+WlkYHhloip3k=";
-    })
-  ]
-  # Tests and examples compile code with NVRTC against $CUDA_HOME/include and its cccl/ subdirectory, which assumes one
-  # CUDA Toolkit root. Point them at the separate CCCL and runtime header prefixes instead. Only when testing, so that
-  # the package itself doesn't depend on CCCL.
-  ++ lib.optionals finalAttrs.doInstallCheck [
-    (replaceVars ./cuda-include-paths.patch {
-      cccl = "${lib.getInclude cudaPackages.cccl}/include";
-      cudartInclude = "${lib.getInclude cudaPackages.cuda_cudart}/include";
-    })
-  ];
+  env = {
+    # The build reads the CUDA major version from $CUDA_HOME/include/cuda.h and adds $CUDA_HOME/include to the include
+    # path; every other header comes from buildInputs.
+    CUDA_HOME = lib.getInclude cudaPackages.cuda_cudart;
+    # fetchgit (needed for fetchSubmodules) does not expand .git_archival.txt
+    SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+    # clang-tidy only lints the handwritten C++ sources
+    CUDA_PYTHON_SKIP_CLANG_TIDY = "1";
+  };
+
+  patches =
+    # Tests compile code with NVRTC against $CUDA_HOME/include and its cccl/ subdirectory, which assumes one CUDA Toolkit
+    # root. Point them at the separate CCCL and runtime header prefixes instead. Only when testing, so that the package
+    # itself doesn't depend on CCCL.
+    lib.optionals finalAttrs.doInstallCheck [
+      (replaceVars ./cuda-include-paths.patch {
+        cccl = "${lib.getInclude cudaPackages.cccl}/include";
+        cudartInclude = "${lib.getInclude cudaPackages.cuda_cudart}/include";
+      })
+    ];
 
   postPatch =
     # Relax cython constraint: https://github.com/NVIDIA/cuda-python/pull/2771
@@ -89,6 +78,10 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
           '"Cython>=3.2.5,<3.3",' \
           '"Cython>=3.2.5",'
     ''
+    # clang-tidy is only used for linting, which we skip (see CUDA_PYTHON_SKIP_CLANG_TIDY)
+    + ''
+      sed -i '/"clang-tidy==/d' pyproject.toml
+    ''
     # Cython 3.3 warns that some attribute accesses are not usefully protected by critical_section
     # (only relevant for free-threaded builds), which fails the build with python 3.13.
     # Fixed by the same upstream PR.
@@ -112,6 +105,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   ];
 
   buildInputs = [
+    cudaPackages.cuda_crt # crt/host_defines.h, included by cuda_runtime_api.h via the vendored CCCL
     cudaPackages.cuda_nvrtc # nvrtc.h
     cudaPackages.cuda_profiler_api # cudaProfiler.h
   ]
