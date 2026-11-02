From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn: fix cudaCapabilities handling
Date: Mon, 02 Nov 2026 21:45:53 +0000
Message-ID: <582424.patch.d8180a5e3c62@nixpkgs.nixlore.dev>
In-Reply-To: <582424@nixpkgs.nixlore.dev>
References: <582424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582424/commits/d8180a5e3c6200e54ac0a1ee135626e5864bb825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setup.py only builds the exact FLASH_ATTN_CUDA_ARCHS values 80, 90, 100
and 120, and silently drops the others nixpkgs passes (89, 90a, 103, ...).
As soon as one value matches, its explicit -gencode flags also make torch
ignore TORCH_CUDA_ARCH_LIST, so e.g. cudaCapabilities = [ "8.9" "9.0" ]
only built sm_90, leaving no kernels for 8.9 GPUs.

Map each capability to its major's value instead: an sm_80 cubin runs on
8.x, sm_100 on 10.x, and so on. When no capability maps (e.g. only 7.5),
report a meta.problems error, as FA2 requires sm_80 or newer.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/flash-attn/default.nix     | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
index 98163abfcd32..55053bb56417 100644
--- a/pkgs/development/python-modules/flash-attn/default.nix
+++ b/pkgs/development/python-modules/flash-attn/default.nix
@@ -23,7 +23,10 @@
 
 let
   inherit (torch) cudaCapabilities cudaPackages cudaSupport;
-  inherit (cudaPackages.flags) dropDots;
+
+  # The kernels are generic sm_80+ code (guarded by `__CUDA_ARCH__ >= 800`), older ones would only
+  # get stubs that print "FATAL: FlashAttention requires building with sm version sm80-sm90".
+  supportedCudaCapabilities = lib.filter (lib.flip lib.versionAtLeast "8.0") cudaCapabilities;
 in
 buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flash-attn";
@@ -52,6 +55,15 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
         --replace-fail \
           '"-std=c++17"' \
           '"-std=c++20"'
+    ''
+    # setup.py only emits `-gencode` for the exact archs 80, 90, 100 and 120 (silently dropping 86,
+    # 89, 90a, 103, ...), which also makes torch ignore TORCH_CUDA_ARCH_LIST.
+    # Emit none, so that torch builds every requested capability instead.
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          'os.getenv("FLASH_ATTN_CUDA_ARCHS", "80;90;100;120").split(";")' \
+          '[]'
     '';
 
   preConfigure = ''
@@ -63,10 +75,7 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     FORCE_BUILD = "TRUE";
     FLASH_ATTENTION_SKIP_CUDA_BUILD = "FALSE";
 
-    # 8.0;9.0;12.0
-    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" cudaCapabilities;
-    # 80;90;120
-    FLASH_ATTN_CUDA_ARCHS = lib.strings.concatMapStringsSep ";" dropDots cudaCapabilities;
+    TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" supportedCudaCapabilities;
   };
 
   build-system = [
@@ -156,6 +165,16 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   meta = {
     # Upstream requires either CUDA or ROCm. Couldn't get it to work with ROCm for now.
     broken = !cudaSupport;
+    # The result would refuse to run on any of the requested GPUs.
+    problems = lib.optionalAttrs (cudaSupport && supportedCudaCapabilities == [ ]) {
+      unsupported-cuda-capabilities = {
+        kind = "broken";
+        message = ''
+          flash-attn requires CUDA capability 8.0 or newer.
+            - Got: ${lib.concatStringsSep ", " cudaCapabilities}
+        '';
+      };
+    };
     description = "Official implementation of FlashAttention and FlashAttention-2";
     homepage = "https://github.com/Dao-AILab/flash-attention/";
     changelog = "https://github.com/Dao-AILab/flash-attention/releases/tag/${finalAttrs.src.tag}";
