From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] procmail: fix sema-unused-def-lambda-witharg-formal
Date: Tue, 19 May 2026 13:12:26 +0000
Message-ID: <521940.patch.30cd187d3bf6@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/30cd187d3bf67285853cfb954c8f4cc4b15ef618
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/pr/procmail/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/procmail/package.nix b/pkgs/by-name/pr/procmail/package.nix
index 19041cefc29f..145ebecb40d1 100644
--- a/pkgs/by-name/pr/procmail/package.nix
+++ b/pkgs/by-name/pr/procmail/package.nix
@@ -5,13 +5,13 @@
   fetchurl,
   fetchpatch,
   buildPackages,
-}@args:
+}:
 
 let
-  stdenv = if args.stdenv.cc.isGNU then gcc14Stdenv else args.stdenv;
+  effectiveStdenv = if stdenv.cc.isGNU then gcc14Stdenv else stdenv;
 in
 
-stdenv.mkDerivation (finalAttrs: {
+effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "procmail";
   version = "3.24";
 
@@ -45,20 +45,24 @@ stdenv.mkDerivation (finalAttrs: {
     .PHONY: install
     " -i Makefile
   ''
-  + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+  + lib.optionalString (!effectiveStdenv.buildPlatform.canExecute effectiveStdenv.hostPlatform) ''
     substituteInPlace src/Makefile.0 \
-      --replace-fail '@./_autotst' '@${stdenv.hostPlatform.emulator buildPackages} ./_autotst'
+      --replace-fail '@./_autotst' '@${effectiveStdenv.hostPlatform.emulator buildPackages} ./_autotst'
     sed -e '3i\
-    _autotst() { ${stdenv.hostPlatform.emulator buildPackages} ./_autotst "$@"; } \
-    _locktst() { ${stdenv.hostPlatform.emulator buildPackages} ./_locktst "$@"; } \
+    _autotst() { ${effectiveStdenv.hostPlatform.emulator buildPackages} ./_autotst "$@"; } \
+    _locktst() { ${effectiveStdenv.hostPlatform.emulator buildPackages} ./_locktst "$@"; } \
     ' -i src/autoconf
   '';
 
   # default target is binaries + manpages; manpages don't cross compile without more work.
-  makeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ "bins" ];
-  installTargets = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "install.bin"
+  makeFlags = lib.optionals (!effectiveStdenv.buildPlatform.canExecute effectiveStdenv.hostPlatform) [
+    "bins"
   ];
+  installTargets =
+    lib.optionals (!effectiveStdenv.buildPlatform.canExecute effectiveStdenv.hostPlatform)
+      [
+        "install.bin"
+      ];
 
   meta = {
     description = "Mail processing and filtering utility";
