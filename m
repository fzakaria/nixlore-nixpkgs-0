From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netgen: vendor the patch
Date: Mon, 15 Sep 2025 08:36:08 +0000
Message-ID: <443094.patch.654cf8a81159@nixpkgs.nixlore.dev>
In-Reply-To: <443094@nixpkgs.nixlore.dev>
References: <443094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443094/commits/654cf8a81159d550ab5cd15d325c62a0c0d8e31f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netgen/optional-arm-feature-complex.patch | 29 +++++++++++++++++++
 pkgs/by-name/ne/netgen/package.nix            |  6 +---
 2 files changed, 30 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ne/netgen/optional-arm-feature-complex.patch

diff --git a/pkgs/by-name/ne/netgen/optional-arm-feature-complex.patch b/pkgs/by-name/ne/netgen/optional-arm-feature-complex.patch
new file mode 100644
index 000000000000..e3539519d5d8
--- /dev/null
+++ b/pkgs/by-name/ne/netgen/optional-arm-feature-complex.patch
@@ -0,0 +1,29 @@
+From 1d93dfba00f224787cfc2cde1af2ab5d7f5b87f7 Mon Sep 17 00:00:00 2001
+From: qbisi <qbisicwate@gmail.com>
+Date: Sat, 16 Nov 2024 22:20:00 +0800
+Subject: [PATCH] optional arm feature complex
+
+---
+ libsrc/core/simd_arm64.hpp | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/libsrc/core/simd_arm64.hpp b/libsrc/core/simd_arm64.hpp
+index 9e0bcce45..dc2190788 100644
+--- a/libsrc/core/simd_arm64.hpp
++++ b/libsrc/core/simd_arm64.hpp
+@@ -154,6 +154,7 @@ namespace ngcore
+     return FNMA(SIMD<double,2> (a), b, c);
+   }
+ 
++#ifdef __ARM_FEATURE_COMPLEX
+   // ARM complex mult:
+   // https://arxiv.org/pdf/1901.07294.pdf
+   // c += a*b    (a0re, a0im, a1re, a1im, ...), 
+@@ -162,6 +163,7 @@ namespace ngcore
+     auto tmp = vcmlaq_f64(c.Data(), a.Data(), b.Data());   // are * b
+     c = vcmlaq_rot90_f64(tmp, a.Data(), b.Data());    // += i*aim * b
+   }
++#endif
+   
+ 
+   NETGEN_INLINE SIMD<double,2> operator+ (SIMD<double,2> a, SIMD<double,2> b)
\ No newline at end of file
diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
index b8fab0397f30..600ff1fa0c53 100644
--- a/pkgs/by-name/ne/netgen/package.nix
+++ b/pkgs/by-name/ne/netgen/package.nix
@@ -48,11 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     # disable some platform specified code used by downstream ngsolve
     # can be enabled with -march=armv8.3-a+simd when compiling ngsolve
     # note compiling netgen itself is not influenced by this feature
-    (fetchpatch2 {
-      url = "https://github.com/NGSolve/netgen/pull/197/commits/1d93dfba00f224787cfc2cde1af2ab5d7f5b87f7.patch";
-      hash = "sha256-3Nom4uGhGLtSGn/k+qKKSxVxrGtGTHqPtcNn3D/gkZU";
-    })
-
+    ./optional-arm-feature-complex.patch
     (fetchpatch2 {
       url = "${patchSource}/use-local-catch2.patch";
       hash = "sha256-h4ob8tl6mvGt5B0qXRFNcl9MxPXxRhYw+PrGr5iRGGk=";
