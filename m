From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nexuiz: use darkplaces from nixpkgs
Date: Sat, 04 Apr 2026 11:58:37 +0000
Message-ID: <506587.patch.a55d7554a773@nixpkgs.nixlore.dev>
In-Reply-To: <506587@nixpkgs.nixlore.dev>
References: <506587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506587/commits/a55d7554a7738c4c92a6737364329db072c67ccd
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ne/nexuiz/package.nix | 69 +++++-------------------------
 1 file changed, 10 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/ne/nexuiz/package.nix b/pkgs/by-name/ne/nexuiz/package.nix
index 6fce3a3358f5..be8f6b1135f9 100644
--- a/pkgs/by-name/ne/nexuiz/package.nix
+++ b/pkgs/by-name/ne/nexuiz/package.nix
@@ -2,28 +2,9 @@
   lib,
   stdenv,
   fetchurl,
-  # required for both
   unzip,
-  zlib,
-  curl,
-  libjpeg,
-  libpng,
-  libvorbis,
-  libtheora,
-  libogg,
-  libmodplug,
-  # glx
-  libx11,
-  libGLU,
-  libGL,
-  libxpm,
-  libxext,
-  libxxf86vm,
-  libxxf86dga,
-  alsa-lib,
-  # sdl
-  SDL,
-  # icon
+  makeBinaryWrapper,
+  darkplaces,
   copyDesktopItems,
   makeDesktopItem,
 }:
@@ -45,19 +26,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     unzip
     copyDesktopItems
-  ];
-  buildInputs = [
-    # glx
-    libx11
-    libGLU
-    libGL
-    libxpm
-    libxext
-    libxxf86vm
-    libxxf86dga
-    alsa-lib
-    # sdl
-    SDL
+    makeBinaryWrapper
   ];
 
   postUnpack = ''
@@ -66,42 +35,24 @@ stdenv.mkDerivation {
     cd ../../
   '';
 
-  env.NIX_LDFLAGS = toString [
-    "-rpath ${zlib.out}/lib"
-    "-rpath ${curl.out}/lib"
-    "-rpath ${libjpeg.out}/lib"
-    "-rpath ${libpng.out}/lib"
-    "-rpath ${libvorbis.out}/lib"
-    "-rpath ${libtheora.out}/lib"
-    "-rpath ${libogg.out}/lib"
-    "-rpath ${libmodplug.out}/lib"
-  ];
-
-  buildPhase = ''
-    cd sources/darkplaces/
-    DP_FS_BASEDIR="$out/share/nexuiz"
-    make DP_FS_BASEDIR=$DP_FS_BASEDIR cl-release
-    make DP_FS_BASEDIR=$DP_FS_BASEDIR sdl-release
-    make DP_FS_BASEDIR=$DP_FS_BASEDIR sv-release
-    cd ../../
-  '';
+  dontBuild = true;
 
   installPhase = ''
     runHook preInstall
     mkdir -pv "$out/bin/"
-    cp -v sources/darkplaces/darkplaces-glx "$out/bin/nexuiz-glx"
-    cp -v sources/darkplaces/darkplaces-sdl "$out/bin/nexuiz-sdl"
-    cp -v sources/darkplaces/darkplaces-dedicated "$out/bin/nexuiz-dedicated"
+    makeWrapper ${lib.getBin darkplaces}/bin/darkplaces $out/bin/nexuiz \
+      --inherit-argv0 \
+      --add-flags "-basedir $out/share/nexuiz"
+    makeWrapper ${lib.getBin darkplaces}/bin/darkplaces-dedicated $out/bin/nexuiz-dedicated \
+      --inherit-argv0 \
+      --add-flags "-basedir $out/share/nexuiz"
     mkdir -pv "$out/share/nexuiz/"
     cp -rv data/ "$out/share/nexuiz/"
-    ln -s "$out/bin/nexuiz-sdl" "$out/bin/nexuiz"
     mkdir -pv $out/share/icon/
     cp sources/darkplaces/nexuiz.ico $out/share/icon/nexuiz.ico
     runHook postInstall
   '';
 
-  dontPatchELF = true;
-
   desktopItems = [
     (makeDesktopItem {
       name = "Nexuiz";
