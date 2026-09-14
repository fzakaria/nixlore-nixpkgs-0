From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transformer-engine: 2.18 -> 2.19.0
Date: Mon, 14 Sep 2026 10:01:38 +0000
Message-ID: <563156.patch.13535fa1a35f@nixpkgs.nixlore.dev>
In-Reply-To: <563156@nixpkgs.nixlore.dev>
References: <563156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563156/commits/13535fa1a35fbb21372a2e04d1da1551ed81d074
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/TransformerEngine/compare/v2.18...v2.19.0

Changelog: https://github.com/NVIDIA/TransformerEngine/releases/tag/v2.19.0
---
 .../transformer-engine/cuda-libs-paths.patch  | 33 +++++++++++++------
 .../transformer-engine/default.nix            | 22 ++++++-------
 2 files changed, 34 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/transformer-engine/cuda-libs-paths.patch b/pkgs/development/python-modules/transformer-engine/cuda-libs-paths.patch
index 5a7db7136213..4a56aeea0770 100644
--- a/pkgs/development/python-modules/transformer-engine/cuda-libs-paths.patch
+++ b/pkgs/development/python-modules/transformer-engine/cuda-libs-paths.patch
@@ -1,25 +1,38 @@
 diff --git a/transformer_engine/common/__init__.py b/transformer_engine/common/__init__.py
-index 40933f17..e59f43bb 100644
+index e47a6f11..7245456e 100644
 --- a/transformer_engine/common/__init__.py
 +++ b/transformer_engine/common/__init__.py
-@@ -239,64 +239,7 @@ def _get_sys_extension() -> str:
- def _nvidia_cudart_include_dir() -> str:
+@@ -253,77 +253,7 @@ def _cuda_runtime_major(cuda_runtime: ctypes.CDLL) -> Optional[int]:
+ def _nvidia_cudart_include_dir(cuda_major_version: int) -> str:
      """Returns the include directory for cuda_runtime.h if exists in python environment."""
  
+-    # This is primarily here to support editable installs. cuda_runtime.cpp handles the
+-    # resolution for install via wheel or when using the shared library ABI directly.
+-
 -    try:
 -        import nvidia
 -    except ModuleNotFoundError:
 -        return ""
 -
--    # Installing some nvidia-* packages, like nvshmem, create nvidia name, so "import nvidia"
--    # above doesn't throw. However, they don't set "__file__" attribute.
+-    # NVIDIA packages may use either a regular package or a namespace package spread
+-    # across multiple package roots.
 -    if nvidia.__file__ is not None:
--        nvidia_root = Path(nvidia.__file__).parent
+-        nvidia_roots = (Path(nvidia.__file__).parent,)
 -    else:
--        nvidia_root = Path(nvidia.__path__[0])  # namespace package
+-        nvidia_roots = tuple(Path(path) for path in nvidia.__path__)
+-
+-    layouts = [f"cu{cuda_major_version}"]
+-    if cuda_major_version == 12:
+-        layouts.append("cuda_runtime")
 -
--    include_dir = nvidia_root / "cuda_runtime"
--    return str(include_dir) if include_dir.exists() else ""
+-    for layout in layouts:
+-        for nvidia_root in nvidia_roots:
+-            cuda_root = nvidia_root / layout
+-            if (cuda_root / "cuda_runtime.h").is_file() or (
+-                cuda_root / "include" / "cuda_runtime.h"
+-            ).is_file():
+-                return str(cuda_root)
+-    return ""
 -
 -
 -@functools.lru_cache(maxsize=None)
@@ -68,7 +81,7 @@ index 40933f17..e59f43bb 100644
  
  
  @functools.lru_cache(maxsize=None)
-@@ -366,18 +309,9 @@ if "NVTE_PROJECT_BUILDING" not in os.environ or bool(int(os.getenv("NVTE_RELEASE
+@@ -393,18 +323,9 @@ if "NVTE_PROJECT_BUILDING" not in os.environ or bool(int(os.getenv("NVTE_RELEASE
      # `_load_cuda_library` is used for packages that must be loaded
      # during runtime. Both system and pypi packages are searched
      # and an error is thrown if not found.
diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index 5f1805f5dc68..55ae05ca3229 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -86,7 +86,7 @@ let
 in
 buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
   pname = "transformer-engine";
-  version = "2.18";
+  version = "2.19";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -96,7 +96,7 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     tag = "v${finalAttrs.version}";
     # Their CMakeLists.txt does not easily let us inject dependencies
     fetchSubmodules = true;
-    hash = "sha256-NKky2b5grlfVdWsPf6HO4QZAvVuibCKvmfU0DxUIfvs=";
+    hash = "sha256-CPGw1gHTW/nA8V2aZ5YOqgnAMostlbnvlOHA5uno0HM=";
   };
 
   patches = optionals cudaSupport [
@@ -131,16 +131,13 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
           'te_path = Path(importlib.util.find_spec("transformer_engine").origin).parent.parent' \
           'te_path = Path("${placeholder "out"}/${python.sitePackages}")'
     ''
-    # nccl-ep is built from the vendored `3rdparty/nccl` submodule (see the NCCL_EP_* CMake
-    # variables in `transformer_engine/common/CMakeLists.txt`), which pins a newer NCCL than
-    # `cudaPackages.nccl-ep` provides.
-    # Only `libnccl_ep.a` is consumed (whole-archive), so skip the shared library, which would
-    # otherwise need `-lnccl -lcuda` on the link line.
-    + optionalString withNcclEp ''
-      substituteInPlace 3rdparty/nccl/contrib/nccl_ep/Makefile \
+    # The vendored NCCL probes for `nvcc` with `which`, which is not available in the sandbox, so
+    # the CUDA version it derives (passed as `-DCUDA_MAJOR`/`-DCUDA_MINOR`) comes out empty.
+    + ''
+      substituteInPlace 3rdparty/nccl-extensions/third_party/nccl/makefiles/common.mk \
         --replace-fail \
-          'lib: $(LIBTARGET) $(SOLIBTARGET) $(SOLIBLINKS) $(HEADER_TARGETS)' \
-          'lib: $(LIBTARGET) $(HEADER_TARGETS)'
+          'which $(NVCC) >/dev/null' \
+          'command -v $(NVCC) >/dev/null'
     '';
 
   # https://github.com/NVIDIA/TransformerEngine/blob/main/docs/envvars.rst
@@ -169,6 +166,9 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
     CUDA_HOME = optionalString withNcclEp (getBin cudaPackages.cuda_nvcc).outPath;
     CUDA_INC = optionalString withNcclEp "${getInclude cudaPackages.cuda_cudart}/include";
     CUDA_LIB = optionalString withNcclEp "${getLib cudaPackages.cuda_cudart}/lib";
+    # `libnccl_ep.so` is linked with `-lcuda`, which is only provided by the GPU driver at run
+    # time. Link against the cudart stub instead.
+    LDFLAGS = optionalString withNcclEp "-L${getLib cudaPackages.cuda_cudart}/lib/stubs";
 
     NVTE_UB_WITH_MPI = if withMpi then 1 else 0;
     # NOTE: Make sure to use mpi from buildPackages to match the spliced version created through nativeBuildInputs.
