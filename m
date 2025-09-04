From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] mrustc-bootstrap: mark broken
Date: Thu, 04 Sep 2025 23:24:10 +0000
Message-ID: <440273.patch.b3aa91b9d9df@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273/commits/b3aa91b9d9df841aa0ee68ede13af10657550ece
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/mrustc/bootstrap.nix            | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
index c95687257749..51a772ad5f41 100644
--- a/pkgs/development/compilers/mrustc/bootstrap.nix
+++ b/pkgs/development/compilers/mrustc/bootstrap.nix
@@ -4,7 +4,7 @@
   fetchurl,
   mrustc,
   mrustc-minicargo,
-  llvm_12,
+  #llvm_12,
   libffi,
   cmake,
   perl,
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     # for rustc
-    llvm_12
+    #llvm_12
     libffi
     zlib
     libxml2
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     # Use shared mrustc/minicargo/llvm instead of rebuilding them
     "MRUSTC=${mrustc}/bin/mrustc"
     #"MINICARGO=${mrustc-minicargo}/bin/minicargo"  # FIXME: we need to rebuild minicargo locally so --manifest-overrides is applied
-    "LLVM_CONFIG=${llvm_12.dev}/bin/llvm-config"
+    #"LLVM_CONFIG=${llvm_12.dev}/bin/llvm-config"
     "RUSTC_TARGET=${stdenv.targetPlatform.rust.rustcTarget}"
   ];
 
@@ -153,5 +153,24 @@ stdenv.mkDerivation rec {
       asl20
     ];
     platforms = [ "x86_64-linux" ];
+    # rustc 1.54 only supports LLVM 12, which was removed from Nixpkgs.
+    # mrustc can bootstrap up to rustc 1.74, which supported LLVM 17,
+    # which has also been removed.
+    #
+    # 1.74 also shipped with the Cranelift backend, so perhaps that
+    # could be used instead? Alternatively, it may be possible to
+    # backport the upstream patches to support LLVM 18 to 1.74.
+    # Assuming LLVM 18 is still in Nixpkgs by the time you read this
+    # comment, anyway. But if not, then maybe mrustc has been updated
+    # to support newer rustc versions? Hope springs eternal.
+    #
+    # (Note that you still have to “draw the rest of the owl” to
+    # bootstrap the chain of rustc versions between this bootstrap
+    # and the version currently used in Nixpkgs, anyway, so this was
+    # already not useful for bootstrapping a Rust compiler for use with
+    # Nixpkgs without a lot of additional work. See Guix’s Rust
+    # bootstrap chain, or the non‐Rust minimal bootstrap in Guix and
+    # Nixpkgs, for inspiration.)
+    broken = true;
   };
 }
