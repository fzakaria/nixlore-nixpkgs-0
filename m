From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nccl4py: remove invalid patches referencing nccl-ep
Date: Fri, 21 Aug 2026 03:48:23 +0000
Message-ID: <554914.patch.a1eab56e63ef@nixpkgs.nixlore.dev>
In-Reply-To: <554914@nixpkgs.nixlore.dev>
References: <554914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554914/commits/a1eab56e63ef4ef8c4bf1b8af536ec811970a8f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nccl4py/default.nix        | 21 +++----------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
index 57914a461664..3e77da55f423 100644
--- a/pkgs/development/python-modules/nccl4py/default.nix
+++ b/pkgs/development/python-modules/nccl4py/default.nix
@@ -60,21 +60,6 @@ buildPythonPackage (finalAttrs: {
         --replace-fail \
           'cdef uintptr_t handle = load_nvidia_dynamic_lib("nccl")._handle_uint' \
           'cdef uintptr_t handle = <uintptr_t>dlopen("${lib.getLib cudaPackages.nccl}/lib/libnccl.so.2", RTLD_NOW | RTLD_GLOBAL)'
-
-      substituteInPlace nccl/bindings/_internal/nccl_ep_linux.pyx \
-        --replace-fail \
-          "handle = dlopen('libcuda.so.1'" \
-          "handle = dlopen('${libCudaPath}/lib/libcuda.so.1'"
-
-      substituteInPlace nccl/bindings/_internal/nccl_ep_linux.pyx \
-        --replace-fail \
-          'load_nvidia_dynamic_lib("nccl")' \
-          'dlopen("${lib.getLib cudaPackages.nccl}/lib/libnccl.so.2", RTLD_NOW | RTLD_GLOBAL)'
-
-      substituteInPlace nccl/bindings/_internal/nccl_ep_linux.pyx \
-        --replace-fail \
-          'cdef bytes path_bytes = _resolve_library_path().encode()' \
-          'cdef bytes path_bytes = b"${lib.getLib cudaPackages.nccl-ep}/lib/libnccl_ep.so"'
     '';
 
   build-system = [
@@ -85,7 +70,7 @@ buildPythonPackage (finalAttrs: {
   env = {
     # `${sourceRoot}/setup.py` insists on reading only from $CUDA_HOME/include
     CUDA_HOME = (lib.getInclude cudaPackages.cuda_cudart).outPath;
-    # Since `cudaPackages.nccl-ep` is used as a byte string, it gets
+    # Since `cudaPackages.nccl` is used as a byte string, it gets
     # compressed and no dependency is created. Disable string
     # compression for Nix to correctly detect the dependency.
     NIX_CFLAGS_COMPILE = "-DCYTHON_COMPRESS_STRINGS=0";
@@ -116,13 +101,13 @@ buildPythonPackage (finalAttrs: {
 
   passthru.tests = {
     import-clean-env =
-      runCommand "import-clean-env-nccl4py-ep"
+      runCommand "import-clean-env-nccl4py"
         {
           nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
         }
         ''
           LD_LIBRARY_PATH="${lib.getLib cudaPackages.cuda_cudart}/lib/stubs" \
-              python -c 'import nccl.ep'
+              python -c 'import nccl.bindings.nccl'
           touch $out
         '';
   };
