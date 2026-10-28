From: "Zackie" <zackdevil2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] splayer-z: restore system FFmpeg preloading
Date: Wed, 28 Oct 2026 12:34:40 +0000
Message-ID: <580034.patch.b73378431f80@nixpkgs.nixlore.dev>
In-Reply-To: <580034@nixpkgs.nixlore.dev>
References: <580034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580034/commits/b73378431f8009540bb9e5b3872070a7b0c39599
X-GitHub-Login: MasterZack69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent Electron's bundled FFmpeg from taking precedence over the system libraries used by the audio engine.

Assisted-by: Notion AI (GPT 6.1 Sol)
---
 pkgs/by-name/sp/splayer-z/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/splayer-z/package.nix b/pkgs/by-name/sp/splayer-z/package.nix
index 536bfcfecf8b..d361efbc3052 100644
--- a/pkgs/by-name/sp/splayer-z/package.nix
+++ b/pkgs/by-name/sp/splayer-z/package.nix
@@ -156,6 +156,10 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
       --set-default ELECTRON_IS_DEV 0 \
+      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavformat.so" \
+      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavcodec.so" \
+      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libavutil.so" \
+      --prefix LD_PRELOAD : "${ffmpeg-headless.lib}/lib/libswresample.so" \
       --inherit-argv0
 
     runHook postInstall
