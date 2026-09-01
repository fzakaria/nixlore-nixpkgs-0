From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: enable shared libraries for GHC's wasm interpreter
Date: Tue, 01 Sep 2026 22:05:27 +0000
Message-ID: <558928.patch.c6f9e1252317@nixpkgs.nixlore.dev>
In-Reply-To: <558928@nixpkgs.nixlore.dev>
References: <558928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558928/commits/c6f9e1252317af6baead3836350a434c43e467fe
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable shared libraries for wasm Haskell packages and for GHC's wasm
interpreter. Prevent the static stdenv adapter from overriding the
Haskell builder's shared-library setting with conflicting Cabal flags.
---
 pkgs/development/compilers/ghc/common-hadrian.nix    | 7 +++++--
 pkgs/development/haskell-modules/generic-builder.nix | 9 +++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index b86feae10028..975ac4174024 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -64,8 +64,11 @@
   enableProfiledLibs ? !stdenv.hostPlatform.isRiscV64,
 
   # Whether to build dynamic libs for the standard library (on the target
-  # platform). Static libs are always built.
-  enableShared ? with stdenv.targetPlatform; !isWindows && !useiOSPrebuilt && !isStatic && !isGhcjs,
+  # platform). Static libs are always built. GHC's wasm target interpreter
+  # uses shared libraries.
+  enableShared ?
+    with stdenv.targetPlatform;
+    !isWindows && !useiOSPrebuilt && (!isStatic || isWasm) && !isGhcjs,
 
   # Whether to build terminfo.
   enableTerminfo ?
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 4d12e580a9c5..b277ce9774cd 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -124,10 +124,10 @@ in
   enableLibraryProfiling ? !stdenv.hostPlatform.isGhcjs,
   enableExecutableProfiling ? false,
   profilingDetail ? "exported-functions",
-  # TODO enable shared libs for cross-compiling
+  # TODO enable shared libs for non-wasm cross-compiling
   enableSharedExecutables ? false,
   enableSharedLibraries ?
-    !stdenv.hostPlatform.isStatic
+    (!stdenv.hostPlatform.isStatic || stdenv.hostPlatform.isWasm)
     && (ghc.enableShared or false)
     && !stdenv.hostPlatform.useAndroidPrebuilt, # TODO: figure out why /build leaks into RPATH
   enableDeadCodeElimination ? (!stdenv.hostPlatform.isDarwin), # TODO: use -dead_strip for darwin
@@ -1106,6 +1106,11 @@ lib.fix (
       // optionalAttrs (args ? mainProgram) { inherit mainProgram; };
 
     }
+    # The static stdenv adapter appends --enable-static and --disable-shared
+    # to configureFlags, overriding shared libraries requested above.
+    // optionalAttrs (stdenv.hostPlatform.isStatic && enableSharedLibraries) {
+      dontAddStaticConfigureFlags = true;
+    }
     // optionalAttrs (args ? sourceRoot) { inherit sourceRoot; }
     // optionalAttrs (args ? setSourceRoot) { inherit setSourceRoot; }
     // optionalAttrs (args ? preCompileBuildDriver) { inherit preCompileBuildDriver; }
