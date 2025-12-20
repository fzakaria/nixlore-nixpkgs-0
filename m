From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vlc: build from source code
Date: Sat, 20 Dec 2025 10:46:53 +0000
Message-ID: <472668.patch.8f987225b37e@nixpkgs.nixlore.dev>
In-Reply-To: <472668@nixpkgs.nixlore.dev>
References: <472668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472668/commits/8f987225b37e05af0d66ba9747a0b37d2330eb08
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release tarball contains a bunch of binaries, such as generated lexers and
parsers (along with less relevant stuff like unused images), that are not found
in the version-controlled source code. Switch the build to the latter, which
also makes building intermediate versions easier.

(cherry picked from commit 82b11a05eeb67a95a51b7452773f82bde5136631)
---
 pkgs/by-name/vl/vlc/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 750b99136e61..923215f8394d 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -4,21 +4,22 @@
   alsa-lib,
   autoreconfHook,
   avahi,
+  bison,
   cairo,
   curl,
   dbus,
   faad2,
+  fetchFromGitLab,
   fetchpatch,
-  fetchurl,
   # Please unpin FFmpeg on the next upstream release.
   ffmpeg_6,
   flac,
+  flex,
   fluidsynth,
   fontconfig,
   freefont_ttf,
   freetype,
   fribidi,
-  genericUpdater,
   gnutls,
   harfbuzz,
   libGL,
@@ -66,6 +67,7 @@
   live555,
   lua5,
   ncurses,
+  nix-update-script,
   perl,
   pkg-config,
   pkgsBuildBuild,
@@ -106,15 +108,20 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
   version = "3.0.21";
 
-  src = fetchurl {
-    url = "https://get.videolan.org/vlc/${finalAttrs.version}/vlc-${finalAttrs.version}.tar.xz";
-    hash = "sha256-JNu+HX367qCZTV3vC73iABdzRxNtv+Vz9bakzuJa+7A=";
+  src = fetchFromGitLab {
+    domain = "code.videolan.org";
+    owner = "videolan";
+    repo = "vlc";
+    rev = finalAttrs.version;
+    hash = "sha256-whid+CqDxn9+lkqsL41iU8LTkqLJYVmzl/hh0BUkQJk=";
   };
 
   depsBuildBuild = optionals waylandSupport [ pkg-config ];
 
   nativeBuildInputs = [
     autoreconfHook
+    bison
+    flex
     lua5
     perl
     pkg-config
@@ -248,6 +255,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    echo "$version" > src/revision.txt
     substituteInPlace modules/text_renderer/freetype/platform_fonts.h \
       --replace \
         /usr/share/fonts/truetype/freefont \
@@ -312,11 +320,7 @@ stdenv.mkDerivation (finalAttrs: {
     remove-references-to -t "${libsForQt5.qtbase.dev}" $out/lib/vlc/plugins/gui/libqt_plugin.so
   '';
 
-  passthru.updateScript = genericUpdater {
-    versionLister = writeShellScript "vlc-versionLister" ''
-      ${curl}/bin/curl -s https://get.videolan.org/vlc/ | sed -En 's/^.*href="([0-9]+(\.[0-9]+)+)\/".*$/\1/p'
-    '';
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Cross-platform media player and streaming server";
