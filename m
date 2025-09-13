From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mu: 1.12.12 -> 1.12.13
Date: Sat, 13 Sep 2025 12:47:22 +0000
Message-ID: <442615.patch.4fcb5e4845c0@nixpkgs.nixlore.dev>
In-Reply-To: <442615@nixpkgs.nixlore.dev>
References: <442615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442615/commits/4fcb5e4845c012046f95409a0c4953692d99b737
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/djcb/mu/releases/tag/v1.12.13
---
 pkgs/by-name/mu/mu/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mu/mu/package.nix b/pkgs/by-name/mu/mu/package.nix
index 95a8018b211a..7ce80638d320 100644
--- a/pkgs/by-name/mu/mu/package.nix
+++ b/pkgs/by-name/mu/mu/package.nix
@@ -8,6 +8,8 @@
   pkg-config,
   python3,
   cld2,
+  cli11,
+  fmt_11,
   coreutils,
   emacs,
   glib,
@@ -16,9 +18,9 @@
   xapian,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mu";
-  version = "1.12.12";
+  version = "1.12.13";
 
   outputs = [
     "out"
@@ -28,8 +30,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "djcb";
     repo = "mu";
-    rev = "v${version}";
-    hash = "sha256-ZdVzyfzTsGn3DaeOEXZFA/wX8MxIeD45FaKYU6okr4Y=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-rz0bxgJtz4qHrfHRjJhnvxtFFNM89A39YH9oJ2YGC5g=";
   };
 
   postPatch = ''
@@ -63,7 +65,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     cld2
+    cli11
     emacs
+    fmt_11
     glib
     gmime3
     texinfo
@@ -71,9 +75,10 @@ stdenv.mkDerivation rec {
   ];
 
   mesonFlags = [
-    "-Dguile=disabled"
-    "-Dreadline=disabled"
-    "-Dlispdir=${placeholder "mu4e"}/share/emacs/site-lisp"
+    (lib.strings.mesonEnable "guile" false)
+    (lib.strings.mesonEnable "readline" false)
+    (lib.strings.mesonEnable "tests" finalAttrs.doCheck)
+    (lib.strings.mesonOption "lispdir" "${placeholder "mu4e"}/share/emacs/site-lisp")
   ];
 
   nativeBuildInputs = [
@@ -93,7 +98,7 @@ stdenv.mkDerivation rec {
     description = "Collection of utilities for indexing and searching Maildirs";
     license = lib.licenses.gpl3Plus;
     homepage = "https://www.djcbsoftware.nl/code/mu/";
-    changelog = "https://github.com/djcb/mu/releases/tag/v${version}";
+    changelog = "https://github.com/djcb/mu/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [
       antono
       chvp
@@ -102,4 +107,4 @@ stdenv.mkDerivation rec {
     mainProgram = "mu";
     platforms = lib.platforms.unix;
   };
-}
+})
