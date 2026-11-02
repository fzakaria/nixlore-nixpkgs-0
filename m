From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg-headless: enable rubberband filter
Date: Mon, 02 Nov 2026 14:43:11 +0000
Message-ID: <582261.patch.1b40314e61f7@nixpkgs.nixlore.dev>
In-Reply-To: <582261@nixpkgs.nixlore.dev>
References: <582261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582261/commits/1b40314e61f7ee7a7db1acc2a5014485498b9be1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for Music-Assistant smart fades.

 ➜ nix store diff-closures ./result-lib-before ./result-lib-after
command nix store diff-closures ./result-lib-before ./result-lib-after
ffmpeg-headless: 8.6 KiB
rubberband: ∅ → 4.0.0, 4.6 MiB
vamp-plugin-sdk: ∅ → 2.10, 1.9 MiB
---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 32f654702590..60dc307cf0a6 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -121,7 +121,7 @@
   withOpenal ? withFullDeps, # OpenAL 1.1 capture support
   withOpenapv ? withHeadlessDeps && lib.versionAtLeast version "8.0", # APV encoding support
   withOpencl ? withHeadlessDeps,
-  withOpenColorIO ? withFullDeps && lib.versionAtLeast version "8.1", # Color Managment
+  withOpenColorIO ? withFullDeps && lib.versionAtLeast version "8.1", # Color Management
   withOpencoreAmrnb ? withFullDeps && withVersion3, # AMR-NB de/encoder
   withOpencoreAmrwb ? withFullDeps && withVersion3, # AMR-WB decoder
   withOpengl ? withFullDeps && !stdenv.hostPlatform.isDarwin, # OpenGL rendering
@@ -136,7 +136,7 @@
   withRav1e ? withFullDeps, # AV1 encoder (focused on speed and safety)
   withRist ? withHeadlessDeps, # Reliable Internet Stream Transport (RIST) protocol
   withRtmp ? false, # RTMP[E] support via librtmp
-  withRubberband ? withFullDeps && withGPL && !stdenv.hostPlatform.isFreeBSD, # Rubberband filter
+  withRubberband ? withHeadlessDeps && withGPL && !stdenv.hostPlatform.isFreeBSD, # Rubberband filter
   withSamba ? withFullDeps && !stdenv.hostPlatform.isDarwin && withGPLv3, # Samba protocol
   withSdl2 ? withSmallDeps,
   withShaderc ?
