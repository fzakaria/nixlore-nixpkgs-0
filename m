From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmlstarlet: 1.6.1 -> 1.7.0
Date: Thu, 17 Sep 2026 00:56:42 +0000
Message-ID: <564063.patch.a940c632a579@nixpkgs.nixlore.dev>
In-Reply-To: <564063@nixpkgs.nixlore.dev>
References: <564063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564063/commits/a940c632a579cad0ef87e80ab0169e2ef5a73c01
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first release in 12 years :O
---
 pkgs/by-name/xm/xmlstarlet/package.nix | 31 +++++++++-----------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
index 6547acabd347..5c7ba4734f4c 100644
--- a/pkgs/by-name/xm/xmlstarlet/package.nix
+++ b/pkgs/by-name/xm/xmlstarlet/package.nix
@@ -1,44 +1,35 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitHub,
   autoreconfHook,
   pkg-config,
   libxml2,
   libxslt,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmlstarlet";
-  version = "1.6.1";
+  version = "1.7.0";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/xmlstar/xmlstarlet-${finalAttrs.version}.tar.gz";
-    sha256 = "1jp737nvfcf6wyb54fla868yrr39kcbijijmjpyk4lrpyg23in0m";
+  src = fetchFromGitHub {
+    owner = "xmlstarlet";
+    repo = "xmlstarlet";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-dnuDDr14ACB16r1/N9g71RxPaVjHbikjDef3OLqzMZQ=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
+
   buildInputs = [
     libxml2
     libxslt
   ];
 
-  patches = [
-    (fetchpatch {
-      name = "0001-Fix-build-with-libxml2-2.12.patch";
-      url = "https://sourceforge.net/p/xmlstar/patches/_discuss/thread/890e29655a/66ca/attachment/0001-Fix-build-with-libxml2-2.12.patch";
-      hash = "sha256-XEk7aFOdrzdec1j2ffERJQbLH0AUNJA52QwA9jf4XWA=";
-    })
-    (fetchurl {
-      name = "libxml-2.14.patch";
-      url = "https://github.com/termux/termux-packages/raw/39135f3f1190268d127b998c2c6040d9af611ba5/packages/xmlstarlet/libxml2-2.14-attribute-unused.patch";
-      hash = "sha256-zHkUQsrhPLWI3kdfCITbcixpBmDRmxSM2Viz5R+8q5E=";
-    })
-  ];
+  # installing the docs requires internet
+  configureFlags = [ "--disable-install-docs" ];
 
   preConfigure = ''
     export LIBXSLT_PREFIX=${libxslt.dev}
@@ -53,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Command line tool for manipulating and querying XML data";
-    homepage = "https://xmlstar.sourceforge.net/";
+    homepage = "https://xmlstarlet.github.io/";
     license = lib.licenses.mit;
     mainProgram = "xmlstarlet";
     platforms = lib.platforms.unix;
