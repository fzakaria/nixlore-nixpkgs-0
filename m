From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.saxpy: passthru.gpuCheck -> passthru.tests.runOnGpu.gpuCheck
Date: Sat, 20 Dec 2025 10:30:18 +0000
Message-ID: <472663.patch.e43e7622e4f0@nixpkgs.nixlore.dev>
In-Reply-To: <472663@nixpkgs.nixlore.dev>
References: <472663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472663/commits/e43e7622e4f0e99c1e7fe57e0f623f4bc42dc46b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/saxpy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/saxpy/package.nix b/pkgs/development/cuda-modules/packages/saxpy/package.nix
index 076afb708895..b3ab53317d00 100644
--- a/pkgs/development/cuda-modules/packages/saxpy/package.nix
+++ b/pkgs/development/cuda-modules/packages/saxpy/package.nix
@@ -36,7 +36,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
   ];
 
-  passthru.gpuCheck = saxpy.overrideAttrs (_: {
+  passthru.tests.runOnGpu.gpuCheck = saxpy.overrideAttrs (_: {
     requiredSystemFeatures = [ "cuda" ];
     doInstallCheck = true;
     postInstallCheck = ''
