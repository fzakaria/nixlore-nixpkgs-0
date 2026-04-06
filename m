From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] gcc: Add cobol language support
Date: Mon, 06 Apr 2026 22:46:55 +0000
Message-ID: <507407.patch.79bfeaf4e2df@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407/commits/79bfeaf4e2dfbd29c4f107dca2e0d8efb3411842
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on gccgo and gccrs work
---
 pkgs/build-support/cc-wrapper/default.nix                 | 4 ++++
 pkgs/development/compilers/gcc/common/configure-flags.nix | 2 ++
 pkgs/development/compilers/gcc/default.nix                | 8 +++++++-
 pkgs/development/compilers/gcc/ng/common/gcc/default.nix  | 3 +++
 4 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index c832643ba422..a75206a977d0 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -587,6 +587,10 @@ stdenvNoCC.mkDerivation {
 
   + optionalString cc.langRust or false ''
     wrap ${targetPrefix}gccrs $wrapper $ccPath/${targetPrefix}gccrs
+  ''
+
+  + optionalString cc.langCobol or false ''
+    wrap ${targetPrefix}gcobol $wrapper $ccPath/${targetPrefix}gcobol
   '';
 
   strictDeps = true;
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 66099c229743..20a9a402440e 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -32,6 +32,7 @@
   langObjCpp,
   langJit,
   langRust ? false,
+  langCobol ? false,
   hostIsTarget,
   disableBootstrap ? (!hostIsTarget),
 }:
@@ -214,6 +215,7 @@ let
           ]
           ++ lib.optional langJit "jit"
           ++ lib.optional langRust "rust"
+          ++ lib.optional langCobol "cobol"
         )
       }"
     ]
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 1544a3e0e3cd..c8571184c517 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -13,6 +13,7 @@
   langObjCpp ? stdenv.targetPlatform.isDarwin,
   langGo ? false,
   langRust ? false,
+  langCobol ? false,
   reproducibleBuild ? true,
   profiledCompiler ? false,
   langJit ? false,
@@ -82,6 +83,8 @@ let
   version = gccVersions.fromMajorMinor majorMinorVersion;
 
   majorVersion = versions.major version;
+  atLeast14 = lib.versionAtLeast version "14";
+  atLeast15 = lib.versionAtLeast version "15";
   is13 = majorVersion == "13";
 
   # releases have a form: MAJOR.MINOR.MICRO, like 14.2.1
@@ -152,6 +155,7 @@ let
       langAda
       langC
       langCC
+      langCobol
       langFortran
       langGo
       langJit
@@ -193,8 +197,9 @@ assert stdenv.buildPlatform.isDarwin -> gnused != null;
 assert langGo -> langCC;
 assert langAda -> gnat-bootstrap != null;
 
-# Rust support requires libstdc++
+# Rust and Cobol support requires libstdc++
 assert langRust -> atLeast14 && langCC;
+assert langCobol -> atLeast15 && langCC;
 
 # threadsCross is just for MinGW
 assert threadsCross != { } -> stdenv.targetPlatform.isWindows;
@@ -394,6 +399,7 @@ pipe
           langFortran
           langGo
           langRust
+          langCobol
           version
           ;
         isGNU = true;
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 05817490a405..6e3053f414a5 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -15,6 +15,7 @@
   langObjC ? stdenv.targetPlatform.isDarwin,
   langObjCpp ? stdenv.targetPlatform.isDarwin,
   langRust ? false,
+  langCobol ? false,
   langJit ? false,
   enablePlugin ? lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform,
   runCommand,
@@ -212,6 +213,7 @@ stdenv.mkDerivation (finalAttrs: {
           ++ lib.optional langObjC "objc"
           ++ lib.optional langObjCpp "obj-c++"
           ++ lib.optional langRust "rust"
+          ++ lib.optional langCobol "cobol"
           ++ lib.optional langJit "jit"
         )
       )
@@ -254,6 +256,7 @@ stdenv.mkDerivation (finalAttrs: {
       langFortran
       langGo
       langRust
+      langCobol
       ;
     isGNU = true;
   };
