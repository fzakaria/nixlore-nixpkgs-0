From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] haskell.compiler.ghcHEAD: 9.15.20250805 -> 9.15.20250811
Date: Thu, 31 Jul 2025 10:49:26 +0000
Message-ID: <429810.patch.e0268b1bc143@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/e0268b1bc1434918109884f6d321d0fddd700bad
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can now force terminfo to be built, making the
configuration-ghc-*.nix file for ghcHEAD free of conditionals. Of
course, certain packages won't exist on every platform, e.g. terminfo
won't be available when cross-compiling to Windows. In such situations,
however, depending on the package doesn't make sense anyways so having
it set to `null` should be fine.

Fix version number for the ghc specific configuration. We'll have to
create a new one upon release of GHC 9.14, but there aren't any
overrides beyond core packages in there anyways.
---
 .../compilers/ghc/common-hadrian.nix          | 12 ++--
 pkgs/development/compilers/ghc/head.nix       |  6 +-
 .../configuration-ghc-9.14.x.nix              | 61 -------------------
 .../configuration-ghc-9.16.x.nix              | 56 +++++++++++++++++
 4 files changed, 65 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
 create mode 100644 pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 05bfe260e7c0..5bb3e4b1ca2f 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -67,16 +67,16 @@
   enableShared ? with stdenv.targetPlatform; !isWindows && !useiOSPrebuilt && !isStatic && !isGhcjs,
 
   # Whether to build terminfo.
-  # FIXME(@sternenseemann): This actually doesn't influence what hadrian does,
-  # just what buildInputs etc. looks like. It would be best if we could actually
-  # tell it what to do like it was possible with make.
   enableTerminfo ?
     !(
       stdenv.targetPlatform.isWindows
       || stdenv.targetPlatform.isGhcjs
-      # terminfo can't be built for cross
-      || (stdenv.buildPlatform != stdenv.hostPlatform)
-      || (stdenv.hostPlatform != stdenv.targetPlatform)
+      # Before <https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13932>,
+      # we couldn't force hadrian to build terminfo for cross.
+      || (
+        lib.versionOlder version "9.15.20250808"
+        && (stdenv.buildPlatform != stdenv.hostPlatform || stdenv.hostPlatform != stdenv.targetPlatform)
+      )
     ),
 
   # Libdw.c only supports x86_64, i686 and s390x as of 2022-08-04
diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 0152f0c38c7d..2ea294a8b129 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.15.20250805";
-  rev = "c2a78cea95d2d6cdd26a1c42556aad1f368ee4bd";
-  sha256 = "1pan87xyi9572rbispsvsxvajsxxzg36i35m09mk6spc5qr7a3dy";
+  version = "9.15.20250811";
+  rev = "c8d76a2994b8620c54adc2069f4728135d6b5059";
+  sha256 = "001rf9z5a1v2xpm9qjzz2p966m5bxmqcnykq0xgb3qf40vi9rnh4";
 }
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
deleted file mode 100644
index 2e743b996f6c..000000000000
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ pkgs, haskellLib }:
-
-let
-  inherit (pkgs) lib;
-
-in
-
-self: super: {
-  llvmPackages = lib.dontRecurseIntoAttrs self.ghc.llvmPackages;
-
-  # Disable GHC core libraries
-  array = null;
-  base = null;
-  binary = null;
-  bytestring = null;
-  Cabal = null;
-  Cabal-syntax = null;
-  containers = null;
-  deepseq = null;
-  directory = null;
-  exceptions = null;
-  file-io = null;
-  filepath = null;
-  ghc-bignum = null;
-  ghc-boot = null;
-  ghc-boot-th = null;
-  ghc-compact = null;
-  ghc-experimental = null;
-  ghc-heap = null;
-  ghc-internal = null;
-  ghc-platform = null;
-  ghc-prim = null;
-  ghc-toolchain = null;
-  ghci = null;
-  haddock-api = null;
-  haddock-library = null;
-  haskeline = null;
-  hpc = null;
-  integer-gmp = null;
-  mtl = null;
-  os-string = null;
-  parsec = null;
-  pretty = null;
-  process = null;
-  rts = null;
-  semaphore-compat = null;
-  stm = null;
-  system-cxx-std-lib = null;
-  template-haskell = null;
-  # GHC only builds terminfo if it is a native compiler
-  terminfo =
-    if pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform then
-      null
-    else
-      haskellLib.doDistribute self.terminfo_0_4_1_7;
-  text = null;
-  time = null;
-  transformers = null;
-  unix = null;
-  xhtml = null;
-}
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
new file mode 100644
index 000000000000..4ecd36be765d
--- /dev/null
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.16.x.nix
@@ -0,0 +1,56 @@
+{ pkgs, haskellLib }:
+
+let
+  inherit (pkgs) lib;
+
+in
+
+self: super: {
+  llvmPackages = lib.dontRecurseIntoAttrs self.ghc.llvmPackages;
+
+  # Disable GHC core libraries
+  array = null;
+  base = null;
+  binary = null;
+  bytestring = null;
+  Cabal = null;
+  Cabal-syntax = null;
+  containers = null;
+  deepseq = null;
+  directory = null;
+  exceptions = null;
+  file-io = null;
+  filepath = null;
+  ghc-bignum = null;
+  ghc-boot = null;
+  ghc-boot-th = null;
+  ghc-compact = null;
+  ghc-experimental = null;
+  ghc-heap = null;
+  ghc-internal = null;
+  ghc-platform = null;
+  ghc-prim = null;
+  ghc-toolchain = null;
+  ghci = null;
+  haddock-api = null;
+  haddock-library = null;
+  haskeline = null;
+  hpc = null;
+  integer-gmp = null;
+  mtl = null;
+  os-string = null;
+  parsec = null;
+  pretty = null;
+  process = null;
+  rts = null;
+  semaphore-compat = null;
+  stm = null;
+  system-cxx-std-lib = null;
+  template-haskell = null;
+  terminfo = null;
+  text = null;
+  time = null;
+  transformers = null;
+  unix = null;
+  xhtml = null;
+}
