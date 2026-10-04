From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] cudaPackages: use linux-sbsa for Jetson Orin from CUDA 13.2
Date: Sun, 04 Oct 2026 14:25:03 +0000
Message-ID: <570160.patch.9d6b70531a40@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/9d6b70531a402c5ac808e9ce26ed76d88a2f52fb
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA provides no linux-aarch64 redists for CUDA 13 and only supports Jetson
Orin with CUDA 13 from 13.2 (JetPack 7.2), where it uses linux-sbsa. Assert
Orin is not used with CUDA 13.0 or 13.1, and drop the now redundant Orin
checks from libnvjpeg_2k and libnvtiff.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../cuda-modules/_cuda/lib/redist.nix         | 32 +++++++++++++++++--
 .../cuda-modules/backendStdenv/default.nix    | 17 ++++++++--
 .../cuda-modules/packages/libnvjpeg_2k.nix    | 10 ------
 .../cuda-modules/packages/libnvtiff.nix       | 10 ------
 4 files changed, 44 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/lib/redist.nix b/pkgs/development/cuda-modules/_cuda/lib/redist.nix
index bee8f9fc16b9..fc7d91d56b32 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/redist.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/redist.nix
@@ -114,7 +114,9 @@
 
     The threshold depends on the CUDA version because NVIDIA moved Jetson onto the SBSA software stack incrementally:
     - CUDA 12 (JetPack 6): only Thor (10.1) is SBSA; Orin (8.7) is `linux-aarch64`.
-    - CUDA 13 (JetPack 7.2): Orin (8.7) and Thor (11.0) are both SBSA.
+    - CUDA 13.0 and 13.1 (JetPack 7.0 and 7.1): only Thor (11.0) is SBSA; Orin (8.7) is not supported, and NVIDIA
+      provides no `linux-aarch64` redists.
+    - CUDA 13.2 and later (JetPack 7.2): Orin (8.7) and Thor (11.0) are both SBSA.
 
     # Type
 
@@ -129,14 +131,20 @@
     : The major and minor version of CUDA (e.g. "12.6")
   */
   _getJetsonMinSbsaCapability =
-    cudaMajorMinorVersion: if lib.versionAtLeast cudaMajorMinorVersion "13.0" then "8.7" else "10.1";
+    cudaMajorMinorVersion:
+    if lib.versionAtLeast cudaMajorMinorVersion "13.2" then
+      "8.7"
+    else if lib.versionAtLeast cudaMajorMinorVersion "13.0" then
+      "11.0"
+    else
+      "10.1";
 
   /**
     Maps a Nix system to a NVIDIA redistributable system.
 
     NOTE: Certain Nix systems can map to multiple NVIDIA redistributable systems. In particular, ARM systems can map to
     either `linux-sbsa` (for server-grade ARM chips) or `linux-aarch64` (for Jetson devices). Complicating matters
-    further, as of CUDA 13.0, Jetson Thor and Orin devices use `linux-sbsa` instead of `linux-aarch64`.
+    further, as of CUDA 13.0, Jetson Thor uses `linux-sbsa` instead of `linux-aarch64`, as does Jetson Orin as of CUDA 13.2.
 
     NOTE: This function *will* be called by unsupported systems because `cudaPackages` is evaluated on all systems. As
     such, we need to handle unsupported systems gracefully.
@@ -192,6 +200,24 @@
     => "linux-sbsa"
     ```
 
+    ```nix
+    getRedistSystem {
+      cudaCapabilities = [ "8.7" ];
+      cudaMajorMinorVersion = "13.0";
+      system = "aarch64-linux";
+    }
+    => "linux-aarch64"
+    ```
+
+    ```nix
+    getRedistSystem {
+      cudaCapabilities = [ "8.7" ];
+      cudaMajorMinorVersion = "13.2";
+      system = "aarch64-linux";
+    }
+    => "linux-sbsa"
+    ```
+
     ```nix
     getRedistSystem {
       cudaCapabilities = [ "8.0" "8.9" ];
diff --git a/pkgs/development/cuda-modules/backendStdenv/default.nix b/pkgs/development/cuda-modules/backendStdenv/default.nix
index b0358fa442e3..5c07960d46b3 100644
--- a/pkgs/development/cuda-modules/backendStdenv/default.nix
+++ b/pkgs/development/cuda-modules/backendStdenv/default.nix
@@ -31,6 +31,7 @@ let
     ;
   inherit (lib)
     assertMsg
+    elem
     filter
     findFirst
     flip
@@ -122,7 +123,7 @@ let
 
   assertions =
     let
-      # Jetson devices (pre-Orin) cannot be targeted by the same binaries which target non-Jetson devices. While
+      # Pre-SBSA Jetson devices cannot be targeted by the same binaries which target non-Jetson devices. While
       # NVIDIA provides both `linux-aarch64` and `linux-sbsa` packages, which both target `aarch64`,
       # they are built with different settings and cannot be mixed.
       sbsaJetsonCapability = _getJetsonMinSbsaCapability cudaMajorMinorVersion;
@@ -171,7 +172,7 @@ let
           "Requested pre-SBSA (${sbsaJetsonCapability}) Jetson CUDA capabilities (${toJSON preSbsaJetsonCudaCapabilities}) cannot be "
           + "specified with other capabilities (${toJSON (subtractLists preSbsaJetsonCudaCapabilities passthruExtra.cudaCapabilities)})";
         assertion =
-          # If there are preThorJetsonCudaCapabilities, they must be the only requested capabilities.
+          # If there are preSbsaJetsonCudaCapabilities, they must be the only requested capabilities.
           preSbsaJetsonCudaCapabilities != [ ]
           -> preSbsaJetsonCudaCapabilities == passthruExtra.cudaCapabilities;
       }
@@ -188,6 +189,18 @@ let
           + "computed NVIDIA hostRedistSystem (${passthruExtra.hostRedistSystem}) to be linux-sbsa";
         assertion = postSbsaJetsonCudaCapabilities != [ ] -> passthruExtra.hostRedistSystem == "linux-sbsa";
       }
+      # NOTE: The CUDA 13 redistributable manifests contain no linux-aarch64 entries. JetPack 7.0 and 7.1 support only
+      # Jetson Thor; JetPack 7.2 (CUDA 13.2) adds Jetson Orin, which uses linux-sbsa from CUDA 13.2.
+      # https://developer.nvidia.com/embedded/jetpack-archive
+      # https://docs.nvidia.com/cuda/nvjpeg2000/index.html
+      {
+        message =
+          "Requested Jetson Orin (8.7) CUDA capabilities (${toJSON preSbsaJetsonCudaCapabilities}) are not supported "
+          + "by CUDA ${cudaMajorMinorVersion}; use CUDA 12 or CUDA 13.2 and later";
+        assertion =
+          versionAtLeast cudaMajorMinorVersion "13.0" && versionOlder cudaMajorMinorVersion "13.2"
+          -> !(elem "8.7" preSbsaJetsonCudaCapabilities);
+      }
     ];
 
   failedAssertionsString = _mkFailedAssertionsString assertions;
diff --git a/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix b/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
index fcdb69eb6e2a..7f9aaa2b7faa 100644
--- a/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
+++ b/pkgs/development/cuda-modules/packages/libnvjpeg_2k.nix
@@ -1,8 +1,6 @@
 {
   backendStdenv,
   buildRedist,
-  cudaAtLeast,
-  cudaMajorMinorVersion,
   lib,
 }:
 buildRedist {
@@ -25,14 +23,6 @@ buildRedist {
         + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
       assertion = lib.all (lib.flip lib.versionAtLeast "6.0") backendStdenv.cudaCapabilities;
     }
-    {
-      message =
-        "nvJPEG2000 supports Jetson Orin (8.7) with linux-sbsa from CUDA 13.2"
-        + " (found ${cudaMajorMinorVersion})";
-      assertion =
-        backendStdenv.hostRedistSystem == "linux-sbsa" && lib.elem "8.7" backendStdenv.cudaCapabilities
-        -> cudaAtLeast "13.2";
-    }
   ];
 
   meta = {
diff --git a/pkgs/development/cuda-modules/packages/libnvtiff.nix b/pkgs/development/cuda-modules/packages/libnvtiff.nix
index f8c65a47697a..689bca1c5187 100644
--- a/pkgs/development/cuda-modules/packages/libnvtiff.nix
+++ b/pkgs/development/cuda-modules/packages/libnvtiff.nix
@@ -1,8 +1,6 @@
 {
   backendStdenv,
   buildRedist,
-  cudaAtLeast,
-  cudaMajorMinorVersion,
   lib,
 }:
 buildRedist {
@@ -25,14 +23,6 @@ buildRedist {
         + " (found ${builtins.toJSON backendStdenv.cudaCapabilities})";
       assertion = lib.all (lib.flip lib.versionAtLeast "7.0") backendStdenv.cudaCapabilities;
     }
-    {
-      message =
-        "nvTIFF supports Jetson Orin (8.7) with linux-sbsa from CUDA 13.2"
-        + " (found ${cudaMajorMinorVersion})";
-      assertion =
-        backendStdenv.hostRedistSystem == "linux-sbsa" && lib.elem "8.7" backendStdenv.cudaCapabilities
-        -> cudaAtLeast "13.2";
-    }
   ];
 
   meta = {
