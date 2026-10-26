From: "Alexander Bliskovsky" <alexander.bliskovsky@agilebits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Compile Rust 1.99 with LLVM 23
Date: Mon, 26 Oct 2026 23:59:23 +0000
Message-ID: <579446.patch.c26482df050b@nixpkgs.nixlore.dev>
In-Reply-To: <579446@nixpkgs.nixlore.dev>
References: <579446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579446/commits/c26482df050bcd1349425f9f642a3719f7bacb0d
X-GitHub-Login: jxcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 1.99 upstream is compiled with LLVM 23. When we compile rustc
in nix, the LLVM version used needs to match the version used upstream.

In this specific case, LLVM changed its profiling output in version 23,
so trying to use the profiling features of rustc compiled with an older
version would emit segfaults [0].

0: https://hydra.nixos.org/build/350182570/step/4/log
Assisted-By: Claude Code (Claude Opus 5.5)
---
 pkgs/development/compilers/rust/1_99.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_99.nix b/pkgs/development/compilers/rust/1_99.nix
index 175012dbdfe4..8b8a6a5b4886 100644
--- a/pkgs/development/compilers/rust/1_99.nix
+++ b/pkgs/development/compilers/rust/1_99.nix
@@ -25,7 +25,7 @@
   pkgsTargetTarget,
   makeRustPlatform,
   wrapRustcWith,
-  llvmPackages,
+  llvmPackages_23,
   llvm,
   cargo-auditable,
   wrapCCWith,
@@ -35,7 +35,7 @@
 let
   llvmSharedFor =
     pkgSet:
-    pkgSet.llvmPackages.libllvm.override (
+    pkgSet.llvmPackages_23.libllvm.override (
       {
         enableSharedLibraries = true;
       }
@@ -43,7 +43,7 @@ let
         # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
         stdenv = pkgSet.stdenv.override {
           allowedRequisites = null;
-          cc = pkgSet.pkgsBuildHost.llvmPackages.clangUseLLVM;
+          cc = pkgSet.pkgsBuildHost.llvmPackages_23.clangUseLLVM;
         };
       }
     );
@@ -57,7 +57,8 @@ import ./default.nix
     llvmSharedForHost = llvmSharedFor pkgsBuildHost;
     llvmSharedForTarget = llvmSharedFor pkgsBuildTarget;
 
-    inherit llvmPackages cargo-auditable;
+    llvmPackages = llvmPackages_23;
+    inherit cargo-auditable;
 
     # For use at runtime
     llvmShared = llvmSharedFor pkgsHostTarget;
@@ -93,7 +94,7 @@ import ./default.nix
 
   (
     removeAttrs args [
-      "llvmPackages"
+      "llvmPackages_23"
       "llvm"
       "wrapCCWith"
       "overrideCC"
