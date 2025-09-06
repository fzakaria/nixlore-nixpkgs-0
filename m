From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.*: only set LANG if necessary
Date: Sat, 06 Sep 2025 19:22:33 +0000
Message-ID: <440746.patch.9abfbe89268a@nixpkgs.nixlore.dev>
In-Reply-To: <440746@nixpkgs.nixlore.dev>
References: <440746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440746/commits/9abfbe89268a99ba5a51d583bcd87ee925dbe354
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our theory is that only sphinx and haddock need a working locale on
the build platform. We should actually put this into practice so our
understanding matches our build instructions.
---
 .../compilers/ghc/common-hadrian.nix          | 24 +++++++++++--------
 .../ghc/common-make-native-bignum.nix         | 15 +++++++-----
 2 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 0b22b1ff3812..ebf33c644959 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -343,6 +343,10 @@ let
   # TODO(@Ericson2314) Make unconditional
   targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";
 
+  # TODO(@sternenseemann): there's no stage0:exe:haddock target by default,
+  # so haddock isn't available for GHC cross-compilers. Can we fix that?
+  hasHaddock = stdenv.hostPlatform == stdenv.targetPlatform;
+
   hadrianSettings =
     # -fexternal-dynamic-refs apparently (because it's not clear from the
     # documentation) makes the GHC RTS able to load static libraries, which may
@@ -495,9 +499,6 @@ stdenv.mkDerivation (
       patchShebangs --build .
     '';
 
-    # GHC needs the locale configured during the Haddock phase.
-    LANG = "en_US.UTF-8";
-
     # GHC is a bit confused on its cross terminology.
     # TODO(@sternenseemann): investigate coreutils dependencies and pass absolute paths
     preConfigure = ''
@@ -548,9 +549,15 @@ stdenv.mkDerivation (
           "${buildTargetLlvmPackages.clang}/bin/${buildTargetLlvmPackages.clang.targetPrefix}clang"
       }"
     ''
-    + lib.optionalString (stdenv.buildPlatform.libc == "glibc") ''
-      export LOCALE_ARCHIVE="${buildPackages.glibcLocales}/lib/locale/locale-archive"
-    ''
+    # Haddock and sphinx need a working locale
+    + lib.optionalString (enableDocs || hasHaddock) (
+      ''
+        export LANG="en_US.UTF-8"
+      ''
+      + lib.optionalString (stdenv.buildPlatform.libc == "glibc") ''
+        export LOCALE_ARCHIVE="${buildPackages.glibcLocales}/lib/locale/locale-archive"
+      ''
+    )
     + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       export NIX_LDFLAGS+=" -rpath $out/lib/ghc-${version}"
     ''
@@ -854,14 +861,11 @@ stdenv.mkDerivation (
 
       inherit llvmPackages;
       inherit enableShared;
+      inherit hasHaddock;
 
       # Expose hadrian used for bootstrapping, for debugging purposes
       inherit hadrian;
 
-      # TODO(@sternenseemann): there's no stage0:exe:haddock target by default,
-      # so haddock isn't available for GHC cross-compilers. Can we fix that?
-      hasHaddock = stdenv.hostPlatform == stdenv.targetPlatform;
-
       bootstrapAvailable = lib.meta.availableOn stdenv.buildPlatform bootPkgs.ghc;
     };
 
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 8cde6f42148c..e29727554105 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -378,9 +378,6 @@ stdenv.mkDerivation (
 
     postPatch = "patchShebangs .";
 
-    # GHC needs the locale configured during the Haddock phase.
-    LANG = "en_US.UTF-8";
-
     # GHC is a bit confused on its cross terminology.
     # TODO(@sternenseemann): investigate coreutils dependencies and pass absolute paths
     preConfigure = ''
@@ -435,9 +432,15 @@ stdenv.mkDerivation (
       echo -n "${buildMK}" > mk/build.mk
       sed -i -e 's|-isysroot /Developer/SDKs/MacOSX10.5.sdk||' configure
     ''
-    + lib.optionalString (stdenv.buildPlatform.libc == "glibc") ''
-      export LOCALE_ARCHIVE="${buildPackages.glibcLocales}/lib/locale/locale-archive"
-    ''
+    # Haddock and sphinx need a working locale
+    + lib.optionalString (enableDocs || enableHaddockProgram) (
+      ''
+        export LANG="en_US.UTF-8"
+      ''
+      + lib.optionalString (stdenv.buildPlatform.libc == "glibc") ''
+        export LOCALE_ARCHIVE="${buildPackages.glibcLocales}/lib/locale/locale-archive"
+      ''
+    )
     + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       export NIX_LDFLAGS+=" -rpath $out/lib/ghc-${version}"
     ''
