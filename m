From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.vllm: add quack-kernels dependency with CUDA
Date: Tue, 08 Dec 2026 12:11:36 +0000
Message-ID: <599214.patch.19600d0d3e00@nixpkgs.nixlore.dev>
In-Reply-To: <599214@nixpkgs.nixlore.dev>
References: <599214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599214/commits/19600d0d3e008593a35cb6a0905d48f6390b858c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MiniMax-M3 MSA kernel warmup, which runs on every CUDA engine
startup, imports `quack` unconditionally. Removing `quack-kernels` made
vLLM fail with `ModuleNotFoundError: No module named 'quack'` for any
model.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/development/python-modules/vllm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 9b4cef70e0da..d868d6b2ad06 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -98,6 +98,7 @@
   flashinfer-python,
   nvidia-cudnn-frontend,
   nvidia-ml-py,
+  quack-kernels,
   tokenspeed-mla,
   # cuda or rocm only
   xformers,
@@ -584,10 +585,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     "fastsafetensors"
     "instanttensor"
 
-    # QuACK and Cutlass DSL seem to be added only for FA4
+    # Cutlass DSL seems to be added only for FA4
     # which in our case handles its own deps
     "nvidia-cutlass-dsl"
-    "quack-kernels"
 
     # Optional Humming kernels for quantization
     "humming-kernels"
@@ -672,6 +672,8 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     flashinfer-python
     nvidia-cudnn-frontend
     nvidia-ml-py
+    # Imported unconditionally by the MiniMax-M3 kernel warmup on CUDA
+    quack-kernels
     tokenspeed-mla
   ]
   ++ lib.optionals (cudaSupport || rocmSupport) [
