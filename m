From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/99] cudaPackages.nsight_systems: fix stub linking
Date: Thu, 28 Aug 2025 00:24:39 +0000
Message-ID: <437723.patch.169851269baf@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/169851269bafa5be4f1d248485bb3097e7f943f2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/nsight_systems.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index 8da5a0e980fe..d12cc2c7b3b2 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -3,6 +3,7 @@
   boost178,
   buildRedist,
   cuda_cudart,
+  cuda_nvml_dev,
   e2fsprogs,
   gst_all_1,
   lib,
@@ -97,6 +98,7 @@ buildRedist {
     qt6.qtwayland
     boost178
     (lib.getOutput "stubs" cuda_cudart)
+    (lib.getOutput "stubs" cuda_nvml_dev)
     e2fsprogs
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
@@ -130,8 +132,9 @@ buildRedist {
     patchelf --replace-needed libtiff.so.5 libtiff.so "''${!outputBin}/${hostDir}/Plugins/imageformats/libqtiff.so"
   '';
 
-  autoPatchelfIgnoreMissingDeps = [
-    "libnvidia-ml.so.1"
+  extraAutoPatchelfLibs = [
+    "${lib.getOutput "stubs" cuda_cudart}/lib/stubs"
+    "${lib.getOutput "stubs" cuda_nvml_dev}/lib/stubs"
   ];
 
   meta = {
