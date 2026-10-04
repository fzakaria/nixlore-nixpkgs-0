From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] cudaPackages.libnvtiff: assert supported capabilities and Orin support
Date: Sun, 04 Oct 2026 14:24:55 +0000
Message-ID: <570160.patch.e1e7485169f1@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/e1e7485169f1b843bcfa87891acf59855fbd8e8d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux-sbsa release supports Jetson Orin from CUDA 13.2.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/libnvtiff.nix       | 26 ++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libnvtiff.nix b/pkgs/development/cuda-modules/packages/libnvtiff.nix
index e3623eb3b47d..f8c65a47697a 100644
--- a/pkgs/development/cuda-modules/packages/libnvtiff.nix
+++ b/pkgs/development/cuda-modules/packages/libnvtiff.nix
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
   redistName = "nvtiff";
   pname = "libnvtiff";
@@ -11,6 +17,24 @@ buildRedist {
     "static"
   ];
 
+  # https://docs.nvidia.com/cuda/nvtiff/index.html
+  platformAssertions = [
+    {
+      message =
+        "nvTIFF supports CUDA compute capabilities 7.0 and newer"
+        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
+      assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
+    }
+    {
+      message =
+        "nvTIFF supports Jetson Orin (8.7) with linux-sbsa from CUDA 13.2"
+        + " (found ${cudaMajorMinorVersion})";
+      assertion =
+        backendStdenv.hostRedistSystem == "linux-sbsa" && lib.elem "8.7" backendStdenv.cudaCapabilities
+        -> cudaAtLeast "13.2";
+    }
+  ];
+
   meta = {
     description = "Accelerates TIFF encode/decode on NVIDIA GPUs";
     longDescription = ''
