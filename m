From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] gcc: improve rust support
Date: Mon, 06 Apr 2026 22:46:53 +0000
Message-ID: <507407.patch.eff4c9c3471b@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407/commits/eff4c9c3471b305ef85428552206f1db55facb6b
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add gccrs wrappers, organise, and add missing configuration based on
gccgo. Also verify gcc version when `langRust` is true.
---
 pkgs/build-support/cc-wrapper/default.nix                | 4 ++++
 pkgs/development/compilers/gcc/default.nix               | 8 ++++++--
 pkgs/development/compilers/gcc/ng/common/gcc/default.nix | 3 +++
 3 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index fd857d0c152d..c832643ba422 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -583,6 +583,10 @@ stdenvNoCC.mkDerivation {
   + optionalString cc.langGo or false ''
     wrap ${targetPrefix}gccgo $wrapper $ccPath/${targetPrefix}gccgo
     wrap ${targetPrefix}go ${./go-wrapper.sh} $ccPath/${targetPrefix}go
+  ''
+
+  + optionalString cc.langRust or false ''
+    wrap ${targetPrefix}gccrs $wrapper $ccPath/${targetPrefix}gccrs
   '';
 
   strictDeps = true;
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 615cd2b3b19a..1544a3e0e3cd 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -12,11 +12,10 @@
   langObjC ? stdenv.targetPlatform.isDarwin,
   langObjCpp ? stdenv.targetPlatform.isDarwin,
   langGo ? false,
+  langRust ? false,
   reproducibleBuild ? true,
   profiledCompiler ? false,
   langJit ? false,
-  langRust ? false,
-  cargo,
   staticCompiler ? false,
   enableShared ? stdenv.targetPlatform.hasSharedLibraries,
   enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,
@@ -60,6 +59,7 @@
   majorMinorVersion,
   apple-sdk,
   darwin,
+  cargo,
 }:
 
 let
@@ -193,6 +193,9 @@ assert stdenv.buildPlatform.isDarwin -> gnused != null;
 assert langGo -> langCC;
 assert langAda -> gnat-bootstrap != null;
 
+# Rust support requires libstdc++
+assert langRust -> atLeast14 && langCC;
+
 # threadsCross is just for MinGW
 assert threadsCross != { } -> stdenv.targetPlatform.isWindows;
 
@@ -390,6 +393,7 @@ pipe
           langAda
           langFortran
           langGo
+          langRust
           version
           ;
         isGNU = true;
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 1c7a57d9a6cc..05817490a405 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -14,6 +14,7 @@
   langJava ? false,
   langObjC ? stdenv.targetPlatform.isDarwin,
   langObjCpp ? stdenv.targetPlatform.isDarwin,
+  langRust ? false,
   langJit ? false,
   enablePlugin ? lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform,
   runCommand,
@@ -210,6 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
           ++ lib.optional langGo "go"
           ++ lib.optional langObjC "objc"
           ++ lib.optional langObjCpp "obj-c++"
+          ++ lib.optional langRust "rust"
           ++ lib.optional langJit "jit"
         )
       )
@@ -251,6 +253,7 @@ stdenv.mkDerivation (finalAttrs: {
       langAda
       langFortran
       langGo
+      langRust
       ;
     isGNU = true;
   };
