From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.same_cdi: remove unused build inputs
Date: Thu, 12 Nov 2026 15:09:39 +0000
Message-ID: <587230.patch.c1857023797f@nixpkgs.nixlore.dev>
In-Reply-To: <587230@nixpkgs.nixlore.dev>
References: <587230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587230/commits/c1857023797f856f7ce7202d7997ba38330be5bb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new build only links -ldl -lrt -lm -lpthread -lutil; ALSA,
OpenGL, PortAudio and X11 were for MAME's desktop OSD layers. The
resulting core is byte-for-byte identical without them.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/same_cdi.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix b/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
index acd66b915d8b..69720578962d 100644
--- a/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/same_cdi.nix
@@ -1,12 +1,7 @@
 {
   lib,
-  alsa-lib,
   fetchFromGitHub,
-  libGL,
-  libGLU,
   mkLibretroCore,
-  portaudio,
-  libx11,
 }:
 mkLibretroCore {
   core = "same_cdi";
@@ -19,14 +14,6 @@ mkLibretroCore {
     hash = "sha256-njOlXPMmfI408B5/aFKwg8Z9+FJvScxhnWOauvMnZao=";
   };
 
-  extraBuildInputs = [
-    alsa-lib
-    libGL
-    libGLU
-    portaudio
-    libx11
-  ];
-
   meta = {
     description = "SAME_CDI is a libretro core to play CD-i games";
     homepage = "https://github.com/libretro/same_cdi";
