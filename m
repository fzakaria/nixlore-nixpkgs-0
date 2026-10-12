From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] scummvm: drop obsolete build workarounds
Date: Mon, 12 Oct 2026 17:08:22 +0000
Message-ID: <573278.patch.d00dc715fb45@nixpkgs.nixlore.dev>
In-Reply-To: <573278@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278/commits/d00dc715fb451224a6629c566a6b7b64bddf1627
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scummvm/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/sc/scummvm/package.nix b/pkgs/by-name/sc/scummvm/package.nix
index 824f61040bd1..554243e93543 100644
--- a/pkgs/by-name/sc/scummvm/package.nix
+++ b/pkgs/by-name/sc/scummvm/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   SDL2,
   alsa-lib,
-  cctools,
   curl,
   flac,
   fluidsynth,
@@ -69,13 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
   dontDisableStatic = true;
   enableParallelBuilding = true;
 
-  configurePlatforms = [ "host" ];
   configureFlags = [
     "--enable-release"
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
-
   preConfigure = ''
     PATH="${lib.getDev SDL2}/bin:$PATH"
   '';
@@ -83,10 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
   # They use 'install -s', that calls the native strip instead of the cross
   postConfigure = ''
     sed -i "s/-c -s/-c -s --strip-program=''${STRIP@Q}/" ports.mk
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace config.mk \
-      --replace-fail ${stdenv.hostPlatform.config}-ranlib ${cctools}/bin/ranlib
   '';
 
   doInstallCheck = true;
