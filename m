From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] openttd: modernize
Date: Sat, 31 Oct 2026 03:58:18 +0000
Message-ID: <581254.patch.f13ab860028a@nixpkgs.nixlore.dev>
In-Reply-To: <581254@nixpkgs.nixlore.dev>
References: <581254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581254/commits/f13ab860028a469cac85b8591bad09ffffe1a1f4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 113 ++++++++++++++--------------
 1 file changed, 56 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index ad24b5cde40b..2d72d23371f7 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -1,46 +1,44 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   fetchFromGitHub,
-  cmake,
-  pkg-config,
   SDL2,
-  libpng,
-  zlib,
-  xz,
-  freetype,
-  fontconfig,
+  _experimental-update-script-combinators,
+  alsa-lib,
+  buildPackages,
+  cmake,
   curl,
-  icu,
-  harfbuzz,
   expat,
-  glib,
-  pcre2,
-  openttd-opengfx,
-  withOpenGFX ? true,
-  openttd-opensfx,
-  withOpenSFX ? true,
-  openttd-openmsx,
-  withOpenMSX ? true,
-  withFluidSynth ? true,
-  fluidsynth,
-  soundfont-fluid,
-  soundfont-name ? "FluidR3_GM2-2",
-  libsndfile,
   flac,
+  fluidsynth,
+  fontconfig,
+  freetype,
+  glib,
+  harfbuzz,
+  icu,
+  libjack2,
+  libmpg123,
   libogg,
-  libvorbis,
   libopus,
-  libmpg123,
+  libpng,
+  libsndfile,
+  libvorbis,
+  nix-update-script,
+  openttd-opengfx,
+  openttd-openmsx,
+  openttd-opensfx,
+  pcre2,
+  pkg-config,
   pulseaudio,
-  alsa-lib,
-  libjack2,
-  makeWrapper,
-  buildPackages,
+  soundfont-fluid,
   versionCheckHook,
-  nix-update-script,
-  _experimental-update-script-combinators,
+  xz,
+  zlib,
+  soundfont-name ? "FluidR3_GM2-2",
+  withFluidSynth ? true,
+  withOpenGFX ? true,
+  withOpenMSX ? true,
+  withOpenSFX ? true,
 }:
 
 let
@@ -61,6 +59,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "openttd";
   version = "15.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "OpenTTD";
     repo = "OpenTTD";
@@ -86,10 +87,15 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  postPatch = lib.optionalString withFluidSynth ''
+    substituteInPlace src/music/fluidsynth.cpp \
+      --replace-fail "/usr/share/soundfonts/default.sf2" \
+                     "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
-    makeWrapper
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     crossTools
@@ -97,42 +103,34 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    libpng
-    xz
-    zlib
-    freetype
-    fontconfig
     curl
-    icu
-    harfbuzz
     expat
+    fontconfig
+    freetype
     glib
+    harfbuzz
+    icu
+    libpng
     pcre2
+    xz
+    zlib
   ]
   ++ lib.optionals withFluidSynth [
-    fluidsynth
-    soundfont-fluid
-    libsndfile
+    alsa-lib
     flac
+    fluidsynth
+    libjack2
+    libmpg123
     libogg
-    libvorbis
     libopus
-    libmpg123
+    libsndfile
+    libvorbis
     pulseaudio
-    alsa-lib
-    libjack2
+    soundfont-fluid
   ];
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
-
-  strictDeps = true;
-
-  postPatch = ''
-    substituteInPlace src/music/fluidsynth.cpp \
-      --replace-fail "/usr/share/soundfonts/default.sf2" \
-                     "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   postInstall =
     lib.optionalString withOpenGFX ''
@@ -163,7 +161,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = ''Open source clone of the Microprose game "Transport Tycoon Deluxe"'';
-    mainProgram = "openttd";
     longDescription = ''
       OpenTTD is a transportation economics simulator. In single player mode,
       players control a transportation business, and use rail, road, sea, and air
@@ -177,11 +174,13 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.openttd.org/";
     changelog = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/changelog.md";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       jcumming
       fpletz
       magicquark
     ];
+    platforms = lib.platforms.linux;
+    mainProgram = "openttd";
+    downloadPage = "https://www.openttd.org/downloads/openttd-releases/latest";
   };
 })
