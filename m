From: "Neo Lehmann" <274279297+legacynode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliamp: align package with upstream Nix definition
Date: Mon, 19 Oct 2026 05:57:33 +0000
Message-ID: <575852.patch.97f66b91805c@nixpkgs.nixlore.dev>
In-Reply-To: <575852@nixpkgs.nixlore.dev>
References: <575852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575852/commits/97f66b91805cb762636db284c43af80404140611
X-GitHub-Login: legacynode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Align audio plugin discovery, runtime dependencies, desktop assets and version checks with the upstream package.

Assisted-by: GPT-5 (Hermes Agent)
---
 pkgs/by-name/cl/cliamp/package.nix | 36 +++++++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
index 72d40441c15b..045d33c04869 100644
--- a/pkgs/by-name/cl/cliamp/package.nix
+++ b/pkgs/by-name/cl/cliamp/package.nix
@@ -1,4 +1,5 @@
 {
+  alsa-plugins,
   lib,
   stdenv,
   buildGoModule,
@@ -10,12 +11,30 @@
   libmpg123,
   libogg,
   libvorbis,
-  ffmpeg,
+  ffmpeg-headless,
   flac,
+  pipewire,
+  symlinkJoin,
   yt-dlp,
   versionCheckHook,
 }:
 
+let
+  # The audio backend talks to ALSA, and on PipeWire/PulseAudio systems the
+  # host's /etc/alsa/conf.d routes the default device through a plugin named
+  # by bare filename ("libasound_module_pcm_pipewire.so"). Nix's libasound only
+  # searches its own store path for plugins, so on non-NixOS hosts that lookup
+  # fails and cliamp plays into silence. Ship both plugins and point libasound
+  # at them.
+  alsaPluginDir = symlinkJoin {
+    name = "cliamp-alsa-plugins";
+    paths = [
+      "${alsa-plugins}/lib/alsa-lib"
+      "${pipewire}/lib/alsa-lib"
+    ];
+  };
+in
+
 buildGoModule (finalAttrs: {
   pname = "cliamp";
   version = "2.4.0";
@@ -31,9 +50,11 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
+    "-w"
     "-X main.version=${finalAttrs.version}"
   ];
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   nativeBuildInputs = [
@@ -57,13 +78,18 @@ buildGoModule (finalAttrs: {
   '';
 
   postInstall = ''
-    wrapProgram $out/bin/cliamp \
+    wrapProgram "$out/bin/cliamp" \
       --prefix PATH : ${
         lib.makeBinPath [
-          ffmpeg
+          ffmpeg-headless
           yt-dlp
         ]
-      }
+      } \
+      ${lib.optionalString stdenv.hostPlatform.isLinux "--set-default ALSA_PLUGIN_DIR ${alsaPluginDir}"}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm644 Cliamp.png "$out/share/icons/hicolor/512x512/apps/cliamp.png"
+    install -Dm644 cliamp.desktop "$out/share/applications/cliamp.desktop"
   '';
 
   # this is set due to failure of testset `net/http/httptest` on darwin
@@ -72,7 +98,7 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Terminal Winamp - a retro terminal music player inspired by Winamp 2.x";
+    description = "Retro terminal music player inspired by Winamp";
     homepage = "https://github.com/bjarneo/cliamp";
     license = lib.licenses.mit;
     platforms = with lib.platforms; darwin ++ linux;
