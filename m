From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xboard: 4.9.1 -> 4.9.1-unstable-2026-08-03
Date: Tue, 04 Aug 2026 22:10:19 +0000
Message-ID: <549318.patch.e8a7941fb7b6@nixpkgs.nixlore.dev>
In-Reply-To: <549318@nixpkgs.nixlore.dev>
References: <549318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549318/commits/e8a7941fb7b69be138a690bd19bccd4a878bbb21
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from gtk2 to gtk3

Upstream no longer does releases, but development is active
---
 pkgs/by-name/xb/xboard/package.nix | 36 +++++++++++++++---------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 46a7a5660bb5..c82e89b8686f 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchgit,
   libx11,
   xorgproto,
   libxt,
@@ -18,29 +17,26 @@
   librsvg,
   cairo,
   pango,
-  gtk2,
+  gtk3,
+  autoreconfHook,
+  perl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xboard";
-  version = "4.9.1";
+  version = "4.9.1-unstable-2026-08-03";
 
-  src = fetchurl {
-    url = "mirror://gnu/xboard/xboard-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-Ky5T6EKK2bbo3IpVs6UYM4GRGk2uLABy+pYpa7sZcNY=";
+  src = fetchgit {
+    url = "https://https.git.savannah.gnu.org/git/xboard.git";
+    rev = "46b3c1d4ea45529cb2054516ff50feb902628d1c";
+    sha256 = "sha256-P21e6ikimEvm0k98RCeEuvC/ZVtWbosXzioOB18tUbI=";
   };
 
-  patches = [
-    # Pull patch pending upstream inclusion for -fno-common toolchain support:
-    #   https://savannah.gnu.org/patch/index.php?10211
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://savannah.gnu.org/patch/download.php?file_id=53275";
-      sha256 = "sha256-ZOo9jAy1plFjhC5HXJQvXL+Zf7FL14asV3G4AwfgqTY=";
-    })
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    perl
   ];
-
-  nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
     xorgproto
@@ -56,9 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     librsvg
     cairo
     pango
-    gtk2
+    gtk3
   ];
 
+  preConfigure = ''
+    patchShebangs .
+  '';
+
   meta = {
     description = "GUI for chess engines";
     mainProgram = "xboard";
