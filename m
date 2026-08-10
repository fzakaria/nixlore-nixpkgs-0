From: "schrobingus" <brent.monning.jr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd: support darwin
Date: Mon, 10 Aug 2026 06:07:32 +0000
Message-ID: <551013.patch.55db1790c98b@nixpkgs.nixlore.dev>
In-Reply-To: <551013@nixpkgs.nixlore.dev>
References: <551013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551013/commits/55db1790c98bb3938f5d75a75bacc318699c86e0
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 63 +++++++++++++++++++++--------
 1 file changed, 47 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 7162b41ee827..e4645bfd664a 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -34,6 +34,7 @@
   alsa-lib,
   libjack2,
   makeWrapper,
+  makeBinaryWrapper,
   buildPackages,
   versionCheckHook,
 }:
@@ -65,6 +66,8 @@ let
       install -Dm555 src/settingsgen/settingsgen -t $out/bin
     '';
   });
+
+  darwinOutputContents = "Applications/OpenTTD.app/Contents";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openttd";
@@ -79,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     makeWrapper
+    makeBinaryWrapper
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     crossTools
@@ -98,18 +102,29 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     pcre2
   ]
-  ++ lib.optionals withFluidSynth [
-    fluidsynth
-    soundfont-fluid
-    libsndfile
-    flac
-    libogg
-    libvorbis
-    libopus
-    libmpg123
-    pulseaudio
-    alsa-lib
-    libjack2
+  ++ lib.optionals withFluidSynth (
+    [
+      fluidsynth
+      soundfont-fluid
+      libsndfile
+      flac
+      libogg
+      libvorbis
+      libopus
+      libmpg123
+      libjack2
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      pulseaudio
+    ]
+  );
+
+  cmakeFlags = [
+    (lib.cmakeBool "OPTION_USE_ASSERTS" false)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}/${darwinOutputContents}/Resources"
   ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -121,17 +136,33 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/music/fluidsynth.cpp \
       --replace-fail "/usr/share/soundfonts/default.sf2" \
                      "${soundfont-fluid}/share/soundfonts/${soundfont-name}.sf2"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace cmake/PackageBundle.cmake \
+      --replace-fail 'fixup_bundle(\"\''${CMAKE_INSTALL_PREFIX}/../MacOS/openttd\"  \"\" \"\")' \
+                     '# fixup_bundle disabled for Nix builds'
   '';
 
   postInstall =
+    let
+      basesetDirectory =
+        if stdenv.hostPlatform.isDarwin then
+          "$out/${darwinOutputContents}/Resources/baseset"
+        else
+          "$out/share/games/openttd/baseset";
+    in
     lib.optionalString withOpenGFX ''
-      cp ${opengfx}/*.tar $out/share/games/openttd/baseset
+      cp ${opengfx}/*.tar ${basesetDirectory}
     ''
     + lib.optionalString withOpenSFX ''
-      cp ${opensfx}/*.tar $out/share/games/openttd/baseset
+      cp ${opensfx}/*.tar ${basesetDirectory}
     ''
     + lib.optionalString withOpenMSX ''
-      tar -xf ${openmsx}/*.tar -C $out/share/games/openttd/baseset
+      tar -xf ${openmsx}/*.tar -C ${basesetDirectory}
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/bin
+      makeBinaryWrapper $out/${darwinOutputContents}/MacOS/openttd $out/bin/openttd
     '';
 
   meta = {
@@ -150,7 +181,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.openttd.org/";
     changelog = "https://cdn.openttd.org/openttd-releases/${finalAttrs.version}/changelog.md";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       jcumming
       fpletz
