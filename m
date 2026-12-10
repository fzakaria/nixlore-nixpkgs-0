From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdc1394: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 11:34:25 +0000
Message-ID: <600299.patch.5c89b3d4950a@nixpkgs.nixlore.dev>
In-Reply-To: <600299@nixpkgs.nixlore.dev>
References: <600299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600299/commits/5c89b3d4950a56a1dda3d221988208a182f9734f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdc1394/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libdc1394/package.nix b/pkgs/by-name/li/libdc1394/package.nix
index 5f4a5e4e3f62..150143676eba 100644
--- a/pkgs/by-name/li/libdc1394/package.nix
+++ b/pkgs/by-name/li/libdc1394/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libraw1394,
   libusb1,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -12,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/libdc1394/libdc1394-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-U3zreN087ycaGD9KF2GR0c7PhfAlUg5r03WLDhnmYJ8=";
+    hash = "sha256-U3zreN087ycaGD9KF2GR0c7PhfAlUg5r03WLDhnmYJ8=";
   };
 
   hardeningDisable = [
@@ -22,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libusb1 ] ++ lib.optional stdenv.hostPlatform.isLinux libraw1394;
 
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Capture and control API for IIDC compliant cameras";
     homepage = "https://sourceforge.net/projects/libdc1394/";
@@ -29,5 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     mainProgram = "dc1394_reset_bus";
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libdc1394-2" ];
   };
 })
