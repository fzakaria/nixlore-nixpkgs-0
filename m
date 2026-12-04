From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghcHEAD: add an option to build a stage3 bindist
Date: Fri, 04 Dec 2026 06:45:59 +0000
Message-ID: <597366.patch.890eabfe0ffc@nixpkgs.nixlore.dev>
In-Reply-To: <597366@nixpkgs.nixlore.dev>
References: <597366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597366/commits/890eabfe0ffc4ba7a0c60f10c37c2024532874ec
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/ghc/common-hadrian.nix          | 37 +++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 4fcdf3f1e462..947499a75423 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -26,10 +26,12 @@
   coreutils,
   fetchurl,
   fetchgit,
+  nukeReferences,
   perl,
   python3,
   sphinx,
   xattr,
+  zstd,
   autoSignDarwinBinariesHook,
   bash,
   srcOnly,
@@ -378,6 +380,10 @@
   # option will force it to do an unregistered build when set to true.
   # See https://gitlab.haskell.org/ghc/ghc/-/wikis/building/unregisterised
   enableUnregisterised ? false,
+
+  # Whether to build a stage3 (cross-compiled native GHC) bindist
+  # in addition to the normal compiler
+  enableStage3 ? false,
 }:
 
 assert !enableNativeBignum -> gmp != null;
@@ -389,6 +395,10 @@ assert stdenv.buildPlatform == stdenv.hostPlatform || stdenv.hostPlatform == std
 assert lib.assertMsg (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
   "GHC >= 9.6 can't be cross-compiled. If you meant to build a GHC cross-compiler, use `buildPackages`.";
 
+assert
+  enableStage3
+  -> lib.versionAtLeast version "10.1.20261114" && stdenv.hostPlatform != stdenv.targetPlatform;
+
 let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
 
@@ -624,7 +634,7 @@ stdenv.mkDerivation (
       }"
     ''
     # Haddock and sphinx need a working locale
-    + lib.optionalString (enableDocs || hasHaddock) (
+    + lib.optionalString (enableDocs || enableStage3 || hasHaddock) (
       ''
         export LANG="en_US.UTF-8"
       ''
@@ -784,6 +794,10 @@ stdenv.mkDerivation (
     ]
     ++ lib.optionals enableDocs [
       sphinx
+    ]
+    ++ lib.optionals enableStage3 [
+      nukeReferences
+      zstd
     ];
 
     # For building runtime libs
@@ -834,7 +848,9 @@ stdenv.mkDerivation (
       echo "hadrianFlags: ''${hadrianFlags[@]}"
 
       # We need to go via the bindist for installing
-      hadrian "''${hadrianFlags[@]}" binary-dist-dir
+      hadrian "''${hadrianFlags[@]}" binary-dist-dir${
+        if enableStage3 then " binary-dist-dir-stage3" else ""
+      }
 
       runHook postBuild
     '';
@@ -856,7 +872,8 @@ stdenv.mkDerivation (
     outputs = [
       "out"
       "doc"
-    ];
+    ]
+    ++ lib.optional enableStage3 "stage3";
 
     # We need to configure the bindist *again* before installing
     # https://gitlab.haskell.org/ghc/ghc/-/issues/22058
@@ -920,6 +937,20 @@ stdenv.mkDerivation (
 
       # Install the bash completion file.
       install -Dm 644 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
+    ''
+    + lib.optionalString enableStage3 ''
+      pushd _build/bindist-stage3
+      dist=$(echo *)
+      pushd $dist
+      nuke-refs bin/*-${version} $(find lib -name '*.conf' -o -name '*.dyn_hi' -o -name '*.hi' -o -name '*.so')
+      find lib -name '*_debug.a' -delete
+      rm lib/package.conf.d/package.cache lib/targets/default.target
+      sed -i -e '1 s|.*|#!/bin/sh|' mk/*.sh
+      popd
+      mkdir $stage3
+      tar cf $stage3/$dist.tar $dist
+      zstd -19 -T0 --rm $stage3/$dist.tar
+      popd
     '';
 
     passthru = {
