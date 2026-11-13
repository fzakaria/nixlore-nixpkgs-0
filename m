From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nvbandwidth: fix build with specific cudaCapabilities
Date: Fri, 13 Nov 2026 10:21:40 +0000
Message-ID: <587599.patch.fc8512f4c918@nixpkgs.nixlore.dev>
In-Reply-To: <587599@nixpkgs.nixlore.dev>
References: <587599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587599/commits/fc8512f4c918ca393823e53ba71511bb63cc1339
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../cuda-modules/packages/nvbandwidth/package.nix        | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix b/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
index 809251ade16c..21bfce4952b6 100644
--- a/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
+++ b/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
@@ -2,6 +2,7 @@
   lib,
   backendStdenv,
   fetchFromGitHub,
+  fetchpatch,
   flags,
 
   # nativeBuildInputs
@@ -37,6 +38,14 @@ backendStdenv.mkDerivation (finalAttrs: {
     # Force a dynamic Boost build and link against the CUDA driver / NVML stubs via the CMake
     # imported targets exposed by `find_package(CUDAToolkit)`.
     ./use-cuda-imported-targets.patch
+
+    # Fix link failure when the last CUDA arch is < sm_100 (e.g. [ "10.0" "8.9" ])
+    # https://github.com/NVIDIA/nvbandwidth/pull/74
+    (fetchpatch {
+      name = "fix-multi-arch-kernel-stubs.patch";
+      url = "https://github.com/NVIDIA/nvbandwidth/commit/3a32d2c84d419bde4b4e7485ae62953ed09bf63e.patch";
+      hash = "sha256-5RYNnCv31hMn+Er/LNJJlh30kWpmu2O/knYMluLA1vM=";
+    })
   ];
 
   nativeBuildInputs = [
