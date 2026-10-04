From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/35] cudaPackages.nvcomp: assert supported capabilities
Date: Sun, 04 Oct 2026 14:24:53 +0000
Message-ID: <570160.patch.192f47ab5c12@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/192f47ab5c12d6319297899944b38e4703b549d8
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../development/cuda-modules/packages/nvcomp.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nvcomp.nix b/pkgs/development/cuda-modules/packages/nvcomp.nix
index eb5889c69d60..fbee0ac1313a 100644
--- a/pkgs/development/cuda-modules/packages/nvcomp.nix
+++ b/pkgs/development/cuda-modules/packages/nvcomp.nix
@@ -1,4 +1,8 @@
-{ buildRedist }:
+{
+  backendStdenv,
+  buildRedist,
+  lib,
+}:
 buildRedist {
   redistName = "nvcomp";
   pname = "nvcomp";
@@ -11,6 +15,16 @@ buildRedist {
     "static"
   ];
 
+  # https://docs.nvidia.com/cuda/nvcomp/installation.html
+  platformAssertions = [
+    {
+      message =
+        "nvCOMP supports CUDA compute capabilities 7.0 and newer"
+        + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
+      assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
+    }
+  ];
+
   meta = {
     description = "High-speed data compression and decompression library optimized for NVIDIA GPUs";
     longDescription = ''
