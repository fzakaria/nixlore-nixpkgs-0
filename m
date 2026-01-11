From: "Sven Over" <sven@svenover.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procmail: fix build
Date: Sun, 11 Jan 2026 16:31:26 +0000
Message-ID: <479081.patch.aaf55349e7b0@nixpkgs.nixlore.dev>
In-Reply-To: <479081@nixpkgs.nixlore.dev>
References: <479081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479081/commits/aaf55349e7b0896a3bbbfebe5b28ce2433a97dfa
X-GitHub-Login: spacedentist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

procmail code is not actively maintained and can't be build with gcc15.
Use gcc14 instead.
---
 pkgs/by-name/pr/procmail/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pr/procmail/package.nix b/pkgs/by-name/pr/procmail/package.nix
index 0e24cc7c1ac8..36263f4c2eef 100644
--- a/pkgs/by-name/pr/procmail/package.nix
+++ b/pkgs/by-name/pr/procmail/package.nix
@@ -1,12 +1,16 @@
 {
   lib,
   stdenv,
+  gcc14Stdenv,
   fetchurl,
   fetchpatch,
   buildPackages,
 }:
-
-stdenv.mkDerivation rec {
+let
+  env =
+    if stdenv.cc.isGNU && (lib.versionAtLeast stdenv.cc.version "15") then gcc14Stdenv else stdenv;
+in
+env.mkDerivation rec {
   pname = "procmail";
   version = "3.24";
 
@@ -40,18 +44,18 @@ stdenv.mkDerivation rec {
     .PHONY: install
     " -i Makefile
   ''
-  + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  + lib.optionalString (!env.buildPlatform.canExecute env.hostPlatform) ''
     substituteInPlace src/Makefile.0 \
-      --replace-fail '@./_autotst' '@${stdenv.hostPlatform.emulator buildPackages} ./_autotst'
+      --replace-fail '@./_autotst' '@${env.hostPlatform.emulator buildPackages} ./_autotst'
     sed -e '3i\
-    _autotst() { ${stdenv.hostPlatform.emulator buildPackages} ./_autotst "$@"; } \
-    _locktst() { ${stdenv.hostPlatform.emulator buildPackages} ./_locktst "$@"; } \
+    _autotst() { ${env.hostPlatform.emulator buildPackages} ./_autotst "$@"; } \
+    _locktst() { ${env.hostPlatform.emulator buildPackages} ./_locktst "$@"; } \
     ' -i src/autoconf
   '';
 
   # default target is binaries + manpages; manpages don't cross compile without more work.
-  makeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ "bins" ];
-  installTargets = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+  makeFlags = lib.optionals (!env.buildPlatform.canExecute env.hostPlatform) [ "bins" ];
+  installTargets = lib.optionals (!env.buildPlatform.canExecute env.hostPlatform) [
     "install.bin"
   ];
 
