From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.deepspeed: fix on darwin
Date: Sat, 29 Aug 2026 06:16:11 +0000
Message-ID: <557615.patch.f69fec58dae1@nixpkgs.nixlore.dev>
In-Reply-To: <557615@nixpkgs.nixlore.dev>
References: <557615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557615/commits/f69fec58dae1ae9c24e641e366a03f28ff5d41f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01XsW3g2o9DFfbYnbdGEcaKP
---
 .../deepspeed/darwin-link-libomp.patch        | 12 ++++++++
 .../python-modules/deepspeed/default.nix      | 28 ++++++++++++++++++-
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/deepspeed/darwin-link-libomp.patch

diff --git a/pkgs/development/python-modules/deepspeed/darwin-link-libomp.patch b/pkgs/development/python-modules/deepspeed/darwin-link-libomp.patch
new file mode 100644
index 000000000000..9b0e7b774401
--- /dev/null
+++ b/pkgs/development/python-modules/deepspeed/darwin-link-libomp.patch
@@ -0,0 +1,12 @@
+--- a/op_builder/cpu/builder.py
++++ b/op_builder/cpu/builder.py
+@@ -16,6 +16,9 @@
+ 
+ class CPUOpBuilder(OpBuilder):
+ 
++    def extra_ldflags(self):
++        return ['-lomp']
++
+     def builder(self):
+         from torch.utils.cpp_extension import CppExtension as ExtensionBuilder
+         include_dirs = [os.path.abspath(x) for x in self.strip_empty_entries(self.include_paths())]
diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
index 99d70a7edf88..a1948998d407 100644
--- a/pkgs/development/python-modules/deepspeed/default.nix
+++ b/pkgs/development/python-modules/deepspeed/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   symlinkJoin,
   cudaPackages,
+  llvmPackages,
 
   # build-system
   setuptools,
@@ -64,6 +65,13 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     hash = "sha256-ospqxEo/UVt9eRolFZkNKnNnG02I+LWpEKXXJvjrH6Q=";
   };
 
+  patches = lib.optionals stdenv.cc.isClang [
+    # The CPU op builders compile with `-fopenmp` but never link the OpenMP runtime.
+    # GCC implies `-lgomp`, clang does not, so the JIT-built ops fail to `dlopen`:
+    # "symbol not found in flat namespace '___kmpc_end_serialized_parallel'".
+    ./darwin-link-libomp.patch
+  ];
+
   postPatch = ''
     substituteInPlace deepspeed/ops/op_builder/builder.py \
       --replace-fail \
@@ -75,6 +83,17 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   + ''
     touch build.txt
   ''
+  +
+    lib.optionalString stdenv.hostPlatform.isDarwin
+      # DeepSpeed probes for MPS by calling `torch.mps.current_allocated_memory()`, which segfaults
+      # when no Metal device is available (as in the sandbox).
+      # Use `torch.mps.is_available()`, which now exists, as upstream's own comment asks for.
+      ''
+        substituteInPlace accelerator/real_accelerator.py \
+          --replace-fail \
+            "torch.mps.current_allocated_memory()" \
+            "if not torch.mps.is_available(): raise RuntimeError('MPS is not available')"
+      ''
   + lib.optionalString cudaSupport (
     # Hardcode CUDA_HOME to nix store path for JIT op compilation at runtime
     ''
@@ -103,6 +122,10 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     export TRITON_HOME=$(mktemp -d)
   '';
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    llvmPackages.openmp
+  ];
+
   dependencies = [
     einops
     hjson
@@ -162,7 +185,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     # Require unpackaged `mup`
     "tests/unit/runtime/test_mup_optimizers.py"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # KeyError: 'vendor_id_raw'
     "tests/unit/ops/adam/test_cpu_adam.py"
     "tests/unit/ops/adam/test_hybrid_adam.py"
@@ -204,6 +227,9 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     "test_subclass_param_init"
   ];
 
+  # Most tests spin up a distributed process group over loopback
+  __darwinAllowLocalNetworking = true;
+
   # Some python tests are skipped unless a GPU is visible
   passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs {
     requiredSystemFeatures = [ "cuda" ];
