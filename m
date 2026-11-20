From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gav: 0.9.0 -> 0.9.1
Date: Fri, 20 Nov 2026 23:20:09 +0000
Message-ID: <591064.patch.30e9ace8fefb@nixpkgs.nixlore.dev>
In-Reply-To: <591064@nixpkgs.nixlore.dev>
References: <591064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591064/commits/30e9ace8fefb92f9a54f75a3e231c5d3edd9bebc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gav/gcc.patch   | 12 ------------
 pkgs/by-name/ga/gav/package.nix | 15 ++++++++-------
 2 files changed, 8 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/ga/gav/gcc.patch

diff --git a/pkgs/by-name/ga/gav/gcc.patch b/pkgs/by-name/ga/gav/gcc.patch
deleted file mode 100644
index eb4c64727bce..000000000000
--- a/pkgs/by-name/ga/gav/gcc.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/aarg.h b/aarg.h
-index a212870..907671c 100644
---- a/aarg.h
-+++ b/aarg.h
-@@ -5,6 +5,7 @@
- #include <stdlib.h>
- #include <stdio.h>
- #include <unistd.h>
-+#include <string.h>
- #include <map>
- #include <string>
- #include <sstream>
diff --git a/pkgs/by-name/ga/gav/package.nix b/pkgs/by-name/ga/gav/package.nix
index 829f65c86793..a0bd1215c312 100644
--- a/pkgs/by-name/ga/gav/package.nix
+++ b/pkgs/by-name/ga/gav/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   SDL,
   SDL_image,
   SDL_mixer,
@@ -10,11 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gav";
-  version = "0.9.0";
+  version = "0.9.1";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/gav/gav-${finalAttrs.version}.tar.gz";
-    sha256 = "8f0deb8b2cd775b339229054f4f282583a4cfbcba9d27a6213cf910bab944f3e";
+  src = fetchFromGitHub {
+    owner = "ctrl-z-bg";
+    repo = "gav";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-79V5ILPndYu1xZ6YTUU/HtenE7pj+Y+hhVnDF2VStM4=";
   };
 
   prePatch = ''
@@ -23,7 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     sed -e "s@/usr@$out@" -i Theme.h
   '';
 
-  patches = [ ./gcc.patch ];
   buildInputs = [
     SDL
     SDL_image
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Remake of AV Arcade Volleyball";
     mainProgram = "gav";
-    homepage = "https://gav.sourceforge.net/";
+    homepage = "https://github.com/ctrl-z-bg/gav";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
