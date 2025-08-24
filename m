From: "iivusly" <52052910+iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacious: darwin support add darwin build support to audacious
Date: Sun, 24 Aug 2025 09:56:17 +0000
Message-ID: <436418.patch.b6ad8f074f5c@nixpkgs.nixlore.dev>
In-Reply-To: <436418@nixpkgs.nixlore.dev>
References: <436418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436418/commits/b6ad8f074f5c79981dcaca6667772c17285ffa88
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review

Co-authored-by: Pavol Rusnak <pavol@rusnak.io>
---
 pkgs/by-name/au/audacious-bare/package.nix    |  6 +++++-
 pkgs/by-name/au/audacious-plugins/package.nix | 13 +++++++++----
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
index 8397e3797c4a..91e684a6ad55 100644
--- a/pkgs/by-name/au/audacious-bare/package.nix
+++ b/pkgs/by-name/au/audacious-bare/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     qt6.qtbase
     qt6.qtsvg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     qt6.qtwayland
   ];
 
@@ -44,6 +46,8 @@ stdenv.mkDerivation rec {
     ln -s ${audacious-plugins}/share/audacious/Skins $out/share/audacious/
   '';
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-F${qt6.qtbase}/lib -iframework ${qt6.qtbase}/lib";
+
   meta = {
     description = "Lightweight and versatile audio player";
     homepage = "https://audacious-media-player.org";
@@ -54,7 +58,7 @@ stdenv.mkDerivation rec {
       ttuegel
       thiagokokada
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = with lib.licenses; [
       bsd2
       bsd3 # https://github.com/audacious-media-player/audacious/blob/master/COPYING
diff --git a/pkgs/by-name/au/audacious-plugins/package.nix b/pkgs/by-name/au/audacious-plugins/package.nix
index b19410494acc..53b6f107c811 100644
--- a/pkgs/by-name/au/audacious-plugins/package.nix
+++ b/pkgs/by-name/au/audacious-plugins/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchFromGitHub,
   alsa-lib,
@@ -64,7 +65,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     audacious-bare
-    alsa-lib
     curl
     faad2
     ffmpeg
@@ -90,17 +90,20 @@ stdenv.mkDerivation rec {
     libsndfile
     libvorbis
     libxml2
-    lirc
     mpg123
     neon
     opusfile
-    pipewire
     qt6.qtbase
     qt6.qtmultimedia
-    qt6.qtwayland
     soxr
     wavpack
     libopenmpt
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    lirc
+    pipewire
+    qt6.qtwayland
   ];
 
   mesonFlags = [
@@ -113,6 +116,8 @@ stdenv.mkDerivation rec {
     ln -s ${vgmstream.audacious}/lib/audacious/Input/* $out/lib/audacious/Input
   '';
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-F${qt6.qtbase}/lib -iframework ${qt6.qtbase}/lib -F${qt6.qtmultimedia}/lib -iframework ${qt6.qtmultimedia}/lib";
+
   meta = audacious-bare.meta // {
     description = "Plugins for Audacious music player";
     downloadPage = "https://github.com/audacious-media-player/audacious-plugins";
