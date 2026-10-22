From: "alden" <84120+alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fooyin: 0.13.1 -> 0.14.0
Date: Thu, 22 Oct 2026 00:40:47 +0000
Message-ID: <577141.patch.3c237d5f12b0@nixpkgs.nixlore.dev>
In-Reply-To: <577141@nixpkgs.nixlore.dev>
References: <577141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577141/commits/3c237d5f12b054b57a84f6ae2298f9ad77dddff0
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 1a7719091c81..68d7ae2caa37 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -24,13 +24,18 @@
   SDL2,
   icu,
   zlib,
+  jack2,
+  flac,
+  mpg123,
+  opusfile,
+  libvorbis,
   # Select bundled plugins to build. Leave empty for the default set, use none for no plugins, or use a semicolon/comma-separated list of plugin names to include or -name entries to exclude
   pluginSelection ? "",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.13.1";
+  version = "0.14.0";
 
   __structuredAttrs = true;
 
@@ -38,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HinvM2lB8CQhYNJjXt5ZVR2cw2hfVpKbtKG0BzmirCs=";
+    hash = "sha256-z1EtohIftZ7GN+uu28QrD2Ya8lfzE1TtreWh6dfEoI0=";
   };
 
   buildInputs = [
@@ -55,11 +60,16 @@ stdenv.mkDerivation (finalAttrs: {
     libarchive
     # output plugins
     alsa-lib
+    jack2
     pipewire
     libpulseaudio
     SDL2
     # input plugins
     libsndfile
+    flac
+    mpg123
+    opusfile
+    libvorbis
     libopenmpt
     game-music-emu
     libebur128
