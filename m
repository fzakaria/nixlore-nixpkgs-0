From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler: prevent hadrian from setting libffi/gmp flags in stage0
Date: Sat, 21 Mar 2026 16:30:14 +0000
Message-ID: <501983.patch.371b41adec9d@nixpkgs.nixlore.dev>
In-Reply-To: <501983@nixpkgs.nixlore.dev>
References: <501983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501983/commits/371b41adec9d68610910bbc3b36926929d2cd646
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/common-hadrian.nix          |  9 ++++++
 .../compilers/ghc/hadrian-headers-hack.patch  | 31 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/compilers/ghc/hadrian-headers-hack.patch

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 88d0f9882ba4..b473debadd72 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -325,6 +325,10 @@
         ./ghc-9.6-or-later-docs-sphinx-9.patch
       ]
 
+      ++ lib.optionals (stdenv.hostPlatform != stdenv.targetPlatform || stdenv.buildPlatform != stdenv.hostPlatform) [
+        ./hadrian-headers-hack.patch
+      ]
+
       ++ (import ./common-llvm-patches.nix { inherit lib version fetchpatch; });
 
     stdenv = stdenvNoCC;
@@ -770,6 +774,11 @@ stdenv.mkDerivation (
       buildCC
       # stage0 builds terminfo unconditionally, so we always need ncurses
       ncurses
+    ] ++ lib.optionals (!enableNativeBignum) [
+      gmp
+    ] ++ lib.optionals (libffi != null) [
+      # TODO(@AlexandreTunstall,@alexfmpe,@sternenseemann): revisit w.r.t. libffi handling in GHC >= 10
+      libffi
     ];
 
     # Prevent stage0 ghc from leaking into the final result. This was an issue
diff --git a/pkgs/development/compilers/ghc/hadrian-headers-hack.patch b/pkgs/development/compilers/ghc/hadrian-headers-hack.patch
new file mode 100644
index 000000000000..5e7961f33ae3
--- /dev/null
+++ b/pkgs/development/compilers/ghc/hadrian-headers-hack.patch
@@ -0,0 +1,31 @@
+diff --git a/hadrian/src/Settings/Packages.hs b/hadrian/src/Settings/Packages.hs
+index 5346545d93..c9bcf21a9f 100644
+--- a/hadrian/src/Settings/Packages.hs
++++ b/hadrian/src/Settings/Packages.hs
+@@ -150,7 +150,7 @@ packageArgs = do
+           -- the Stage1 libraries, as we already know that the bootstrap
+           -- compiler comes with the same versions as the one we are building.
+           --
+-            builder (Cabal Setup) ? cabalExtraDirs ffiIncludeDir ffiLibraryDir
++            notStage0 ? builder (Cabal Setup) ? cabalExtraDirs ffiIncludeDir ffiLibraryDir
+           , builder (Cabal Flags) ? ifM stage0
+               (andM [cross, bootCross] `cabalFlag` "internal-interpreter")
+               (arg "internal-interpreter")
+@@ -261,7 +261,7 @@ ghcBignumArgs = package ghcBignum ? do
+ 
+                        -- Ensure that the ghc-bignum package registration includes
+                        -- knowledge of the system gmp's library and include directories.
+-                     , notM (flag GmpInTree) ? cabalExtraDirs includesGmp librariesGmp
++                     , notStage0 ? notM (flag GmpInTree) ? cabalExtraDirs includesGmp librariesGmp
+                      ]
+                   ]
+                _ -> mempty
+@@ -424,7 +424,7 @@ rtsPackageArgs = package rts ? do
+               [ cabalExtraDirs libdwIncludeDir libdwLibraryDir
+               , cabalExtraDirs libnumaIncludeDir libnumaLibraryDir
+               , cabalExtraDirs libzstdIncludeDir libzstdLibraryDir
+-              , useSystemFfi ? cabalExtraDirs ffiIncludeDir ffiLibraryDir
++              , notStage0 ? useSystemFfi ? cabalExtraDirs ffiIncludeDir ffiLibraryDir
+               ]
+         , builder (Cc (FindCDependencies CDep)) ? cArgs
+         , builder (Cc (FindCDependencies  CxxDep)) ? cArgs
