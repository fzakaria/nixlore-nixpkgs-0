From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] cudaPackages.tensorrt: assert lack of Jetson support since 11.2.1
Date: Sun, 04 Oct 2026 14:24:58 +0000
Message-ID: <570160.patch.7697c86ce3ef@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/7697c86ce3efc6c08d566110d63fb65f3d5d301d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/packages/tensorrt.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 53e50c86a76f..ee9083cacc43 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -10,7 +10,7 @@
   patchelf,
 }:
 let
-  inherit (backendStdenv) cudaCapabilities hostRedistSystem;
+  inherit (backendStdenv) cudaCapabilities hasJetsonCudaCapability hostRedistSystem;
   inherit (lib.lists) optionals;
   inherit (lib.strings) concatStringsSep optionalString;
 in
@@ -191,6 +191,11 @@ buildRedist (
     '';
 
     # NOTE: Like cuDNN, NVIDIA offers forward compatibility within a major releases of CUDA.
+    # NOTE: The support matrix lists only CUDA 13.4 for the linux-sbsa release of 11.3.0 (built with CUDA 13.4), while
+    # stating that it is compatible with CUDA 13.x; we have tested it with CUDA 13.0 and 13.4.
+    # NOTE: The support matrix lists only CUDA 13.2 Update 1 for the linux-sbsa and JetPack release of 10.16.1, which
+    # supports Jetson Orin (8.7) and Thor (11.0).
+    # https://docs.nvidia.com/deeplearning/tensorrt/latest/getting-started/support-matrix.html
     platformAssertions = [
       {
         message =
@@ -218,6 +223,12 @@ buildRedist (
           + " support CUDA compute capabilities 7.5 and newer (found ${cudaCapabilitiesJSON})";
         assertion = tensorrtAtLeast105 -> allCCNewerThan75;
       }
+      {
+        message =
+          "tensorrt releases since 11.2.1 (found ${finalAttrs.version})"
+          + " do not support Jetson devices (found ${cudaCapabilitiesJSON})";
+        assertion = tensorrtAtLeast "11.2.1" -> !hasJetsonCudaCapability;
+      }
     ];
 
     meta = {
