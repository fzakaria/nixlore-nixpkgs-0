From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assaultcube: port to darwin
Date: Tue, 19 May 2026 20:43:01 +0000
Message-ID: <522057.patch.064c910eefb6@nixpkgs.nixlore.dev>
In-Reply-To: <522057@nixpkgs.nixlore.dev>
References: <522057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522057/commits/064c910eefb65b11aaf146fa652692e92cc0d3cf
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the client and server install paths conditional so both supported options can be disabled independently. Only set up the Darwin GUI dependencies when building the client, which also avoids exposing desktop entries for server-only builds. Narrow supported platforms to Linux and Darwin.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/as/assaultcube/package.nix | 57 +++++++++++++++++--------
 1 file changed, 40 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/as/assaultcube/package.nix b/pkgs/by-name/as/assaultcube/package.nix
index f0a7bd15e211..3b162a81ce32 100644
--- a/pkgs/by-name/as/assaultcube/package.nix
+++ b/pkgs/by-name/as/assaultcube/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeDesktopItem,
   copyDesktopItems,
+  desktopToDarwinBundle,
   openal,
   pkg-config,
   libogg,
@@ -14,7 +15,6 @@
   libx11,
   makeWrapper,
   zlib,
-  file,
   client ? true,
   server ? true,
 }:
@@ -33,23 +33,44 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     pkg-config
-    copyDesktopItems
-  ];
+  ]
+  ++ lib.optionals client [ copyDesktopItems ]
+  ++ lib.optionals (client && stdenv.hostPlatform.isDarwin) [ desktopToDarwinBundle ];
 
   buildInputs = [
-    file
     zlib
   ]
+  # On Darwin, even the server needs SDL2 (AC uses SDL threads/timers via __APPLE__)
+  ++ lib.optionals (client || stdenv.hostPlatform.isDarwin) [
+    SDL2
+  ]
   ++ lib.optionals client [
     openal
-    SDL2
     SDL2_image
-    libGL
-    libx11
     libogg
     libvorbis
+  ]
+  ++ lib.optionals (client && !stdenv.hostPlatform.isDarwin) [
+    libGL
+    libx11
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL2}/include/SDL2";
+  };
+
+  preBuild = lib.optionalString (client && stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace source/src/Makefile \
+      --replace-fail '-lX11' ''' \
+      --replace-fail '-lGL' '-framework OpenGL' \
+      --replace-fail '-lrt' '-lSDL2'
+
+    mkdir -p source/include/OpenAL source/include/Vorbis
+    ln -sf ${lib.getDev openal}/include/AL/al.h source/include/OpenAL/al.h
+    ln -sf ${lib.getDev openal}/include/AL/alc.h source/include/OpenAL/alc.h
+    ln -sf ${lib.getDev libvorbis}/include/vorbis/vorbisfile.h source/include/Vorbis/vorbisfile.h
+  '';
+
   makeFlags = [
     "-C source/src"
     "CXX=${stdenv.cc.targetPrefix}c++"
@@ -57,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals server [ "server" ]
   ++ lib.optionals client [ "client" ];
 
-  desktopItems = [
+  desktopItems = lib.optionals client [
     (makeDesktopItem {
       name = "assaultcube";
       desktopName = "AssaultCube";
@@ -80,20 +101,22 @@ stdenv.mkDerivation (finalAttrs: {
 
     cp -r config packages $out/share/games/assaultcube
 
-    if (test -e source/src/ac_client) then
+    ${lib.optionalString client ''
       cp source/src/ac_client $out/bin
-      mkdir -p $out/share/applications
-      install -Dpm644 packages/misc/icon.png $out/share/icons/hicolor/32x32/apps/assaultcube.png
+      install -Dpm644 packages/misc/icon.png \
+        $out/share/icons/hicolor/32x32/apps/assaultcube.png
 
       makeWrapper $out/bin/ac_client $out/bin/assaultcube \
-        --chdir "$out/share/games/assaultcube" --add-flags "--home=\$HOME/.assaultcube/v1.2next --init"
-    fi
+        --chdir "$out/share/games/assaultcube" \
+        --add-flags "--home=\$HOME/.assaultcube/v1.2next --init"
+    ''}
 
-    if (test -e source/src/ac_server) then
+    ${lib.optionalString server ''
       cp source/src/ac_server $out/bin
       makeWrapper $out/bin/ac_server $out/bin/assaultcube-server \
-        --chdir "$out/share/games/assaultcube" --add-flags "-Cconfig/servercmdline.txt"
-    fi
+        --chdir "$out/share/games/assaultcube" \
+        --add-flags "-Cconfig/servercmdline.txt"
+    ''}
 
     runHook postInstall
   '';
@@ -101,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Fast and fun first-person-shooter based on the Cube fps";
     homepage = "https://assault.cubers.net";
-    platforms = lib.platforms.linux; # should work on darwin with a little effort.
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ darkonion0 ];
   };
