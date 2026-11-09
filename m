From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] desmume: drop unneeded dependencies
Date: Mon, 09 Nov 2026 06:12:09 +0000
Message-ID: <585278.patch.9574690cd08e@nixpkgs.nixlore.dev>
In-Reply-To: <585278@nixpkgs.nixlore.dev>
References: <585278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585278/commits/9574690cd08ed3cadb1fb216e708fe671135e8a1
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desmume/package.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/by-name/de/desmume/package.nix b/pkgs/by-name/de/desmume/package.nix
index b45559c0a789..f410924919ad 100644
--- a/pkgs/by-name/de/desmume/package.nix
+++ b/pkgs/by-name/de/desmume/package.nix
@@ -6,26 +6,16 @@
   SDL2,
   agg,
   alsa-lib,
-  desktop-file-utils,
   wrapGAppsHook3,
   gtk3,
-  intltool,
-  libGLU,
-  libxmu,
   libpcap,
-  libtool,
-  lua5_2_compat,
   meson,
   ninja,
   openal,
   pkg-config,
   soundtouch,
-  tinyxml,
   zlib,
 }:
-let
-  lua = lua5_2_compat;
-in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "desmume";
@@ -54,10 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     wrapGAppsHook3
-    desktop-file-utils
-    intltool
-    libtool
-    lua
     meson
     ninja
     pkg-config
@@ -68,12 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
     agg
     alsa-lib
     gtk3
-    libGLU
-    libxmu
     libpcap
     openal
     soundtouch
-    tinyxml
     zlib
   ];
 
@@ -84,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   mesonFlags = [
-    "-Db_pie=true"
     "-Dopenal=true"
     "-Dwifi=true"
   ];
