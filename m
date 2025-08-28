From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/99] cudaPackages.nccl: allow building on Thor and later
Date: Thu, 28 Aug 2025 00:24:12 +0000
Message-ID: <437723.patch.909949ced661@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/909949ced661063141c694797c04d0074fdf4c8d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/nccl.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index 48ce87101eba..07f0ba06a067 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -18,7 +18,7 @@
 }:
 let
   inherit (_cuda.lib) _mkMetaBadPlatforms;
-  inherit (backendStdenv) hasJetsonCudaCapability;
+  inherit (backendStdenv) hasJetsonCudaCapability requestedJetsonCudaCapabilities;
   inherit (lib) licenses maintainers teams;
   inherit (lib.attrsets)
     getBin
@@ -91,8 +91,10 @@ backendStdenv.mkDerivation (finalAttrs: {
   passthru = {
     platformAssertions = [
       {
-        message = "target is not a Jetson device";
-        assertion = !hasJetsonCudaCapability;
+        message = "Pre-Thor Jetson devices (CUDA capabilities < 10.1) are not supported by NCCL";
+        assertion =
+          !hasJetsonCudaCapability
+          || lib.all (lib.flip lib.versionAtLeast "10.1") requestedJetsonCudaCapabilities;
       }
     ];
 
@@ -110,7 +112,7 @@ backendStdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
       "x86_64-linux"
     ];
-    # NCCL is not supported on Jetson, because it does not use NVLink or PCI-e for inter-GPU communication.
+    # NCCL is not supported on Pre-Thor Jetsons, because it does not use NVLink or PCI-e for inter-GPU communication.
     # https://forums.developer.nvidia.com/t/can-jetson-orin-support-nccl/232845/9
     badPlatforms = _mkMetaBadPlatforms finalAttrs;
     maintainers = with maintainers; [
