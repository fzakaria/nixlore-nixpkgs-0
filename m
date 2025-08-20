From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcftools: switch from fetchurl to fetchFromGitHub
Date: Wed, 20 Aug 2025 20:49:56 +0000
Message-ID: <435392.patch.7d8ff0b4e6ea@nixpkgs.nixlore.dev>
In-Reply-To: <435392@nixpkgs.nixlore.dev>
References: <435392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435392/commits/7d8ff0b4e6eaa35d5d047306423a53567f9689fe
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcftools/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bc/bcftools/package.nix b/pkgs/by-name/bc/bcftools/package.nix
index 95ad717271fa..29d200a18e2f 100644
--- a/pkgs/by-name/bc/bcftools/package.nix
+++ b/pkgs/by-name/bc/bcftools/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  autoreconfHook,
   htslib,
   zlib,
   bzip2,
@@ -12,16 +13,19 @@
   bash,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bcftools";
   version = "1.22";
 
-  src = fetchurl {
-    url = "https://github.com/samtools/bcftools/releases/download/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-8queL2BbEgOn6cv7Cj63aJMiKX+MNLRdxSN/5X2YSJ8=";
+  src = fetchFromGitHub {
+    owner = "samtools";
+    repo = "bcftools";
+    tag = finalAttrs.version;
+    hash = "sha256-S+FuqjiOf38sAQKWYOixv/MlXGnuDmkx9z4Co/pk/eM=";
   };
 
   nativeBuildInputs = [
+    autoreconfHook
     perl
     python3
   ];
@@ -34,6 +38,10 @@ stdenv.mkDerivation rec {
     curl
   ];
 
+  nativeCheckInputs = [
+    htslib
+  ];
+
   strictDeps = true;
 
   makeFlags = [
@@ -59,4 +67,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = [ maintainers.mimame ];
   };
-}
+})
