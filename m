From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kokkos: add rocmSupport
Date: Mon, 26 Oct 2026 14:48:27 +0000
Message-ID: <579254.patch.b0ab604d1abe@nixpkgs.nixlore.dev>
In-Reply-To: <579254@nixpkgs.nixlore.dev>
References: <579254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579254/commits/b0ab604d1abe76d220b2743c0993330de2ed44ac
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the HIP backend when rocmSupport is enabled (default false).
Kokkos compiles for exactly one AMD GPU because the wavefront size of
that target is baked into the installed headers, so the target is
selected by hipTarget, which defaults to gfx908 as in cp2k.

The HIP build is shared so that all consumers share one Kokkos runtime,
and the unit tests are disabled because they need a GPU to run. The
default derivation is unchanged.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/ko/kokkos/package.nix | 37 ++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/kokkos/package.nix b/pkgs/by-name/ko/kokkos/package.nix
index 7bfe55f461b5..90c5c7ff561b 100644
--- a/pkgs/by-name/ko/kokkos/package.nix
+++ b/pkgs/by-name/ko/kokkos/package.nix
@@ -5,9 +5,17 @@
   gitUpdater,
   cmake,
   python3,
+  rocmSupport ? false,
+  rocmPackages,
+  # Kokkos builds for exactly one AMD GPU: the wavefront size of that target is
+  # baked into the installed headers.
+  hipTarget ? "gfx908",
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  stdenv' = if rocmSupport then rocmPackages.stdenv else stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
   pname = "kokkos";
   version = "5.2.2";
 
@@ -23,16 +31,37 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  # Exported through KokkosConfig.cmake (hip::host and the rocThrust TPL)
+  propagatedBuildInputs = lib.optionals rocmSupport [
+    rocmPackages.clr
+    rocmPackages.rocprim
+    rocmPackages.rocthrust
+  ];
+
   cmakeFlags = [
-    (lib.cmakeBool "Kokkos_ENABLE_TESTS" true)
+    # Tests need a GPU to run with the HIP backend
+    (lib.cmakeBool "Kokkos_ENABLE_TESTS" (!rocmSupport))
+  ]
+  ++ lib.optionals rocmSupport [
+    # Consumers must share a single Kokkos runtime
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "Kokkos_ENABLE_HIP" true)
+    (lib.cmakeBool "Kokkos_ENABLE_COMPILE_AS_CMAKE_LANGUAGE" true)
+    (lib.cmakeBool "Kokkos_ARCH_AMD_${lib.toUpper hipTarget}" true)
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER" "${rocmPackages.clr.hipClangPath}/clang++")
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER_ROCM_ROOT" "${rocmPackages.clr}")
+    (lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" hipTarget)
   ];
 
   postPatch = ''
     patchShebangs .
   '';
 
-  doCheck = true;
-  passthru.updateScript = gitUpdater { };
+  doCheck = !rocmSupport;
+  passthru = {
+    inherit rocmSupport rocmPackages hipTarget;
+    updateScript = gitUpdater { };
+  };
 
   meta = {
     description = "C++ Performance Portability Programming EcoSystem";
