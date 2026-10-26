From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundcraft: 0.12.1 -> 0.18.0
Date: Mon, 26 Oct 2026 19:33:26 +0000
Message-ID: <579358.patch.4fa9202682e4@nixpkgs.nixlore.dev>
In-Reply-To: <579358@nixpkgs.nixlore.dev>
References: <579358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579358/commits/4fa9202682e4d2f5bebaad9a8132ab8d71e99e6a
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundcraft/package.nix | 75 +++++++-------------------
 1 file changed, 20 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/so/soundcraft/package.nix b/pkgs/by-name/so/soundcraft/package.nix
index 63be1493512f..f1aa201c017c 100644
--- a/pkgs/by-name/so/soundcraft/package.nix
+++ b/pkgs/by-name/so/soundcraft/package.nix
@@ -1,12 +1,10 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
-  rustc,
   pkg-config,
-  copyDesktopItems,
-  makeDesktopItem,
-  patchelf,
+  desktopToDarwinBundle,
   alsa-lib,
   libx11,
   libxcb,
@@ -23,22 +21,30 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "soundcraft";
-  version = "0.12.1";
+  version = "0.18.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "soundcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KiNJ/iVR8QHW6z6BBTS3n1TCGsFsWkY2N+OMyywjND0=";
+    hash = "sha256-KxTP6R6jrGVX9SkMEepccThk3FKIhn+V7e01kXLIIZQ=";
   };
 
-  cargoHash = "sha256-JHI2cqHfGYMn9e8QmRDt16sKc5mdIbjo/ajSnGMGpLA=";
+  cargoHash = "sha256-ExKqLiUi8EeqJyvftaNwpdx/oYuQ/nnVqefXBC9jVCM=";
+
+  # Unused egui fork entries break cargo --offline.
+  # Leave egui_extras: it is a real workspace.dependencies entry.
+  postPatch = ''
+    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+    substituteInPlace apps/soundcraft/src/main.rs \
+      --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
+  '';
 
   nativeBuildInputs = [
     pkg-config
-    copyDesktopItems
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
 
   buildInputs = [
     alsa-lib
@@ -68,6 +74,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
+    install -Dm644 packaging/linux/ai.storyteller.soundcraft.desktop \
+      $out/share/applications/ai.storyteller.soundcraft.desktop
+    install -Dm644 packaging/linux/ai.storyteller.soundcraft.mime.xml \
+      $out/share/mime/packages/ai.storyteller.soundcraft.xml
+
     # Install under the hicolor theme and publish an index.theme; without one, GTK/KDE icon
     # lookups cannot see the icons (upstream ships no index.theme).
     install -d $out/share/icons
@@ -92,51 +103,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       $out/bin/soundcraft
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "soundcraft";
-    desktopName = "SoundCraft";
-    genericName = "Digital Audio Workstation";
-    icon = "ai.storyteller.soundcraft";
-    tryExec = "soundcraft";
-    exec = "soundcraft";
-    comment = "Record, edit and mix audio and MIDI";
-    mimeTypes = [
-      "application/x-soundcraft-session"
-      "audio/x-wav"
-      "audio/wav"
-      "audio/vnd.wave"
-      "audio/x-aiff"
-      "audio/aiff"
-      "audio/flac"
-      "audio/x-flac"
-      "audio/mpeg"
-      "audio/midi"
-      "audio/x-midi"
-    ];
-    categories = [
-      "AudioVideo"
-      "Audio"
-      "Midi"
-      "Mixer"
-      "Sequencer"
-      "Recorder"
-    ];
-    startupNotify = true;
-    startupWMClass = "ai.storyteller.soundcraft";
-    keywords = [
-      "daw"
-      "audio"
-      "mixer"
-      "recording"
-      "multitrack"
-      "midi"
-      "editor"
-      "music"
-    ];
-  };
-
-  desktopItems = [ finalAttrs.desktopItem ];
-
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
@@ -154,6 +120,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       gaelj
     ];
-    platforms = rustc.meta.platforms;
   };
 })
