From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] viskores: add kokkosSupport
Date: Mon, 26 Oct 2026 14:48:28 +0000
Message-ID: <579254.patch.b53a6eede9bf@nixpkgs.nixlore.dev>
In-Reply-To: <579254@nixpkgs.nixlore.dev>
References: <579254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579254/commits/b53a6eede9bfcd382de754543b19881622a67873
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an opt-in Kokkos device adapter. The GPU backend follows the kokkos
input, so passing a kokkos built with rocmSupport enables HIP and builds
with the ROCm stdenv. The HIP build compiles every source with the
unwrapped hipClang, which does not find omp.h, so the OpenMP device is
disabled there and the Kokkos HIP device is used instead. A passthru test
builds the HIP variant for gfx1100; running kernels needs a GPU and is
not tested.

All Kokkos flags are only emitted when kokkosSupport is set, so the
default derivation is unchanged.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/vi/viskores/package.nix | 44 ++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/viskores/package.nix b/pkgs/by-name/vi/viskores/package.nix
index 6e48db339efb..8aa408f88baa 100644
--- a/pkgs/by-name/vi/viskores/package.nix
+++ b/pkgs/by-name/vi/viskores/package.nix
@@ -9,9 +9,17 @@
   onetbb,
   mpi,
   mpiSupport ? true,
+  kokkos,
+  viskores,
+  # The GPU backend follows kokkos, e.g. HIP when built with rocmSupport
+  kokkosSupport ? false,
   testers,
 }:
-stdenv.mkDerivation (finalAttrs: {
+let
+  hipSupport = kokkosSupport && kokkos.rocmSupport;
+  stdenv' = if hipSupport then kokkos.rocmPackages.stdenv else stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
   pname = "viskores";
   version = "1.1.1";
 
@@ -31,21 +39,45 @@ stdenv.mkDerivation (finalAttrs: {
     onetbb
   ]
   ++ lib.optional mpiSupport mpi
-  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
+  ++ lib.optional kokkosSupport kokkos
+  ++ lib.optional (stdenv.cc.isClang && !hipSupport) llvmPackages.openmp;
 
   cmakeFlags = [
-    (lib.cmakeBool "Viskores_ENABLE_OPENMP" true)
+    # The HIP build compiles every source with the unwrapped hipClang, which does
+    # not see omp.h from the OpenMP package; the Kokkos HIP device covers it instead
+    (lib.cmakeBool "Viskores_ENABLE_OPENMP" (!hipSupport))
     (lib.cmakeBool "Viskores_ENABLE_TBB" true)
     (lib.cmakeBool "Viskores_ENABLE_MPI" mpiSupport)
     (lib.cmakeBool "Viskores_USE_DEFAULT_TYPES_FOR_VTK" true)
     (lib.cmakeFeature "Viskores_INSTALL_INCLUDE_DIR" "include")
     (lib.cmakeFeature "Viskores_INSTALL_CONFIG_DIR" "lib/cmake/viskores")
     (lib.cmakeFeature "Viskores_INSTALL_SHARE_DIR" "share/viskores")
+  ]
+  ++ lib.optionals kokkosSupport [
+    (lib.cmakeBool "Viskores_ENABLE_KOKKOS" true)
+  ]
+  ++ lib.optionals hipSupport [
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER" "${kokkos.rocmPackages.clr.hipClangPath}/clang++")
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER_ROCM_ROOT" "${kokkos.rocmPackages.clr}")
+    (lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" kokkos.hipTarget)
   ];
 
-  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
-    moduleNames = [ "Viskores" ];
-    package = finalAttrs.finalPackage;
+  passthru.tests = {
+    cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "Viskores" ];
+      package = finalAttrs.finalPackage;
+    };
+  }
+  // lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) {
+    # Build smoke test only: running HIP kernels needs a GPU.
+    # There is no finalAttrs.finalPackage.override, so the package refers to itself.
+    kokkos-rocm = viskores.override {
+      kokkosSupport = true;
+      kokkos = kokkos.override {
+        rocmSupport = true;
+        hipTarget = "gfx1100";
+      };
+    };
   };
 
   meta = {
