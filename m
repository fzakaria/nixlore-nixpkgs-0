From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scummvm: modernize, fix for strictDeps
Date: Sat, 08 Aug 2026 23:36:39 +0000
Message-ID: <550642.patch.f8e1ec09f3cb@nixpkgs.nixlore.dev>
In-Reply-To: <550642@nixpkgs.nixlore.dev>
References: <550642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550642/commits/f8e1ec09f3cb51326c024d2592eba53788f574db
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scummvm/package.nix | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scummvm/package.nix b/pkgs/by-name/sc/scummvm/package.nix
index f5e7e93de99e..d990c342fde1 100644
--- a/pkgs/by-name/sc/scummvm/package.nix
+++ b/pkgs/by-name/sc/scummvm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   nasm,
+  pkg-config,
   alsa-lib,
   curl,
   flac,
@@ -31,11 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "scummvm";
     repo = "scummvm";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-wFEYg3hRVNVlxpw3xP8O8s4ILKy487k5hyWENaLiOlw=";
   };
 
-  nativeBuildInputs = [ nasm ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    nasm
+    pkg-config
+  ];
 
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
@@ -68,6 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-release"
   ];
 
+  preConfigure = ''
+    PATH="${lib.getDev SDL2}/bin:$PATH"
+  '';
+
   # They use 'install -s', that calls the native strip instead of the cross
   postConfigure = ''
     sed -i "s/-c -s/-c -s --strip-program=''${STRIP@Q}/" ports.mk
@@ -93,10 +104,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Program to run certain classic graphical point-and-click adventure games (such as Monkey Island)";
-    mainProgram = "scummvm";
+    longDescription = ''
+      ScummVM is a program which allows you to run a variety of classic
+      graphical point-and-click adventure games and role-playing games,
+      provided you already have their data files. It reimplements the original
+      engines (SCUMM, SCI, AGS, and many more) so those games can be played
+      on systems and hardware they were never designed for.
+    '';
     homepage = "https://www.scummvm.org/";
+    changelog = "https://github.com/scummvm/scummvm/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ peterhoeg ];
+    mainProgram = "scummvm";
     platforms = lib.platforms.unix;
   };
 })
