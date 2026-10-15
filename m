From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] onnxruntime: drop remove-references-to for cuda_nvcc
Date: Thu, 15 Oct 2026 19:15:17 +0000
Message-ID: <574566.patch.82cda1b3b10b@nixpkgs.nixlore.dev>
In-Reply-To: <574566@nixpkgs.nixlore.dev>
References: <574566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574566/commits/82cda1b3b10bf33a75bce2d350111bc35de16c6b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvlink wrapper in cuda_nvcc removes the library directories nvlink
records in the device code of libonnxruntime_providers_cuda.so.
disallowedRequisites still checks that cuda_nvcc isn't a runtime
dependency.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/on/onnxruntime/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index b026d8844e22..ee6e42c45723 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -16,7 +16,6 @@
   nlohmann_json,
   pkg-config,
   python3Packages,
-  removeReferencesTo,
   re2,
   zlib,
   protobuf,
@@ -180,7 +179,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   )
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
-    removeReferencesTo
   ]
   ++ lib.optionals isCudaJetson [
     cudaPackages.autoAddCudaCompatRunpath
@@ -412,10 +410,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  # See comments in `cudaPackages.nccl`
-  postFixup = lib.optionalString cudaSupport ''
-    remove-references-to -t "${lib.getBin cuda_nvcc}" ''${!outputLib}/lib/libonnxruntime_providers_cuda.so
-  '';
+  # nvlink records its library directories in the device code; cuda_nvcc's nvlink wrapper removes them.
   disallowedRequisites = lib.optionals cudaSupport [ (lib.getBin cuda_nvcc) ];
 
   __structuredAttrs = true;
