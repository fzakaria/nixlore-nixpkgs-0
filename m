From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorscan: Enable simde when avaliable, simplify option handling
Date: Wed, 18 Nov 2026 04:20:07 +0000
Message-ID: <589746.patch.ea02252abae6@nixpkgs.nixlore.dev>
In-Reply-To: <589746@nixpkgs.nixlore.dev>
References: <589746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589746/commits/ea02252abae6afa89c58c0b145c587f9e28f6504
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorscan/package.nix | 78 +++++++++++++-------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 491cfaa7a1c7..e40be44e6854 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -10,8 +10,17 @@
   boost,
   simde,
   enableShared ? !stdenv.hostPlatform.isStatic,
+  enableSimde ? lib.meta.availableOn stdenv.hostPlatform simde,
 }:
-
+let
+  inherit (stdenv.hostPlatform)
+    isx86
+    isAarch64
+    isLinux
+    avx512Support
+    avx2Support
+    ;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vectorscan";
   version = "5.4.13";
@@ -32,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "-Werror" ""
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -43,12 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
   ]
-  ++
-    # FAT binaries on x86 linux can use SIMDe as fallback.
-    lib.optional (lib.elem stdenv.hostPlatform.system [
-      "x86_64-linux"
-      "i686-linux"
-    ]) simde;
+  ++ lib.optionals enableSimde [ simde ];
 
   # FAT_RUNTIME bundles optimized implementations for different CPU extensions and uses CPUID to
   # transparently select the fastest for the current hardware.
@@ -59,38 +66,31 @@ stdenv.mkDerivation (finalAttrs: {
   #
   # For generic builds (e.g. x86_64) this can mean using an implementation not optimized for the
   # potentially available more modern hardware extensions (e.g. x86_64 with AVX512).
-  cmakeFlags = [
-    "-DBUILD_BENCHMARKS=OFF"
-    (if enableShared then "-DBUILD_SHARED_LIBS=ON" else "BUILD_STATIC_LIBS=ON")
-  ]
-  ++ (
-    if
-      lib.elem stdenv.hostPlatform.system [
-        "x86_64-linux"
-        "i686-linux"
-      ]
-    then
-      [
-        "-DBUILD_AVX2=ON"
-        "-DBUILD_AVX512=ON"
-        "-DBUILD_AVX512VBMI=ON"
-        "-DFAT_RUNTIME=ON"
-      ]
-    else
-      (
-        if (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) then
-          [
-            "-DBUILD_SVE=ON"
-            "-DBUILD_SVE2=ON"
-            "-DBUILD_SVE2_BITPERM=ON"
-            "-DFAT_RUNTIME=ON"
-          ]
-        else
-          [ "-DFAT_RUNTIME=OFF" ]
-          ++ lib.optional stdenv.hostPlatform.avx2Support "-DBUILD_AVX2=ON"
-          ++ lib.optional stdenv.hostPlatform.avx512Support "-DBUILD_AVX512=ON"
-      )
-  );
+  cmakeFlags =
+    let
+      isx86Linux = isLinux && isx86;
+      isArmLinux = isLinux && isAarch64;
+    in
+    [
+      # Whenever avaliable enable SIMDE since there's no overheard, and will generally increase performance across
+      # platforms.
+      (lib.cmakeBool "SIMDE_BACKEND" enableSimde)
+      # Nixpkgs doesn't care about benches
+      (lib.cmakeBool "BUILD_BENCHMARKS" false)
+      (lib.cmakeBool "BUILD_SHARED_LIBS" enableShared)
+      (lib.cmakeBool "BUILD_STATIC_LIBS" (!enableShared))
+      # On linux we will always build avx2 into the fat runtime.
+      (lib.cmakeBool "BUILD_AVX2" (avx2Support || isx86Linux))
+      (lib.cmakeBool "BUILD_AVX512" (avx512Support || isx86Linux))
+      (lib.cmakeBool "BUILD_AVX512VBMI" (avx512Support || isx86Linux))
+      # SIMD-everywhere supports SVE (mostly), but not SVE2
+      # SVE is not natively supported on Apple silicon.
+      (lib.cmakeBool "BUILD_SVE" isArmLinux)
+      (lib.cmakeBool "BUILD_SVE2" isArmLinux)
+      (lib.cmakeBool "BUILD_SVE2_BITPERM" isArmLinux)
+      # Not supported on Apple silicon.
+      (lib.cmakeBool "FAT_RUNTIME" (isArmLinux || isx86Linux))
+    ];
 
   doCheck = true;
   checkPhase = ''
