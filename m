From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flashinfer: 0.6.4 -> 0.6.12
Date: Sun, 28 Jun 2026 11:34:49 +0000
Message-ID: <536267.patch.9a5e1866a6a9@nixpkgs.nixlore.dev>
In-Reply-To: <536267@nixpkgs.nixlore.dev>
References: <536267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536267/commits/9a5e1866a6a9abf3e5112e00e4706e33bbbfa63b
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flashinfer-ai/flashinfer/compare/v0.6.4...v0.6.12
---
 .../python-modules/flashinfer/default.nix     | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
index c5a98af591e3..674de1be6b1e 100644
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ b/pkgs/development/python-modules/flashinfer/default.nix
@@ -6,12 +6,12 @@
 # environment variable `CUDA_HOME` to `cudatoolkit`.
 {
   lib,
-  config,
   buildPythonPackage,
   fetchFromGitHub,
 
   # build-system
   apache-tvm-ffi,
+  packaging,
   setuptools,
 
   # nativeBuildInputs
@@ -23,27 +23,32 @@
   click,
   einops,
   numpy,
+  nvidia-cutlass-dsl,
   nvidia-ml-py,
   tabulate,
   torch,
   tqdm,
+
+  cudaSupport ? torch.cudaSupport,
 }:
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flashinfer";
-  version = "0.6.4";
+  version = "0.6.12";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flashinfer-ai";
     repo = "flashinfer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Hq3oTeEJHRvXwThI8vc06E3Ot/FnPP0sZUfze3ISa2o=";
+    hash = "sha256-UhLDUM5sNJdOYiEV2wGMdbijsi+SrIi7wgU7eDAJlW8=";
   };
 
   build-system = [
     apache-tvm-ffi
+    packaging
     setuptools
   ];
 
@@ -81,25 +86,31 @@ buildPythonPackage (finalAttrs: {
     export MAX_JOBS="$NIX_BUILD_CORES"
   '';
 
-  env.FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
+  env = {
+    FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
+  };
 
   pythonRemoveDeps = [
     "nvidia-cudnn-frontend"
-    "nvidia-cutlass-dsl"
   ];
   dependencies = [
     click
     einops
     numpy
+    nvidia-cutlass-dsl
     nvidia-ml-py
     tabulate
     torch
     tqdm
   ];
 
+  doCheck = "TODO";
+
   meta = {
-    broken = !torch.cudaSupport || !config.cudaSupport;
+    broken = !cudaSupport;
     homepage = "https://flashinfer.ai/";
+    downloadPage = "https://github.com/flashinfer-ai/flashinfer";
+    changelog = "https://github.com/flashinfer-ai/flashinfer/releases/tag/${finalAttrs.src.tag}";
     description = "Library and kernel generator for Large Language Models";
     longDescription = ''
       FlashInfer is a library and kernel generator for Large Language Models
