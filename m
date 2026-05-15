From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libodfgen: 0.1.7 -> 0.1.8, enable unit tests
Date: Fri, 15 May 2026 15:33:13 +0000
Message-ID: <520525.patch.b3f689e38b76@nixpkgs.nixlore.dev>
In-Reply-To: <520525@nixpkgs.nixlore.dev>
References: <520525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520525/commits/b3f689e38b764bd2b4d452abb2811d135480217e
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libodfgen/package.nix | 30 ++++++++++++++++-----------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libodfgen/package.nix b/pkgs/by-name/li/libodfgen/package.nix
index 5a6b9ddc2978..e86404f1dbdc 100644
--- a/pkgs/by-name/li/libodfgen/package.nix
+++ b/pkgs/by-name/li/libodfgen/package.nix
@@ -2,22 +2,18 @@
   lib,
   stdenv,
   fetchurl,
-  boost,
   pkg-config,
-  cppunit,
-  zlib,
-  libwpg,
-  libwpd,
   librevenge,
+  libxml2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libodfgen";
-  version = "0.1.7";
+  version = "0.1.8";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/libwpd/libodfgen/libodfgen-${finalAttrs.version}/libodfgen-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-Mj5JH5VsjKKrsSyZjjUGcJMKMjF7+WYrBhXdSzkiuDE=";
+    hash = "sha256-VSAAJ/1GYjub3d040nXnRS0bD/iu3crW+a5twl9hBiU=";
   };
 
   patches = [
@@ -26,16 +22,26 @@ stdenv.mkDerivation (finalAttrs: {
     ./libodfgen-add-include-cstdint-gcc15.patch
   ];
 
+  enableParallelBuilding = true;
+
+  configureFlags = lib.optional finalAttrs.finalPackage.doCheck "--enable-test";
+
   nativeBuildInputs = [ pkg-config ];
+
   buildInputs = [
-    boost
-    cppunit
-    zlib
-    libwpg
-    libwpd
     librevenge
+    libxml2
   ];
 
+  doCheck = true;
+
+  checkFlags = [
+    "-C"
+    "test"
+  ];
+
+  checkTarget = "launch_all";
+
   meta = {
     description = "Base library for generating ODF documents";
     license = lib.licenses.mpl20;
