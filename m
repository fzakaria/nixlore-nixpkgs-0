From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marvin: add dependencies
Date: Thu, 11 Dec 2025 06:55:13 +0000
Message-ID: <469825.patch.e9d9355154cb@nixpkgs.nixlore.dev>
In-Reply-To: <469825@nixpkgs.nixlore.dev>
References: <469825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469825/commits/e9d9355154cb3693541265b5757f5844c3fd43bb
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marvin/package.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index bc456549e0a4..dced5f900a67 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -9,15 +9,22 @@
   gnugrep,
   gnused,
   openjdk17,
+  freetype,
+  fontconfig,
+  libXi,
+  libX11,
+  libXext,
+  libXtst,
+  libXrender,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "marvin";
   version = "25.3.5";
 
   src = fetchurl {
-    name = "marvin-${version}.deb";
-    url = "http://dl.chemaxon.com/marvin/${version}/marvin_linux_${version}.deb";
+    name = "marvin-${finalAttrs.version}.deb";
+    url = "http://dl.chemaxon.com/marvin/${finalAttrs.version}/marvin_linux_${finalAttrs.version}.deb";
     hash = "sha256-OiTHMGKAuHadoKQMTTPRcYl/zKL+bc0ts/UNsJlHn0Q=";
   };
 
@@ -26,6 +33,16 @@ stdenv.mkDerivation rec {
     makeWrapper
   ];
 
+  buildInputs = [
+    freetype
+    fontconfig
+    libXi
+    libX11
+    libXext
+    libXtst
+    libXrender
+  ];
+
   unpackPhase = ''
     dpkg-deb -x $src opt
   '';
@@ -34,6 +51,7 @@ stdenv.mkDerivation rec {
     wrapBin() {
       makeWrapper $1 $out/bin/$(basename $1) \
         --set INSTALL4J_JAVA_HOME "${openjdk17}" \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
         --prefix PATH : ${
           lib.makeBinPath [
             coreutils
@@ -72,4 +90,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
   };
-}
+})
