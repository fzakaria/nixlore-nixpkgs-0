From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc_1_98: use llvmPackages_22
Date: Mon, 02 Nov 2026 13:12:57 +0000
Message-ID: <582229.patch.6787b0ed0b71@nixpkgs.nixlore.dev>
In-Reply-To: <582229@nixpkgs.nixlore.dev>
References: <582229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582229/commits/6787b0ed0b71d37ca74a81afad1571441d784830
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See item number 2 at the top of the file, and
https://github.com/rust-lang/rust/blob/1.98.1/.gitmodules#L28.

Fixes cargo-binstall 1.26.1, which failed to compile its `adler32furious`
dependency because of the following error (caused by the LLVM version mismatch):

```
intrinsic signature mismatch for `llvm.x86.avx512.vpdpbusd.256`:
expected signature `<8 x i32> (<8 x i32>, <8 x i32>, <8 x i32>)`,
found `<8 x i32> (<8 x i32>, <32 x i8>, <32 x i8>)`
```

(cherry picked from commit aa0cf492b8fbf63b2bfb5ad0fbe070c5a85ba1fb)
---
 pkgs/development/compilers/rust/1_98.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_98.nix b/pkgs/development/compilers/rust/1_98.nix
index 66fd5d234524..9f98311a6fb8 100644
--- a/pkgs/development/compilers/rust/1_98.nix
+++ b/pkgs/development/compilers/rust/1_98.nix
@@ -25,7 +25,7 @@
   pkgsTargetTarget,
   makeRustPlatform,
   wrapRustcWith,
-  llvmPackages,
+  llvmPackages_22,
   llvm,
   cargo-auditable,
   wrapCCWith,
@@ -35,7 +35,7 @@
 let
   llvmSharedFor =
     pkgSet:
-    pkgSet.llvmPackages.libllvm.override (
+    pkgSet.llvmPackages_22.libllvm.override (
       {
         enableSharedLibraries = true;
       }
@@ -43,7 +43,7 @@ let
         # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
         stdenv = pkgSet.stdenv.override {
           allowedRequisites = null;
-          cc = pkgSet.pkgsBuildHost.llvmPackages.clangUseLLVM;
+          cc = pkgSet.pkgsBuildHost.llvmPackages_22.clangUseLLVM;
         };
       }
     );
@@ -56,8 +56,9 @@ import ./default.nix
     llvmSharedForBuild = llvmSharedFor pkgsBuildBuild;
     llvmSharedForHost = llvmSharedFor pkgsBuildHost;
     llvmSharedForTarget = llvmSharedFor pkgsBuildTarget;
+    llvmPackages = llvmPackages_22;
 
-    inherit llvmPackages cargo-auditable;
+    inherit cargo-auditable;
 
     # For use at runtime
     llvmShared = llvmSharedFor pkgsHostTarget;
@@ -93,7 +94,7 @@ import ./default.nix
 
   (
     removeAttrs args [
-      "llvmPackages"
+      "llvmPackages_22"
       "llvm"
       "wrapCCWith"
       "overrideCC"
