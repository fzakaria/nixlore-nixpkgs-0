From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tools: use the shipped man pages instead of pandoc
Date: Tue, 03 Nov 2026 12:35:01 +0000
Message-ID: <582668.patch.ee6682548b25@nixpkgs.nixlore.dev>
In-Reply-To: <582668@nixpkgs.nixlore.dev>
References: <582668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582668/commits/ee6682548b2592f9a1490d4860e8aac59c776b37
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release tarball already contains the man pages. Checking whether
pandoc can be built forces the whole Haskell package set.
---
 pkgs/by-name/tp/tpm2-tools/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/tp/tpm2-tools/package.nix b/pkgs/by-name/tp/tpm2-tools/package.nix
index a92a5c36bec1..b06e6481914c 100644
--- a/pkgs/by-name/tp/tpm2-tools/package.nix
+++ b/pkgs/by-name/tp/tpm2-tools/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   fetchurl,
   lib,
-  pandoc,
   pkg-config,
   makeWrapper,
   curl,
@@ -11,8 +10,6 @@
   libuuid,
   abrmdSupport ? true,
   tpm2-abrmd ? null,
-  buildPackages,
-  enableManpages ? buildPackages.pandoc.compiler.bootstrapAvailable,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,9 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     makeWrapper
-  ]
-  ++ lib.optionals enableManpages [
-    pandoc
   ];
   buildInputs = [
     curl
