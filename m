From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spfft: fix rocm build support
Date: Mon, 23 Nov 2026 13:37:06 +0000
Message-ID: <592129.patch.d11cb5c83cfd@nixpkgs.nixlore.dev>
In-Reply-To: <592129@nixpkgs.nixlore.dev>
References: <592129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592129/commits/d11cb5c83cfd872a1b9bbca6f4ef27c83c0373fd
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HIP_ROOT_DIR is a legacy envvar no longer needed
clr needing to be in nativeBuildInputs + buildInputs doesn't make sense,
possibly something in the root package definition is subtly borked
---
 pkgs/by-name/sp/spfft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spfft/package.nix b/pkgs/by-name/sp/spfft/package.nix
index f0dc9758f663..1378f522bca6 100644
--- a/pkgs/by-name/sp/spfft/package.nix
+++ b/pkgs/by-name/sp/spfft/package.nix
@@ -61,7 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     gfortran
     mpi
   ]
-  ++ lib.optionals (gpuBackend == "cuda") [ cudaPackages.cuda_nvcc ];
+  ++ lib.optionals (gpuBackend == "cuda") [ cudaPackages.cuda_nvcc ]
+  ++ lib.optionals (gpuBackend == "rocm") [ rocmPackages.clr ];
 
   buildInputs = [
     fftw
@@ -91,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (gpuBackend == "rocm") [
     (lib.cmakeFeature "SPFFT_GPU_BACKEND" "ROCM")
-    (lib.cmakeFeature "HIP_ROOT_DIR" rocmPackages.clr.outPath)
   ];
 
   passthru.tests = {
