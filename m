From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cudaPackages.gdrcopy: drop remove-references-to for cuda_nvcc and cuda_cudart
Date: Thu, 15 Oct 2026 19:15:15 +0000
Message-ID: <574566.patch.1ce37cf67165@nixpkgs.nixlore.dev>
In-Reply-To: <574566@nixpkgs.nixlore.dev>
References: <574566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574566/commits/1ce37cf6716519f2c33747feaf942b6c95f852fe
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvlink wrapper in cuda_nvcc removes the library directories nvlink
records in gdrcopy_pplat's device code. disallowedRequisites still
checks that neither is a runtime dependency.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/gdrcopy.nix         | 21 ++++---------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/gdrcopy.nix b/pkgs/development/cuda-modules/packages/gdrcopy.nix
index c6f2e86b06da..459664106d62 100644
--- a/pkgs/development/cuda-modules/packages/gdrcopy.nix
+++ b/pkgs/development/cuda-modules/packages/gdrcopy.nix
@@ -8,7 +8,6 @@
   fetchFromGitHub,
   flags,
   lib,
-  removeReferencesTo,
   # passthru.updateScript
   gitUpdater,
 }:
@@ -34,10 +33,7 @@ backendStdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" ];
 
-  nativeBuildInputs = [
-    cuda_nvcc
-    removeReferencesTo
-  ];
+  nativeBuildInputs = [ cuda_nvcc ];
 
   postPatch = ''
     nixLog "patching shebang in $PWD/config_arch"
@@ -88,18 +84,9 @@ backendStdenv.mkDerivation (finalAttrs: {
     "exes"
   ];
 
-  # Since CUDA 13, gdrcopy_pplat -- the only test built with relocatable device code -- embeds the
-  # nvlink command line, naming the store paths of both nvcc and the cudart supplying cudadevrt.
-  # Neither is needed at runtime: no binary here has libcudart in DT_NEEDED, and libcuda.so.1 comes
-  # from the driver. Same leak as nccl's; see https://github.com/NixOS/nixpkgs/pull/457803
-  postFixup = ''
-    remove-references-to \
-      -t "${lib.getBin cuda_nvcc}" \
-      -t "${lib.getLib cuda_cudart}" \
-      "$out"/bin/*
-  '';
-
-  # C.f. remove-references-to above. Ensure *all* such references are removed.
+  # Neither is needed at runtime: no binary here has libcudart in DT_NEEDED, and libcuda.so.1 comes from the driver.
+  # nvlink records both in the device code of gdrcopy_pplat, the only test built with relocatable device code;
+  # cuda_nvcc's nvlink wrapper removes them.
   disallowedRequisites = [
     (lib.getBin cuda_nvcc)
     (lib.getLib cuda_cudart)
