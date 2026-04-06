From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] gcc: add algol68 language support
Date: Mon, 06 Apr 2026 22:46:57 +0000
Message-ID: <507407.patch.89199ef69aa7@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407/commits/89199ef69aa759468c71d5d7e8b8091569439cd2
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/wiki/Algol68FrontEnd
---
 pkgs/build-support/cc-wrapper/default.nix                 | 4 ++++
 pkgs/development/compilers/gcc/common/configure-flags.nix | 2 ++
 pkgs/development/compilers/gcc/default.nix                | 7 ++++++-
 pkgs/development/compilers/gcc/ng/common/gcc/default.nix  | 3 +++
 4 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index a75206a977d0..9a7487b8a732 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -591,6 +591,10 @@ stdenvNoCC.mkDerivation {
 
   + optionalString cc.langCobol or false ''
     wrap ${targetPrefix}gcobol $wrapper $ccPath/${targetPrefix}gcobol
+  ''
+
+  + optionalString cc.langAlgol68 or false ''
+    wrap ${targetPrefix}ga68 $wrapper $ccPath/${targetPrefix}ga68
   '';
 
   strictDeps = true;
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index 20a9a402440e..f9bf234579d5 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -33,6 +33,7 @@
   langJit,
   langRust ? false,
   langCobol ? false,
+  langAlgol68 ? false,
   hostIsTarget,
   disableBootstrap ? (!hostIsTarget),
 }:
@@ -216,6 +217,7 @@ let
           ++ lib.optional langJit "jit"
           ++ lib.optional langRust "rust"
           ++ lib.optional langCobol "cobol"
+          ++ lib.optional langAlgol68 "algol68"
         )
       }"
     ]
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index c8571184c517..95256be197b3 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -14,6 +14,7 @@
   langGo ? false,
   langRust ? false,
   langCobol ? false,
+  langAlgol68 ? false,
   reproducibleBuild ? true,
   profiledCompiler ? false,
   langJit ? false,
@@ -85,6 +86,7 @@ let
   majorVersion = versions.major version;
   atLeast14 = lib.versionAtLeast version "14";
   atLeast15 = lib.versionAtLeast version "15";
+  atLeast16 = lib.versionAtLeast version "16";
   is13 = majorVersion == "13";
 
   # releases have a form: MAJOR.MINOR.MICRO, like 14.2.1
@@ -153,6 +155,7 @@ let
       gnused
       isl
       langAda
+      langAlgol68
       langC
       langCC
       langCobol
@@ -197,9 +200,10 @@ assert stdenv.buildPlatform.isDarwin -> gnused != null;
 assert langGo -> langCC;
 assert langAda -> gnat-bootstrap != null;
 
-# Rust and Cobol support requires libstdc++
+# Rust, Cobol and Algol68 support requires libstdc++
 assert langRust -> atLeast14 && langCC;
 assert langCobol -> atLeast15 && langCC;
+assert langAlgol68 -> atLeast16 && langCC;
 
 # threadsCross is just for MinGW
 assert threadsCross != { } -> stdenv.targetPlatform.isWindows;
@@ -400,6 +404,7 @@ pipe
           langGo
           langRust
           langCobol
+          langAlgol68
           version
           ;
         isGNU = true;
diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 6e3053f414a5..f4b145d4968d 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -16,6 +16,7 @@
   langObjCpp ? stdenv.targetPlatform.isDarwin,
   langRust ? false,
   langCobol ? false,
+  langAlgol68 ? false,
   langJit ? false,
   enablePlugin ? lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform,
   runCommand,
@@ -214,6 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
           ++ lib.optional langObjCpp "obj-c++"
           ++ lib.optional langRust "rust"
           ++ lib.optional langCobol "cobol"
+          ++ lib.optional langAlgol68 "algol68"
           ++ lib.optional langJit "jit"
         )
       )
@@ -257,6 +259,7 @@ stdenv.mkDerivation (finalAttrs: {
       langGo
       langRust
       langCobol
+      langAlgol68
       ;
     isGNU = true;
   };
