From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/35] cudaPackages.libnvjpeg_2k: assert supported capabilities and Orin support
Date: Sun, 04 Oct 2026 14:24:54 +0000
Message-ID: <570160.patch.ed95b8dbabcf@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/ed95b8dbabcfe1948bc8e807cde0f3cac04a51b2
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux-sbsa release supports Jetson Orin from CUDA 13.2.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/libnvjpeg_2k.nix    | 26 ++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix b/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
index b9250be6248b..fcdb69eb6e2a 100644
--- a/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
+++ b/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
@@ -1,4 +1,10 @@
-{ buildRedist }:
+{
+  backendStdenv,
+  buildRedist,
+  cudaAtLeast,
+  cudaMajorMinorVersion,
+  lib,
+}:
 buildRedist {
   redistName = "nvjpeg2000";
   pname = "libnvjpeg_2k";
@@ -11,6 +17,24 @@ buildRedist {
     "static"
   ];
 
+  # https://docs.nvidia.com/cuda/nvjpeg2000/index.html
+  platformAssertions = [
+    {
+      message =
+        "nvJPEG2000 supports CUDA compute capabilities 6.0 and newer"
+        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
+      assertion = lib.all (lib.flip lib.versionAtLeast "6.0") backendStdenv.cudaCapabilities;
+    }
+    {
+      message =
+        "nvJPEG2000 supports Jetson Orin (8.7) with linux-sbsa from CUDA 13.2"
+        + " (found ${cudaMajorMinorVersion})";
+      assertion =
+        backendStdenv.hostRedistSystem == "linux-sbsa" && lib.elem "8.7" backendStdenv.cudaCapabilities
+        -> cudaAtLeast "13.2";
+    }
+  ];
+
   meta = {
     description = "Accelerates the decoding and encoding of JPEG2000 images on NVIDIA GPUs";
     longDescription = ''
