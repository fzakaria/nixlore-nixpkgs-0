From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xmlsec: 1.3.7 -> 1.3.12
Date: Sun, 06 Sep 2026 15:48:18 +0000
Message-ID: <560583.patch.57a511fb32a3@nixpkgs.nixlore.dev>
In-Reply-To: <560583@nixpkgs.nixlore.dev>
References: <560583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560583/commits/57a511fb32a39f8d5a2cab7a48c95340a36b6f4c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://www.aleksey.com/xmlsec/news.html

also: drop support for gcrypt, which is considered a "legacy engine" by
upstream and was already broken. this was previously causing
passthru.tests to fail.
---
 pkgs/by-name/xm/xmlsec/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
index ad0723c6bb8b..3addd0afb5fc 100644
--- a/pkgs/by-name/xm/xmlsec/package.nix
+++ b/pkgs/by-name/xm/xmlsec/package.nix
@@ -1,12 +1,10 @@
 {
   stdenv,
   fetchurl,
-  fetchpatch,
   libxml2,
   gnutls,
   libxslt,
   pkg-config,
-  libgcrypt,
   libtool,
   openssl,
   nss,
@@ -16,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmlsec";
-  version = "1.3.7";
+  version = "1.3.12";
 
   __structuredAttrs = true;
 
@@ -27,17 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
       # for when the ${finalAttrs.version} gets older than the last two
       "https://www.aleksey.com/xmlsec/download/older-releases/xmlsec1-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-2C6TtpuKogWmFrYpF6JpMiv2Oj6q+zd1AU5hdSsgE+o=";
+    hash = "sha256-JARRma8S2T/l/bu/fjhugj5IQgcelDLiuQrBCLiJqSM=";
   };
 
   patches = [
     ./lt_dladdsearchdir.patch
     ./remove_bsd_base64_decode_flag.patch
-    (fetchpatch {
-      # xmlDoc.encoding is no longer const in libxml 2.15, so fetch the fix
-      url = "https://github.com/lsh123/xmlsec/commit/ef0e3b5cac04db13ce070b1e5bcad7dd7b0eb49b.patch?full_index=1";
-      hash = "sha256-Hv8PaJXkXLq++NuCAJ4IvsYBPj8wkN7dBTniYucq18o=";
-    })
   ];
 
   postPatch = ''
@@ -56,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxml2
     gnutls
-    libgcrypt
     libtool
     openssl
     nss
@@ -79,9 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
   # https://dev.entrouvert.org/issues/18771
   configureFlags = [ "--enable-soap" ];
 
-  # otherwise libxmlsec1-gnutls.so won't find libgcrypt.so, after #909
-  env.NIX_LDFLAGS = "-lgcrypt";
-
   postInstall = ''
     moveToOutput "bin/xmlsec1-config" "$dev"
     moveToOutput "lib/xmlsec1Conf.sh" "$dev"
@@ -110,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
           }
         ''}
 
-        for crypto in "" gcrypt gnutls nss openssl; do
+        for crypto in "" gnutls nss openssl; do
           ./crypto-test $crypto
         done
         touch $out
