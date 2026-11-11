From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libspectrum: modernize
Date: Wed, 11 Nov 2026 18:40:10 +0000
Message-ID: <586850.patch.542aa2460a15@nixpkgs.nixlore.dev>
In-Reply-To: <586850@nixpkgs.nixlore.dev>
References: <586850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586850/commits/542aa2460a1531809e2521afbeb05e3cd2e7a228
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspectrum/package.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libspectrum/package.nix b/pkgs/by-name/li/libspectrum/package.nix
index 6172c6f23523..8f75fc04e5e7 100644
--- a/pkgs/by-name/li/libspectrum/package.nix
+++ b/pkgs/by-name/li/libspectrum/package.nix
@@ -2,11 +2,12 @@
   lib,
   stdenv,
   fetchurl,
-  perl,
-  pkg-config,
   bzip2,
   glib,
   libgcrypt,
+  perl,
+  pkg-config,
+  pkgConfigCheckHook,
   zlib,
 }:
 
@@ -14,9 +15,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libspectrum";
   version = "1.8.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     url = "mirror://sourceforge/fuse-emulator/libspectrum-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-OjMi+QbwVJhxY8LpcHFgt82jAu5G1kERx8tuwzrcnQQ=";
+    hash = "sha256-OjMi+QbwVJhxY8LpcHFgt82jAu5G1kERx8tuwzrcnQQ=";
   };
 
   nativeBuildInputs = [
@@ -27,18 +31,25 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bzip2
     glib
-    libgcrypt
     zlib
   ];
 
-  enableParallelBuilding = true;
+  propagatedBuildInputs = [ libgcrypt ];
+
   doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+
+  enableParallelBuilding = true;
+  pkgConfigModules = [ "libspectrum" ];
 
   meta = {
-    homepage = "https://fuse-emulator.sourceforge.net/libspectrum.php";
     description = "ZX Spectrum input and output support library";
+    homepage = "https://fuse-emulator.sourceforge.net/libspectrum.php";
+    changelog = "https://sourceforge.net/p/fuse-emulator/libspectrum/ci/libspectrum-${finalAttrs.version}/tree/ChangeLog";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
     maintainers = [ ];
+    platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libspectrum" ];
   };
 })
