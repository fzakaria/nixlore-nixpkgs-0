From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nvbandwidth: 0.11.0 -> 1.0.0
Date: Fri, 04 Dec 2026 07:17:33 +0000
Message-ID: <597375.patch.477ee5eda0a8@nixpkgs.nixlore.dev>
In-Reply-To: <597375@nixpkgs.nixlore.dev>
References: <597375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597375/commits/477ee5eda0a8a8779597164c4d6dcfa7aaee4def
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nvbandwidth/compare/v0.11.0...v1.0.0

Changelog: https://github.com/NVIDIA/nvbandwidth/blob/v1.0.0/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../cuda-modules/packages/nvbandwidth/package.nix   | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix b/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
index 21bfce4952b6..e5d85415e501 100644
--- a/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
+++ b/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
@@ -2,7 +2,6 @@
   lib,
   backendStdenv,
   fetchFromGitHub,
-  fetchpatch,
   flags,
 
   # nativeBuildInputs
@@ -22,7 +21,7 @@
 }:
 backendStdenv.mkDerivation (finalAttrs: {
   pname = "nvbandwidth";
-  version = "0.11.0";
+  version = "1.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,21 +30,13 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "NVIDIA";
     repo = "nvbandwidth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XB6uzSBTiXLdietsjFkxrwco6kmFmMnGc921noE002I=";
+    hash = "sha256-xhydoQWhiUTg5GXKfBV5WvoGGvMVloR998Osho9RBrc=";
   };
 
   patches = [
     # Force a dynamic Boost build and link against the CUDA driver / NVML stubs via the CMake
     # imported targets exposed by `find_package(CUDAToolkit)`.
     ./use-cuda-imported-targets.patch
-
-    # Fix link failure when the last CUDA arch is < sm_100 (e.g. [ "10.0" "8.9" ])
-    # https://github.com/NVIDIA/nvbandwidth/pull/74
-    (fetchpatch {
-      name = "fix-multi-arch-kernel-stubs.patch";
-      url = "https://github.com/NVIDIA/nvbandwidth/commit/3a32d2c84d419bde4b4e7485ae62953ed09bf63e.patch";
-      hash = "sha256-5RYNnCv31hMn+Er/LNJJlh30kWpmu2O/knYMluLA1vM=";
-    })
   ];
 
   nativeBuildInputs = [
