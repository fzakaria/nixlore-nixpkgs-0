From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] htslib: 1.22 -> 1.24
Date: Sun, 25 Oct 2026 21:18:53 +0000
Message-ID: <578983.patch.4bdcb61bdb79@nixpkgs.nixlore.dev>
In-Reply-To: <578983@nixpkgs.nixlore.dev>
References: <578983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578983/commits/4bdcb61bdb791921ddeaef855f20834c573d8ddb
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the now-upstreamed patch and move perl to nativeCheckInputs.
Add nix-update-script passthru and a changelog.

Skip the ref-cache test on Darwin: it starts loopback HTTP servers
which fail under the Darwin sandbox even with __darwinAllowLocalNetworking;
clearing REF_CACHE_TEST_OPTS skips exactly that test.

https://github.com/samtools/htslib/releases/tag/1.24

Co-authored-by: 2kybe3 <kybe@kybe.xyz>
Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
Assisted-by: opencode:qwen3.8-flash
---
 pkgs/by-name/ht/htslib/package.nix | 31 +++++++++++++++---------------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ht/htslib/package.nix b/pkgs/by-name/ht/htslib/package.nix
index 6ae98233d988..9422291194ba 100644
--- a/pkgs/by-name/ht/htslib/package.nix
+++ b/pkgs/by-name/ht/htslib/package.nix
@@ -2,34 +2,24 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   zlib,
   bzip2,
   xz,
   curl,
   libdeflate,
   perl,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "htslib";
-  version = "1.22";
+  version = "1.24";
 
   src = fetchurl {
     url = "https://github.com/samtools/htslib/releases/download/${finalAttrs.version}/htslib-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-YlDB3yl9tHdRbmCsjfRe11plLR8lsPN/EvWxcmnq/ek=";
+    hash = "sha256-KKjeGROBx6l6NWdc6sdvoeqV57Z41qLp1gCnh05Ad94=";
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
@@ -38,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     libdeflate
   ];
 
+  nativeCheckInputs = [ perl ];
+
   configureFlags =
     if !stdenv.hostPlatform.isStatic then
       [ "--enable-libcurl" ] # optional but strongly recommended
@@ -58,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -d $out/lib
     install -d $out/include/htslib
     install -D libhts.a $out/lib
-    install  -m644 htslib/*h $out/include/htslib
+    install -m644 htslib/*h $out/include/htslib
     install -D bgzip htsfile tabix $out/bin
   '';
 
@@ -68,12 +60,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # The ref-cache test starts loopback HTTP servers, which fail in the Darwin
+    # sandbox. Skip only that test.
+    "REF_CACHE_TEST_OPTS="
+  ];
+
   doCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "C library for reading/writing high-throughput sequencing data";
     license = lib.licenses.mit;
-    homepage = "http://www.htslib.org/";
+    homepage = "https://www.htslib.org/";
+    changelog = "https://github.com/samtools/htslib/releases/tag/${finalAttrs.version}";
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.mimame ];
   };
