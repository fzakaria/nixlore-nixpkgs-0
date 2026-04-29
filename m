From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] htslib: 1.22 -> 1.23.1
Date: Wed, 29 Apr 2026 20:35:05 +0000
Message-ID: <514848.patch.b4d592efdf38@nixpkgs.nixlore.dev>
In-Reply-To: <514848@nixpkgs.nixlore.dev>
References: <514848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514848/commits/b4d592efdf389581ec8853562987ec1d58ec5aba
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/samtools/htslib/compare/1.22...1.23.1
Changelogs:
> https://github.com/samtools/htslib/releases/tag/1.23.1
> https://github.com/samtools/htslib/releases/tag/1.23
> https://github.com/samtools/htslib/releases/tag/1.22.2
> https://github.com/samtools/htslib/releases/tag/1.22.1
---
 pkgs/by-name/ht/htslib/package.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ht/htslib/package.nix b/pkgs/by-name/ht/htslib/package.nix
index fdb42b4f3c14..e04d8ef34580 100644
--- a/pkgs/by-name/ht/htslib/package.nix
+++ b/pkgs/by-name/ht/htslib/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   zlib,
   bzip2,
   xz,
@@ -13,23 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "htslib";
-  version = "1.22";
+  version = "1.23.1";
 
   src = fetchurl {
     url = "https://github.com/samtools/htslib/releases/download/${finalAttrs.version}/htslib-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-YlDB3yl9tHdRbmCsjfRe11plLR8lsPN/EvWxcmnq/ek=";
+    hash = "sha256-+KPzbv/uw48EPFOrHy2e1FBk8UIFxe+OPIFXY7kIA8Q=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/samtools/htslib/commit/31006e1c8edd02eb6321ed9be76b84fca5d20cb6.patch";
-      hash = "sha256-sbnkVmXIbs/Cn/msUUrJpJZCI2DHX5kpGSka2cccZIQ=";
-    })
-  ];
-
-  # perl is only used during the check phase.
-  nativeBuildInputs = [ perl ];
-
   buildInputs = [
     zlib
     bzip2
@@ -38,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     libdeflate
   ];
 
+  nativeCheckInputs = [ perl ];
+
   configureFlags =
     if !stdenv.hostPlatform.isStatic then
       [ "--enable-libcurl" ] # optional but strongly recommended
@@ -58,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -d $out/lib
     install -d $out/include/htslib
     install -D libhts.a $out/lib
-    install  -m644 htslib/*h $out/include/htslib
+    install -m644 htslib/*h $out/include/htslib
     install -D bgzip htsfile tabix $out/bin
   '';
 
@@ -68,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # Couldn't get two free ports
+  __darwinAllowLocalNetworking = true;
   doCheck = true;
 
   meta = {
