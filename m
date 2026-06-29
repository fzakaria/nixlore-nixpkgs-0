From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiimms-iso-tools: fuse -> fuse3
Date: Mon, 29 Jun 2026 02:43:26 +0000
Message-ID: <536514.patch.c6f6b8e26cc7@nixpkgs.nixlore.dev>
In-Reply-To: <536514@nixpkgs.nixlore.dev>
References: <536514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536514/commits/c6f6b8e26cc7bbc38eea3e83ea54632796bf906d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works with no issues
---
 pkgs/by-name/wi/wiimms-iso-tools/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wiimms-iso-tools/package.nix b/pkgs/by-name/wi/wiimms-iso-tools/package.nix
index 703cbbf37f56..0cb2050214f2 100644
--- a/pkgs/by-name/wi/wiimms-iso-tools/package.nix
+++ b/pkgs/by-name/wi/wiimms-iso-tools/package.nix
@@ -5,7 +5,8 @@
   fetchpatch,
   zlib,
   ncurses,
-  fuse,
+  fuse3,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     zlib
     ncurses
-    fuse
+    fuse3
   ];
 
   patches = [
@@ -50,6 +51,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./install.sh --no-sudo
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/wit";
+
   meta = {
     homepage = "https://wit.wiimm.de";
     description = "Set of command line tools to manipulate Wii and GameCube ISO images and WBFS containers";
