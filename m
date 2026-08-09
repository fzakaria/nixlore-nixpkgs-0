From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nccl4py: add support for `cudaPackages.nccl-ep`
Date: Sun, 09 Aug 2026 10:14:37 +0000
Message-ID: <550732.patch.ded227d63bf9@nixpkgs.nixlore.dev>
In-Reply-To: <550732@nixpkgs.nixlore.dev>
References: <550732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550732/commits/ded227d63bf94b0ea7b4bc0f344d38c1a16eed9f
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nccl4py/default.nix        | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
index 8a1a9b4d2518..71cc99deb231 100644
--- a/pkgs/development/python-modules/nccl4py/default.nix
+++ b/pkgs/development/python-modules/nccl4py/default.nix
@@ -14,6 +14,10 @@
   packaging,
   pythonOlder,
   typing-extensions,
+
+  # passthru
+  runCommand,
+  python,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -50,6 +54,21 @@ buildPythonPackage (finalAttrs: {
         --replace-fail \
           'cdef uintptr_t handle = load_nvidia_dynamic_lib("nccl")._handle_uint' \
           'cdef uintptr_t handle = <uintptr_t>dlopen("${lib.getLib cudaPackages.nccl}/lib/libnccl.so.2", RTLD_NOW | RTLD_GLOBAL)'
+
+      substituteInPlace nccl/bindings/_internal/nccl_ep_linux.pyx \
+        --replace-fail \
+          "handle = dlopen('libcuda.so.1'" \
+          "handle = dlopen('${libCudaPath}/lib/libcuda.so.1'"
+
+      substituteInPlace nccl/bindings/_internal/nccl_ep_linux.pyx \
+        --replace-fail \
+          'load_nvidia_dynamic_lib("nccl")' \
+          'dlopen("${lib.getLib cudaPackages.nccl}/lib/libnccl.so.2", RTLD_NOW | RTLD_GLOBAL)'
+
+      substituteInPlace nccl/bindings/_internal/nccl_ep_linux.pyx \
+        --replace-fail \
+          'cdef bytes path_bytes = _resolve_library_path().encode()' \
+          'cdef bytes path_bytes = b"${lib.getLib cudaPackages.nccl-ep}/lib/libnccl_ep.so"'
     '';
 
   build-system = [
@@ -60,6 +79,10 @@ buildPythonPackage (finalAttrs: {
   env = {
     # `${sourceRoot}/setup.py` insists on reading only from $CUDA_HOME/include
     CUDA_HOME = (lib.getInclude cudaPackages.cuda_cudart).outPath;
+    # Since `cudaPackages.nccl-ep` is used as a byte string, it gets
+    # compressed and no dependency is created. Disable string
+    # compression for Nix to correctly detect the dependency.
+    NIX_CLFAGS_COMPILE = "-DCYTHON_COMPRESS_STRINGS=0";
   };
 
   buildInputs =
@@ -84,6 +107,19 @@ buildPythonPackage (finalAttrs: {
     "nccl.bindings"
   ];
 
+  passthru.tests = {
+    import-clean-env =
+      runCommand "import-clean-env-nccl4py-ep"
+        {
+          nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+        }
+        ''
+          LD_LIBRARY_PATH="${lib.getLib cudaPackages.cuda_cudart}/lib/stubs" \
+              python -c 'import nccl.ep'
+          touch $out
+        '';
+  };
+
   # Upstream doesn't ship any tests.
   doCheck = false;
 
