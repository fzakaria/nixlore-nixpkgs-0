From: "Guilherme Fontes" <48162143+gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust_1_97: build against LLVM 22
Date: Wed, 22 Jul 2026 10:04:21 +0000
Message-ID: <544495.patch.051c479d9ace@nixpkgs.nixlore.dev>
In-Reply-To: <544495@nixpkgs.nixlore.dev>
References: <544495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544495/commits/051c479d9ace68d1e0546ffade55670a81358ade
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 1.97 is built and tested upstream against LLVM 22 (its
src/llvm-project submodule pins the rustc/22.1 branch), and 1_97.nix's
own header says the build LLVM should match rust upstream. nixpkgs was
building it against the default llvmPackages (LLVM 21.1.8), one major
version behind.

Rust codegen since 1.96 emits llvm.experimental.vector.partial.reduce.add,
which the X86 backend lowers to AVX512-VNNI intrinsics (e.g.
llvm.x86.avx512.vpdpwssd.512). LLVM 22 lowers these; LLVM 21 fails
instruction selection on baseline x86-64:

  rustc-LLVM ERROR: Cannot select: intrinsic %llvm.x86.avx512.vpdpwssd.512

reproducible by compiling e.g. surrealdb's diskann-vector dependency at
opt-level 3. nixpkgs already carries rustc.llvm.version < 22 workarounds
(e.g. vectorchord, mistral-rs). Pinning rust to llvmPackages_22 mirrors
the pre-deb4234fc197 versioned-pin idiom and matches upstream; drop it
once the default llvmPackages reaches 22.

Assisted-by: Claude Code (claude-opus-4-8)
---
 pkgs/development/compilers/rust/1_97.nix | 24 +++++++++++++++++-------
 pkgs/top-level/all-packages.nix          |  4 +++-
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/rust/1_97.nix b/pkgs/development/compilers/rust/1_97.nix
index 6e5d5f81c8d3..a5c717e356b8 100644
--- a/pkgs/development/compilers/rust/1_97.nix
+++ b/pkgs/development/compilers/rust/1_97.nix
@@ -25,17 +25,26 @@
   pkgsTargetTarget,
   makeRustPlatform,
   wrapRustcWith,
-  llvmPackages,
-  llvm,
+  llvmPackages_22,
+  llvm_22,
   cargo-auditable,
   wrapCCWith,
   overrideCC,
   fetchpatch,
 }@args:
 let
+  # Rust 1.97 upstream is built and tested against LLVM 22 (its
+  # src/llvm-project submodule pins the rustc/22.1 branch; see the policy
+  # note at the top of this file about matching upstream's LLVM). The
+  # default llvmPackages (21) is too old: rustc codegen since 1.96 emits
+  # llvm.experimental.vector.partial.reduce.add, which the X86 backend
+  # lowers to AVX512-VNNI intrinsics (e.g. llvm.x86.avx512.vpdpwssd.512)
+  # that LLVM 21 fails to instruction-select on baseline x86-64
+  # ("Cannot select"); LLVM 22 lowers them correctly.
+  # Drop this pin once the default llvmPackages reaches 22.
   llvmSharedFor =
     pkgSet:
-    pkgSet.llvmPackages.libllvm.override (
+    pkgSet.llvmPackages_22.libllvm.override (
       {
         enableSharedLibraries = true;
       }
@@ -43,7 +52,7 @@ let
         # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
         stdenv = pkgSet.stdenv.override {
           allowedRequisites = null;
-          cc = pkgSet.pkgsBuildHost.llvmPackages.clangUseLLVM;
+          cc = pkgSet.pkgsBuildHost.llvmPackages_22.clangUseLLVM;
         };
       }
     );
@@ -57,7 +66,8 @@ import ./default.nix
     llvmSharedForHost = llvmSharedFor pkgsBuildHost;
     llvmSharedForTarget = llvmSharedFor pkgsBuildTarget;
 
-    inherit llvmPackages cargo-auditable;
+    inherit cargo-auditable;
+    llvmPackages = llvmPackages_22;
 
     # For use at runtime
     llvmShared = llvmSharedFor pkgsHostTarget;
@@ -93,8 +103,8 @@ import ./default.nix
 
   (
     removeAttrs args [
-      "llvmPackages"
-      "llvm"
+      "llvmPackages_22"
+      "llvm_22"
       "wrapCCWith"
       "overrideCC"
       "pkgsHostTarget"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a552d5bc492e..3aaaff7cc1db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4061,7 +4061,9 @@ with pkgs;
   wrapRustcWith = { rustc-unwrapped, ... }@args: callPackage ../build-support/rust/rustc-wrapper args;
   wrapRustc = rustc-unwrapped: wrapRustcWith { inherit rustc-unwrapped; };
 
-  rust_1_97 = callPackage ../development/compilers/rust/1_97.nix { };
+  rust_1_97 = callPackage ../development/compilers/rust/1_97.nix {
+    llvm_22 = llvmPackages_22.libllvm;
+  };
   rust = rust_1_97;
 
   mrustc = callPackage ../development/compilers/mrustc { };
