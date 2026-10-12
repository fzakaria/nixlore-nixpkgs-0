From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] scummvm: modernize
Date: Mon, 12 Oct 2026 17:08:21 +0000
Message-ID: <573278.patch.e31743a1a173@nixpkgs.nixlore.dev>
In-Reply-To: <573278@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278/commits/e31743a1a1733c1470abf3b6d8de17984d34849c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scummvm/package.nix | 50 +++++++++++++++++------------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/sc/scummvm/package.nix b/pkgs/by-name/sc/scummvm/package.nix
index f47b5a1e0261..824f61040bd1 100644
--- a/pkgs/by-name/sc/scummvm/package.nix
+++ b/pkgs/by-name/sc/scummvm/package.nix
@@ -2,32 +2,36 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nasm,
-  pkg-config,
+  SDL2,
   alsa-lib,
+  cctools,
   curl,
   flac,
   fluidsynth,
   freetype,
+  libGL,
+  libGLU,
   libjpeg,
   libmad,
   libmpeg2,
   libogg,
   libtheora,
   libvorbis,
-  libGLU,
-  libGL,
   libx11,
-  SDL2,
-  zlib,
-  cctools,
+  nasm,
   nix-update-script,
+  pkg-config,
+  versionCheckHook,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scummvm";
   version = "2026.4.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "scummvm";
     repo = "scummvm";
@@ -35,9 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GBPfByKCWP4/YGRXMapM1oo0MzZZ2bAzFRu4DmZQMrI=";
   };
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   nativeBuildInputs = [
     nasm
     pkg-config
@@ -66,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   dontDisableStatic = true;
-
   enableParallelBuilding = true;
 
   configurePlatforms = [ "host" ];
@@ -74,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-release"
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
+
   preConfigure = ''
     PATH="${lib.getDev SDL2}/bin:$PATH"
   '';
@@ -87,26 +89,32 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail ${stdenv.hostPlatform.config}-ranlib ${cctools}/bin/ranlib
   '';
 
-  env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = "SDL_VIDEODRIVER";
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  preVersionCheck = ''
+    export SDL_VIDEODRIVER=dummy
+  '';
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Program to run certain classic graphical point-and-click adventure games (such as Monkey Island)";
     longDescription = ''
-      ScummVM is a program which allows you to run a variety of classic
-      graphical point-and-click adventure games and role-playing games,
-      provided you already have their data files. It reimplements the original
+      ScummVM allows you to play classic graphic point-and-click adventure games,
+      text adventure games, and RPGs. It reimplements the original
       engines (SCUMM, SCI, AGS, and many more) so those games can be played
       on systems and hardware they were never designed for.
     '';
     homepage = "https://www.scummvm.org/";
-    changelog = "https://github.com/scummvm/scummvm/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/scummvm/scummvm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    mainProgram = "scummvm";
+    maintainers = with lib.maintainers; [
+      keenanweaver
+      peterhoeg
+    ];
     platforms = lib.platforms.unix;
+    mainProgram = "scummvm";
   };
 })
