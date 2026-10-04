From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/35] cudaPackages.libnpp_plus: assert supported capabilities
Date: Sun, 04 Oct 2026 14:24:56 +0000
Message-ID: <570160.patch.5b6cc7329e03@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/5b6cc7329e0330311153de787b677c2a759e35c6
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/libnpp_plus.nix     | 24 +++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/libnpp_plus.nix b/pkgs/development/cuda-modules/packages/libnpp_plus.nix
index 44e905570472..b33b552d5a03 100644
--- a/pkgs/development/cuda-modules/packages/libnpp_plus.nix
+++ b/pkgs/development/cuda-modules/packages/libnpp_plus.nix
@@ -1,5 +1,9 @@
-{ buildRedist }:
-buildRedist {
+{
+  backendStdenv,
+  buildRedist,
+  lib,
+}:
+buildRedist (finalAttrs: {
   redistName = "nppplus";
   pname = "libnpp_plus";
 
@@ -12,6 +16,18 @@ buildRedist {
     "stubs"
   ];
 
+  # https://docs.nvidia.com/cuda/nppplus/releasenotes.html
+  platformAssertions = [
+    {
+      message =
+        "NPP+ releases since 0.10.0 (found ${finalAttrs.version})"
+        + " support CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
+      assertion =
+        lib.versionAtLeast finalAttrs.version "0.10"
+        -> lib.all (lib.flip lib.versionAtLeast "7.5") backendStdenv.cudaCapabilities;
+    }
+  ];
+
   meta = {
     description = "C++ support for interfacing with the NVIDIA Performance Primitives (NPP) library";
     longDescription = ''
@@ -19,6 +35,6 @@ buildRedist {
       such as color conversion, image compression, filtering, thresholding, and image manipulation.
     '';
     homepage = "https://developer.nvidia.com/npp";
-    changelog = "https://docs.nvidia.com/cuda/nppplus/releasenotes";
+    changelog = "https://docs.nvidia.com/cuda/nppplus/releasenotes.html";
   };
-}
+})
