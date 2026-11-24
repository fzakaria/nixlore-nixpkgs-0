From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: drop obsolete Dolphin FHS dependencies
Date: Tue, 24 Nov 2026 08:06:47 +0000
Message-ID: <592469.patch.f8e7c78f7c8d@nixpkgs.nixlore.dev>
In-Reply-To: <592469@nixpkgs.nixlore.dev>
References: <592469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592469/commits/f8e7c78f7c8d836ed078418f6233f8f7b0c1af27
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Dolphin runner now uses an AppImage which bundles all of its
libraries, so the Dolphin dependency group is no longer needed. The
only dependency that was kept was gmp since RPCS3 and PCSX2 still
need it.

This also removes the ffmpeg_6 pin, taking the vulnerable FFmpeg 6.1.6
out of Lutris' closure; the remaining FFmpeg users in the environment
resolve ffmpeg-headless 9.0.2 via GStreamer.

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/lu/lutris/package.nix | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 282caea55be0..eb48c838e4ee 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -96,24 +96,6 @@ buildFHSEnv {
 
       # DGen // TODO: libarchive is broken
 
-      # Dolphin
-      bluez
-      ffmpeg_6
-      gettext
-      portaudio
-      miniupnpc
-      mbedtls
-      lzo
-      sfml
-      gsm
-      wavpack
-      orc
-      nettle
-      gmp
-      pcre2 # TODO: pcre2 is incorrect. This is supposed to be pcre1, but it has been dropped
-      vulkan-loader
-      zstd
-
       # DOSBox
       SDL_net
       SDL_sound
@@ -160,6 +142,7 @@ buildFHSEnv {
       llvm
       e2fsprogs
       libgpg-error
+      gmp # PCSX2 needs it too
 
       # ScummVM
       nasm
