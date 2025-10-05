From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mu: 1.12.12 -> 1.12.13
Date: Sun, 05 Oct 2025 00:26:20 +0000
Message-ID: <448695.patch.7154737e6bad@nixpkgs.nixlore.dev>
In-Reply-To: <448695@nixpkgs.nixlore.dev>
References: <448695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448695/commits/7154737e6badeae651d366c12eb4f90413aba5fa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/djcb/mu/releases/tag/v1.12.13
(cherry picked from commit 4fcb5e4845c012046f95409a0c4953692d99b737)
---
 pkgs/by-name/mu/mu/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mu/mu/package.nix b/pkgs/by-name/mu/mu/package.nix
index 42e29fed7dd2..795995513c70 100644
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
@@ -93,8 +98,8 @@ stdenv.mkDerivation rec {
     description = "Collection of utilities for indexing and searching Maildirs";
     license = licenses.gpl3Plus;
     homepage = "https://www.djcbsoftware.nl/code/mu/";
-    changelog = "https://github.com/djcb/mu/releases/tag/v${version}";
-    maintainers = with maintainers; [
+    changelog = "https://github.com/djcb/mu/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
       antono
       chvp
       peterhoeg
@@ -102,4 +107,4 @@ stdenv.mkDerivation rec {
     mainProgram = "mu";
     platforms = platforms.unix;
   };
-}
+})
