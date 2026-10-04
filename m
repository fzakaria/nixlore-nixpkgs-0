From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/35] cudaPackages.libcutensor: assert supported capabilities
Date: Sun, 04 Oct 2026 14:24:50 +0000
Message-ID: <570160.patch.a676d63725c2@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/a676d63725c2c6f7033e95357c596a67fecea0f0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/packages/libcutensor.nix      | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcutensor.nix b/pkgs/development/cuda-modules/packages/libcutensor.nix
index ef4e6455496c..5c4fe80a9204 100644
--- a/pkgs/development/cuda-modules/packages/libcutensor.nix
+++ b/pkgs/development/cuda-modules/packages/libcutensor.nix
@@ -1,5 +1,6 @@
 {
   _cuda,
+  backendStdenv,
   buildRedist,
   cuda_cudart,
   lib,
@@ -33,6 +34,23 @@ buildRedist (finalAttrs: {
   # NCCL is not available on all platforms (e.g., Jetson Orin); libcutensorMp is unusable without it.
   autoPatchelfIgnoreMissingDeps = lib.optionals (!nccl.meta.available) [ "libnccl.so.2" ];
 
+  # https://docs.nvidia.com/cuda/cutensor/latest/release_notes.html
+  # NOTE: Support for Turing (7.5) is deprecated as of 2.8.0.
+  platformAssertions =
+    let
+      inherit (backendStdenv) cudaCapabilities;
+      cutensorAtLeast23 = lib.versionAtLeast finalAttrs.version "2.3";
+      allCCNewerThan75 = lib.all (lib.flip lib.versionAtLeast "7.5") cudaCapabilities;
+    in
+    [
+      {
+        message =
+          "cuTENSOR releases since 2.3.0 (found ${finalAttrs.version})"
+          + " support CUDA compute capabilities 7.5 and newer (found ${builtins.toJSON cudaCapabilities})";
+        assertion = cutensorAtLeast23 -> allCCNewerThan75;
+      }
+    ];
+
   meta = {
     description = "GPU-accelerated tensor linear algebra library for tensor contraction, reduction, and elementwise operations";
     longDescription = ''
