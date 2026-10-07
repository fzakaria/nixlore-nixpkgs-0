From: "wsk2007" <wangshengkai2007@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] osu-lazer: fix SDL3 runtime dependency
Date: Wed, 07 Oct 2026 23:33:17 +0000
Message-ID: <571538.patch.f2086b0f4991@nixpkgs.nixlore.dev>
In-Reply-To: <571538@nixpkgs.nixlore.dev>
References: <571538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571538/commits/f2086b0f4991d7ecbbf545dd8793793d7e6d5acb
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

osu-lazer now uses SDL3 by default on Linux, since version
2026.511.0, but the nixpkgs package still only provides the
old SDL2 compatibility layer, causing startup to fail.

This commit adds SDL3 as a runtime dependency as well as
replaces the bundled libSDL3.so with the nixpkgs-provided
one, while keeping SDL2 compatibility, as upstream still
keeps it.

(cherry picked from commit 36ccc939deca82890ad5408ca3f76e0d245b62c6)
---
 pkgs/by-name/os/osu-lazer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index 2684164d1be4..d4927bb6dbf7 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -10,6 +10,7 @@
   ffmpeg,
   alsa-lib,
   SDL2,
+  sdl3,
   lttng-ust,
   numactl,
   libglvnd,
@@ -46,6 +47,7 @@ buildDotnetModule rec {
     ffmpeg
     alsa-lib
     SDL2
+    sdl3
     lttng-ust
     numactl
 
@@ -84,6 +86,7 @@ buildDotnetModule rec {
     done
 
     ln -sft $out/lib/${pname} ${SDL2}/lib/libSDL2${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
+    ln -sft $out/lib/${pname} ${sdl3}/lib/libSDL3${stdenvNoCC.hostPlatform.extensions.sharedLibrary}
 
     runHook postFixup
   '';
