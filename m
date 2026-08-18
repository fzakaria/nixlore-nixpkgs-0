From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] creduce: llvmPackages_18 -> llvmPackages_21
Date: Tue, 18 Aug 2026 03:42:56 +0000
Message-ID: <553792.patch.ec7a18f5f3ce@nixpkgs.nixlore.dev>
In-Reply-To: <553792@nixpkgs.nixlore.dev>
References: <553792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553792/commits/ec7a18f5f3ce3e30bf37e83cc4b1d7c279fef3a1
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

llvm 18 is quite old, and as we understand it, possibly slated for
removal in the 26.11 cycle. creduce only supports a maximum of llvm 18
upstream, but with some open prs (which debian has fixed up a bit),
adding llvm 21 support is relatively straightforward. accordingly, we
fetch the relevant patches from debian to be able to upgrade to a modern
llvm version.
---
 pkgs/by-name/cr/creduce/package.nix | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/creduce/package.nix b/pkgs/by-name/cr/creduce/package.nix
index 03f135937da5..6062494e0295 100644
--- a/pkgs/by-name/cr/creduce/package.nix
+++ b/pkgs/by-name/cr/creduce/package.nix
@@ -2,16 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   makeWrapper,
-  llvmPackages_18,
+  llvmPackages_21,
   flex,
   zlib,
   perlPackages,
   util-linux,
 }:
 let
-  llvmPackages = llvmPackages_18;
+  llvmPackages = llvmPackages_21;
 in
 
 stdenv.mkDerivation {
@@ -28,6 +29,25 @@ stdenv.mkDerivation {
   patches = [
     # https://github.com/csmith-project/creduce/pull/290
     ./fix-gcc15.patch
+
+    # support for recent llvm versions, fetched from debian which applies fixes to
+    # several open PRs.
+    # https://salsa.debian.org/toolchain-team/creduce/-/commit/86e45dd83b7e8e88d9e5398ff8556883c1679629
+    (fetchpatch {
+      name = "llvm-19-support.patch";
+      url = "https://salsa.debian.org/toolchain-team/creduce/-/raw/86e45dd83b7e8e88d9e5398ff8556883c1679629/debian/patches/llvm-19-fixes.diff";
+      hash = "sha256-uYjZfCJ4csnq20OHVYB7m+qboaeJkLmZm4LlsX5+hvA=";
+    })
+    (fetchpatch {
+      name = "llvm-20-support.patch";
+      url = "https://salsa.debian.org/toolchain-team/creduce/-/raw/86e45dd83b7e8e88d9e5398ff8556883c1679629/debian/patches/287.diff";
+      hash = "sha256-xl9hTCgp37fRqhiYC7T/XuZkpZ3C55IZ6dSPmM81UCg=";
+    })
+    (fetchpatch {
+      name = "llvm-21-support.patch";
+      url = "https://salsa.debian.org/toolchain-team/creduce/-/raw/86e45dd83b7e8e88d9e5398ff8556883c1679629/debian/patches/289.diff";
+      hash = "sha256-DSnAAxGreVGZohrWalY0/1JMo7CL8+QrMfm2tXHn2oE=";
+    })
   ];
 
   postPatch = ''
