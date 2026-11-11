From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fuse-emulator: modernize
Date: Wed, 11 Nov 2026 18:40:11 +0000
Message-ID: <586850.patch.c34d96cccb19@nixpkgs.nixlore.dev>
In-Reply-To: <586850@nixpkgs.nixlore.dev>
References: <586850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586850/commits/c34d96cccb19fbbfc0c8900608851b40e602647d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuse-emulator/package.nix | 26 +++++++++++++----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fu/fuse-emulator/package.nix b/pkgs/by-name/fu/fuse-emulator/package.nix
index 4e4fc4398e8f..10ec959fe415 100644
--- a/pkgs/by-name/fu/fuse-emulator/package.nix
+++ b/pkgs/by-name/fu/fuse-emulator/package.nix
@@ -2,17 +2,16 @@
   lib,
   stdenv,
   fetchurl,
-  perl,
-  pkg-config,
-  wrapGAppsHook3,
   SDL2,
-  bzip2,
   glib,
   gtk3,
-  libgcrypt,
   libpng,
   libspectrum,
   libxml2,
+  perl,
+  pkg-config,
+  versionCheckHook,
+  wrapGAppsHook3,
   zlib,
 }:
 
@@ -20,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fuse-emulator";
   version = "1.10.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "mirror://sourceforge/fuse-emulator/fuse-${finalAttrs.version}.tar.gz";
     hash = "sha256-9XzTDxW6xvt6hzsO5AbrABRhdpH2ZcqgHQAWJLSVPpc=";
@@ -33,10 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    bzip2
     glib
     gtk3
-    libgcrypt
     libpng
     libspectrum
     libxml2
@@ -45,15 +45,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--enable-desktop-integration" ];
 
-  enableParallelBuilding = true;
   doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  enableParallelBuilding = true;
 
   meta = {
-    homepage = "https://fuse-emulator.sourceforge.net/";
     description = "ZX Spectrum emulator";
-    mainProgram = "fuse";
+    homepage = "https://fuse-emulator.sourceforge.net/";
+    changelog = "https://sourceforge.net/p/fuse-emulator/fuse/ci/fuse-${finalAttrs.version}/tree/ChangeLog";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
     maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "fuse";
   };
 })
