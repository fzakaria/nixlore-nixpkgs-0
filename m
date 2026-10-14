From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/36] opensplat: add pkg-config and libdrm for ROCm 10
Date: Wed, 14 Oct 2026 04:44:15 +0000
Message-ID: <573885.patch.5b5e802415ce@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/5b5e802415ce0d836f78eaba7a5cd99638eec59f
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opensplat does find_package(Torch), which includes Caffe2's
LoadHIP.cmake and find_package(rocm_smi). On ROCm 10
rocm_smi-config.cmake does find_dependency(PkgConfig) followed by
pkg_check_modules(libdrm), so both pkg-config (as a host tool) and
libdrm (for libdrm.pc on PKG_CONFIG_PATH) must be present or the CMake
configure step fails. Also drop a duplicated rocsolver input.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 pkgs/by-name/op/opensplat/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index c69f7ce03478..b81014514f96 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   cmake,
   ninja,
+  pkg-config,
+  libdrm,
   fetchFromGitHub,
   python3,
   opencv,
@@ -81,6 +83,10 @@ stdenv'.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals rocmSupport [
     rocmPackages.clr
+    # ROCm 10's rocm_smi-config.cmake does find_dependency(PkgConfig) (rocm-smi-lib
+    # now requires libdrm_amdgpu.pc), pulled in transitively via find_package(Torch)
+    # -> Caffe2 LoadHIP -> rocm_smi, so pkg-config must be on the host path.
+    pkg-config
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
@@ -106,8 +112,10 @@ stdenv'.mkDerivation (finalAttrs: {
     rocmPackages.hipblaslt
     rocmPackages.rocblas
     rocmPackages.rocsolver
-    rocmPackages.rocsolver
     rocmPackages.miopen
+    # rocm_smi-config.cmake (pulled via find_package(Torch)->Caffe2 LoadHIP) runs
+    # pkg_check_modules(libdrm) in ROCm 10, so libdrm.pc must be on PKG_CONFIG_PATH.
+    libdrm
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_cudart
