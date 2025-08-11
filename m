From: "Daisy \"yuria\" van Dongen" <49470794+yuria256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odamex: 0.9.5 -> 11.0.0
Date: Mon, 11 Aug 2025 07:07:56 +0000
Message-ID: <432726.patch.00bb5ababb33@nixpkgs.nixlore.dev>
In-Reply-To: <432726@nixpkgs.nixlore.dev>
References: <432726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432726/commits/00bb5ababb3339fb1cb4faea85747c38f98b6267
X-GitHub-Login: ArcticNimbat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odamex/package.nix | 78 +++++++++++++++---------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index bdd7e84f33e2..47bb47b243a6 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -1,54 +1,54 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  pkg-config,
-  makeWrapper,
-  SDL,
-  SDL_mixer,
-  SDL_net,
-  wxGTK32,
-}:
+{ copyDesktopItems, makeDesktopItem, lib, stdenv, fetchurl, cmake, pkg-config
+, makeWrapper, SDL2, SDL2_mixer, wrapGAppsHook3, wxGTK32, zlib, fltk, curl
+, alsa-lib, deutex, }:
 
 stdenv.mkDerivation rec {
   pname = "odamex";
-  version = "0.9.5";
+  version = "11.0.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.bz2";
-    sha256 = "sha256-WBqO5fWzemw1kYlY192v0nnZkbIEVuWmjWYMy+1ODPQ=";
+    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.gz";
+    hash = "sha256-fk6DrAhUa3eOqeCNWjSoKg9X81Bb3jrUq6JloTwfE4c=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
+  desktopItems = [
+    (makeDesktopItem {
+      name = "odamex";
+      desktopName = "Odamex";
+      icon = "icon_odamex_512";
+      categories = [ "Game" ];
+      exec = "odamex";
+    })
+    (makeDesktopItem {
+      name = "odalaunch";
+      desktopName = "Odamex Launcher";
+      icon = "icon_odalaunch_512";
+      categories = [ "Game" ];
+      exec = "odalaunch";
+    })
+    (makeDesktopItem {
+      name = "odasrv";
+      desktopName = "Odamex Server";
+      icon = "icon_odasrv_512";
+      categories = [ "Game" ];
+      exec = "odasrv";
+    })
   ];
 
-  buildInputs = [
-    SDL
-    SDL_mixer
-    SDL_net
-    wxGTK32
-  ];
+  nativeBuildInputs = [ copyDesktopItems cmake pkg-config makeWrapper deutex ];
+
+  buildInputs =
+    [ wrapGAppsHook3 fltk zlib SDL2 SDL2_mixer wxGTK32 curl alsa-lib ];
 
   installPhase = ''
     runHook preInstall
-  ''
-  + (
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p $out/{Applications,bin}
-        mv odalaunch/odalaunch.app $out/Applications
-        makeWrapper $out/{Applications/odalaunch.app/Contents/MacOS,bin}/odalaunch
-      ''
-    else
-      ''
-        make install
-      ''
-  )
-  + ''
+  '' + (''
+    mkdir -p $out/share/pixmaps
+    cp ../media/icon_odamex_512.png $out/share/pixmaps/icon_odamex_512.png
+    cp ../media/icon_odalaunch_512.png $out/share/pixmaps/icon_odalaunch_512.png
+    cp ../media/icon_odasrv_512.png $out/share/pixmaps/icon_odasrv_512.png
+    make install
+  '') + ''
     runHook postInstall
   '';
 
