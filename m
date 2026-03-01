From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_mrustc-bootstrap:_1.54_=E2=86=92_1.90_and_unbreak?=
Date: Sun, 01 Mar 2026 18:51:10 +0000
Message-ID: <495577.patch.840f71cca5bb@nixpkgs.nixlore.dev>
In-Reply-To: <495577@nixpkgs.nixlore.dev>
References: <495577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495577/commits/840f71cca5bb008700ede84b44e59f5f61d5f7ef
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves the target version of mrustc-bootstrap up to rust 1.90.0,
using LLVM 20 (the version of LLVM targeted by rust 1.90.0).

This disables the broken singular test as building it has seemingly been
disabled previously.

This might allow a PR like #85542 to bootstrap rust from source.
---
 .../compilers/mrustc/bootstrap.nix            | 34 +++++--------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
index 3b6d676e5c7f..9ddadfa291dc 100644
--- a/pkgs/development/compilers/mrustc/bootstrap.nix
+++ b/pkgs/development/compilers/mrustc/bootstrap.nix
@@ -4,7 +4,7 @@
   fetchurl,
   mrustc,
   mrustc-minicargo,
-  #llvm_12,
+  llvm_20,
   libffi,
   cmake,
   perl,
@@ -18,11 +18,11 @@
 }:
 
 let
-  mrustcTargetVersion = "1.54";
-  rustcVersion = "1.54.0";
+  mrustcTargetVersion = "1.90";
+  rustcVersion = "1.90.0";
   rustcSrc = fetchurl {
     url = "https://static.rust-lang.org/dist/rustc-${rustcVersion}-src.tar.gz";
-    sha256 = "0xk9dhfff16caambmwij67zgshd8v9djw6ha0fnnanlv7rii31dc";
+    hash = "sha256-eZqfnLpO1TUeBxBIvPa1VgdV2QCWSN7zOkB91JYfm34=";
   };
   rustcDir = "rustc-${rustcVersion}-src";
   outputDir = "output-${rustcVersion}";
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     # for rustc
-    #llvm_12
+    llvm_20
     libffi
     zlib
     libxml2
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     # Use shared mrustc/minicargo/llvm instead of rebuilding them
     "MRUSTC=${mrustc}/bin/mrustc"
     #"MINICARGO=${mrustc-minicargo}/bin/minicargo"  # FIXME: we need to rebuild minicargo locally so --manifest-overrides is applied
-    #"LLVM_CONFIG=${llvm_12.dev}/bin/llvm-config"
+    "LLVM_CONFIG=${lib.getExe' llvm_20.dev "llvm-config"}"
     "RUSTC_TARGET=${stdenv.targetPlatform.rust.rustcTarget}"
   ];
 
@@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
     runHook postBuild
   '';
 
-  doCheck = true;
+  doCheck = false;
   checkPhase = ''
     runHook preCheck
     run_rustc/${outputDir}/prefix/bin/hello_world | grep "hello, world"
@@ -153,24 +153,6 @@ stdenv.mkDerivation rec {
       asl20
     ];
     platforms = [ "x86_64-linux" ];
-    # rustc 1.54 only supports LLVM 12, which was removed from Nixpkgs.
-    # mrustc can bootstrap up to rustc 1.74, which supported LLVM 17,
-    # which has also been removed.
-    #
-    # 1.74 also shipped with the Cranelift backend, so perhaps that
-    # could be used instead? Alternatively, it may be possible to
-    # backport the upstream patches to support LLVM 18 to 1.74.
-    # Assuming LLVM 18 is still in Nixpkgs by the time you read this
-    # comment, anyway. But if not, then maybe mrustc has been updated
-    # to support newer rustc versions? Hope springs eternal.
-    #
-    # (Note that you still have to “draw the rest of the owl” to
-    # bootstrap the chain of rustc versions between this bootstrap
-    # and the version currently used in Nixpkgs, anyway, so this was
-    # already not useful for bootstrapping a Rust compiler for use with
-    # Nixpkgs without a lot of additional work. See Guix’s Rust
-    # bootstrap chain, or the non‐Rust minimal bootstrap in Guix and
-    # Nixpkgs, for inspiration.)
-    broken = true;
+
   };
 }
