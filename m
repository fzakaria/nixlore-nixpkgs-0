From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: provide cross-compilers in buildGoModule instead of Go
Date: Sat, 19 Sep 2026 23:01:24 +0000
Message-ID: <565065.patch.631a590dd1e4@nixpkgs.nixlore.dev>
In-Reply-To: <565065@nixpkgs.nixlore.dev>
References: <565065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565065/commits/631a590dd1e40ef8a5da24d92d6a572b23564af2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that the host's Go toolchain can be used to cross-compile
without needing to rebuild it per-platform.
---
 pkgs/build-support/go/module.nix       | 13 +++-
 pkgs/development/compilers/go/1.26.nix | 83 +++++++++-----------------
 2 files changed, 41 insertions(+), 55 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 692f9e81497b..831ef5e23f0f 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -4,6 +4,8 @@
   gitMinimal,
   lib,
   stdenv,
+  pkgsBuildTarget,
+  targetPackages,
 }:
 
 lib.extendMkDerivation {
@@ -68,6 +70,9 @@ lib.extendMkDerivation {
 
       ...
     }@args:
+    let
+      targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
+    in
     {
       inherit
         modRoot
@@ -217,7 +222,7 @@ lib.extendMkDerivation {
       nativeBuildInputs = [ go ] ++ nativeBuildInputs;
 
       env = args.env or { } // {
-        inherit (go) GOOS GOARCH;
+        inherit (stdenv.targetPlatform.go) GOOS GOARCH GOARM;
 
         GO111MODULE = "on";
         GOTOOLCHAIN = "local";
@@ -394,6 +399,12 @@ lib.extendMkDerivation {
           runHook postInstall
         '';
 
+      # TODO: Does this need to go somewhere else?
+      depsBuildTarget = lib.optional (stdenv.hostPlatform != stdenv.targetPlatform) targetCC;
+
+      #      Commented out because threads.package doesn't exist?
+      #      depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads.package;
+
       strictDeps = true;
 
       inherit allowGoReference;
diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index ccb5b67f17af..e4dc8a5b8c96 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -7,8 +7,6 @@
   iana-etc,
   mailcap,
   buildPackages,
-  pkgsBuildTarget,
-  targetPackages,
   # for testing
   buildGo126Module,
   callPackage,
@@ -17,11 +15,7 @@
 let
   goBootstrap = buildPackages.callPackage ./bootstrap124.nix { };
 
-  # We need a target compiler which is still runnable at build time,
-  # to handle the cross-building case where build != host == target
-  targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
-
-  isCross = stdenv.buildPlatform != stdenv.targetPlatform;
+  isCross = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
@@ -38,10 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.libc.out ]
     ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];
 
-  depsBuildTarget = lib.optional isCross targetCC;
-
-  depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads.package;
-
   postPatch = ''
     patchShebangs .
   '';
@@ -66,7 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   env = {
-    inherit (stdenv.targetPlatform.go) GOOS GOARCH GOARM;
+    # These control the architectures we're building for in make.bash
+    inherit (stdenv.hostPlatform.go) GOOS GOARCH GOARM;
+
     # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
     # Go will nevertheless build a for host system that we will copy over in
     # the install phase.
@@ -92,10 +84,20 @@ stdenv.mkDerivation (finalAttrs: {
     GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";
   }
   // lib.optionalAttrs isCross {
+    # "Command line to run to compile C code for GOHOSTARCH."
+    CC = "${buildPackages.stdenv.cc}/bin/cc";
+
     # {CC,CXX}_FOR_TARGET must be only set for cross compilation case as go expect those
     # to be different from CC/CXX
-    CC_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}cc";
-    CXX_FOR_TARGET = "${targetCC}/bin/${targetCC.targetPrefix}c++";
+    CC_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+    CXX_FOR_TARGET = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
+
+    # Prefer external linker for cross when CGO is supported, since
+    # we haven't taught go's internal linker to pick the correct ELF
+    # interpreter for cross
+    # When CGO is not supported we rely on static binaries being built
+    # since they don't need an ELF interpreter
+    GO_EXTLINK_ENABLED = finalAttrs.env.CGO_ENABLED;
   };
 
   buildPhase = ''
@@ -107,17 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     export PATH=$(pwd)/bin:$PATH
 
-    ${lib.optionalString isCross ''
-      # Independent from host/target, CC should produce code for the building system.
-      # We only set it when cross-compiling.
-      export CC=${buildPackages.stdenv.cc}/bin/cc
-      # Prefer external linker for cross when CGO is supported, since
-      # we haven't taught go's internal linker to pick the correct ELF
-      # interpreter for cross
-      # When CGO is not supported we rely on static binaries being built
-      # since they don't need an ELF interpreter
-      export GO_EXTLINK_ENABLED=${toString finalAttrs.env.CGO_ENABLED}
-    ''}
+
     ulimit -a
 
     pushd src
@@ -131,37 +123,20 @@ stdenv.mkDerivation (finalAttrs: {
     # since it is not used for anything we can deleted as well.
     rm src/regexp/syntax/make_perl_groups.pl
   ''
-  + (
-    if (stdenv.buildPlatform.system != stdenv.hostPlatform.system) then
-      ''
-        mv bin/*_*/* bin
-        rmdir bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH} pkg/tool/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH}
-          ''
-        }
+  + (lib.optionalString (isCross) ''
+    mv bin/*_*/* bin
+    rmdir bin/*_*
+    ${lib.optionalString
+      (
+        !(
+          finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
+        )
+      )
       ''
-    else
-      lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system) ''
-        rm -rf bin/*_*
-        ${lib.optionalString
-          (
-            !(
-              finalAttrs.env.GOHOSTARCH == finalAttrs.env.GOARCH && finalAttrs.env.GOOS == finalAttrs.env.GOHOSTOS
-            )
-          )
-          ''
-            rm -rf pkg/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH} pkg/tool/${finalAttrs.env.GOOS}_${finalAttrs.env.GOARCH}
-          ''
-        }
+        rm -rf pkg/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH} pkg/tool/${finalAttrs.env.GOHOSTOS}_${finalAttrs.env.GOHOSTARCH}
       ''
-  );
+    }
+  '');
 
   installPhase = ''
     runHook preInstall
