From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] splayer-next: use bundled ffmpeg for audio, add license
Date: Sun, 25 Oct 2026 04:01:44 +0000
Message-ID: <578621.patch.28ed18484d8e@nixpkgs.nixlore.dev>
In-Reply-To: <578621@nixpkgs.nixlore.dev>
References: <578621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578621/commits/28ed18484d8e9874198f308d75fa05b4a2f504fc
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The native audio module decodes through ffmpeg_audio, which uses
ffmpeg_audio_sys. The previous build linked it against the system
FFmpeg and used LD_PRELOAD to make those libraries win.

That does not work in an Electron process. Electron loads its own
libffmpeg.so, so its av_* symbols are already present when the
native module is loaded. A module linked against the system FFmpeg
resolves its av_* calls to Electron's copy instead of the system
one, and then runs with a different ABI and a different set of
enabled formats than it was built for. LD_PRELOAD avoids the
mismatch by putting the system FFmpeg first, but then Electron
itself uses the system FFmpeg, which can break its own media stack.

Use the crate's default bundled mode instead. ffmpeg_audio_sys
compiles its vendored FFmpeg into the module, so the module carries
its own FFmpeg and resolves its calls internally. It no longer links
to system FFmpeg libraries, and Electron keeps using its own
libffmpeg.so without either side affecting the other.

The bundled FFmpeg does not receive nixpkgs security updates. nixpkgs
already accepts Electron shipping its own FFmpeg, and this keeps the
native audio path self-contained without the LD_PRELOAD ABI risk.
---
 pkgs/by-name/sp/splayer-next/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sp/splayer-next/package.nix b/pkgs/by-name/sp/splayer-next/package.nix
index 839d80da2f3d..b0003dc6f3b0 100644
--- a/pkgs/by-name/sp/splayer-next/package.nix
+++ b/pkgs/by-name/sp/splayer-next/package.nix
@@ -13,7 +13,6 @@
   python3,
   pkg-config,
   openssl,
-  ffmpeg-headless,
   alsa-lib,
   libpulseaudio,
   pipewire,
@@ -85,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     openssl
-    ffmpeg-headless
     alsa-lib
     libpulseaudio
     pipewire
@@ -94,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-    FFMPEG_MODE = "system";
   };
 
   strictDeps = true;
@@ -113,8 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'import { execSync } from "child_process";' 'import { readFileSync } from "fs";' \
       --replace-fail 'execSync("git rev-parse HEAD").toString()' 'readFileSync("COMMIT", "utf8")' \
       --replace-fail 'execSync("git log -1 --format=%cI").toString()' 'readFileSync("SOURCE_DATE_EPOCH", "utf8")'
-
-    sed -i '/^[[:space:]]*\.atleast_version/d' "$cargoDepsCopy"/{.,*}/ffmpeg_audio_sys-*/build.rs
   '';
 
   buildPhase = ''
@@ -165,10 +160,6 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
       --set-default ELECTRON_IS_DEV 0 \
-      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavformat.so" \
-      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavcodec.so" \
-      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavutil.so" \
-      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libswresample.so" \
       --inherit-argv0
 
     runHook postInstall
@@ -200,7 +191,11 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cross-platform desktop music player with rich lyric support and wide audio format compatibility";
     homepage = "https://github.com/SPlayer-Dev/SPlayer-Next";
     changelog = "https://github.com/SPlayer-Dev/SPlayer-Next/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
+    license = with lib.licenses; [
+      agpl3Only
+      gpl3Only # ffmpeg_audio_sys
+      lgpl21Plus # bundled FFmpeg
+    ];
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode # resources/afp/afp.wasm.mjs
