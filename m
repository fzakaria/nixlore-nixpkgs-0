From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensplat: add pkg-config for ROCm 10
Date: Tue, 27 Oct 2026 04:25:13 +0000
Message-ID: <579511.patch.ac161fb43132@nixpkgs.nixlore.dev>
In-Reply-To: <579511@nixpkgs.nixlore.dev>
References: <579511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579511/commits/ac161fb43132dbca94663cb45fbb03f980733e2a
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opensplat does find_package(Torch), which includes Caffe2's
LoadHIP.cmake and find_package(rocm_smi). On ROCm 10
rocm_smi-config.cmake does find_dependency(PkgConfig) followed by
pkg_check_modules(libdrm), so pkg-config must be present as a host tool.
libdrm itself comes from torch.cxxdev, which propagates it once
rocmPackages is ROCm 10. Also drop a duplicated rocsolver input.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opensplat/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index 9af05e0fe70f..695e95fbacf6 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   cmake,
   ninja,
+  pkg-config,
   fetchFromGitHub,
   python3,
   opencv,
@@ -81,6 +82,7 @@ stdenv'.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals rocmSupport [
     rocmPackages.clr
+    pkg-config
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
@@ -106,7 +108,6 @@ stdenv'.mkDerivation (finalAttrs: {
     rocmPackages.hipblaslt
     rocmPackages.rocblas
     rocmPackages.rocsolver
-    rocmPackages.rocsolver
     rocmPackages.miopen
   ]
   ++ lib.optionals cudaSupport [
