From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dillo: 3.2.0 -> 3.3.0, add update script
Date: Mon, 27 Apr 2026 02:03:34 +0000
Message-ID: <513845.patch.062624d590dd@nixpkgs.nixlore.dev>
In-Reply-To: <513845@nixpkgs.nixlore.dev>
References: <513845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513845/commits/062624d590dd52a05740005be14fd858201c724e
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dillo/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/di/dillo/package.nix b/pkgs/by-name/di/dillo/package.nix
index e27b1d54e3a6..d48d66f85a22 100644
--- a/pkgs/by-name/di/dillo/package.nix
+++ b/pkgs/by-name/di/dillo/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   autoreconfHook,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   fltk_1_3,
   libjpeg,
   libpng,
@@ -12,6 +12,7 @@
   pkg-config,
   stdenv,
   which,
+  nix-update-script,
   # Configurable options
   tlsLibrary ? "libressl",
 }:
@@ -27,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dillo";
-  version = "3.2.0";
+  version = "3.3.0";
 
-  src = fetchFromGitHub {
-    owner = "dillo-browser";
+  src = fetchFromCodeberg {
+    owner = "dillo";
     repo = "dillo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9nJq20iW8/UI3GgXWje+46WDSu3/omd1PN/uTlYCOac=";
+    hash = "sha256-MzfY5Wyrt7ChTxp+BPNuDG10D8CefhgHjuaSvAiquZI=";
   };
 
   nativeBuildInputs = [
@@ -59,6 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://dillo-browser.github.io/";
     description = "Fast graphical web browser with a small footprint";
