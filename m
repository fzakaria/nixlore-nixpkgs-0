From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] cudaPackages_13_2: select TensorRT 11.4.1 on Jetson
Date: Thu, 19 Nov 2026 18:17:07 +0000
Message-ID: <590547.patch.f486b5f450a1@nixpkgs.nixlore.dev>
In-Reply-To: <590547@nixpkgs.nixlore.dev>
References: <590547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590547/commits/f486b5f450a10d48d86042658088d13da3094b80
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../cuda-modules/_cuda/manifests/tensorrt/README.md          | 4 ++--
 pkgs/top-level/cuda-packages.nix                             | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
index a0b9f2bd0eb8..59ce11e714db 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/tensorrt/README.md
@@ -30,8 +30,8 @@ main: storePath: /nix/store/l2hq83ihj3bcm4z836cz2dw3ilkhwrpy-TensorRT-10.2.0.19.
 I set the `release_date` to the date of the corresponding release on their GitHub: <https://github.com/NVIDIA/TensorRT/releases>.
 
 TensorRT 11.x has no linux-sbsa build for CUDA 12. JetPack 7.2.2 and later use the Linux SBSA archive for TensorRT
-11.4.1, built with CUDA 13.4. TensorRT 11.1.0 supports Jetson Orin and Thor with CUDA 13.2 Update 1 and later, using
-the Linux SBSA archive built with CUDA 13.3.
+11.4.1, built with CUDA 13.4. NVIDIA supports it on Jetson with CUDA 13.2 Update 2 and CUDA 13.4 Update 1 or later.
+For CUDA 13.3, use the 11.1.0 Linux SBSA build.
 
 The 11.x Linux SBSA tarballs are not listed in the GitHub README, but follow the same naming convention as the x86_64
 tarballs, with `aarch64` in place of `x86_64` (e.g., `Linux-aarch64-cuda-13.4`).
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index c418e1ad4401..b36c68019fa8 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -29,7 +29,8 @@ let
   #     CUDA 12 with 10.13.2 (there is no 10.13.1), so we use 10.13.0 for all CUDA 12 releases.
   #   - linux-aarch64 (pre-Thor Jetson) is historically least supported; we use the latest release available.
   #   - TensorRT 11.x has no linux-sbsa build for CUDA 12. Jetson devices use TensorRT 10.x with CUDA 12 and CUDA 13.0
-  #     and 13.1, 11.1.0 with CUDA 13.2 and 13.3, and the JetPack 7.2.2+ release 11.4.1 with CUDA 13.4 and later.
+  #     and 13.1, 11.1.0 with CUDA 13.3, and the JetPack 7.2.2+ release 11.4.1 with CUDA 13.2 Update 2
+  #     and CUDA 13.4 Update 1 or later.
   # - cublas: a package set selects a standalone release only when it is a newer patch release of the cuBLAS shipped
   #   with its CUDA release (same major and minor version); evaluation fails otherwise, so drop or update the pin when
   #   updating CUDA. libcublas uses it on every platform with a build: standalone releases have no linux-aarch64
@@ -177,7 +178,7 @@ let
     nvjpeg2000 = "0.12.0";
     nvpl = "26.10";
     nvtiff = "0.9.0";
-    tensorrt = if hasJetsonCudaCapability then "11.1.0" else "11.5.0";
+    tensorrt = if hasJetsonCudaCapability then "11.4.1" else "11.5.0";
   };
 
   cudaPackages_13_3 = mkCudaPackages {
