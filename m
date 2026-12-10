From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgudev: enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 11:49:07 +0000
Message-ID: <600307.patch.492aae77b579@nixpkgs.nixlore.dev>
In-Reply-To: <600307@nixpkgs.nixlore.dev>
References: <600307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600307/commits/492aae77b57920bc029a0c2d53112d060477e0d0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgudev/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgudev/package.nix b/pkgs/by-name/li/libgudev/package.nix
index 90c29d39fb0e..c4852768dbad 100644
--- a/pkgs/by-name/li/libgudev/package.nix
+++ b/pkgs/by-name/li/libgudev/package.nix
@@ -16,6 +16,7 @@
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
     # The relative location of LD_PRELOAD works for Glibc but not for other loaders (e.g. pkgsMusl)
     substituteInPlace tests/meson.build \
-      --replace "LD_PRELOAD=libumockdev-preload.so.0" "LD_PRELOAD=${lib.getLib umockdev}/lib/libumockdev-preload.so.0"
+      --replace-fail "LD_PRELOAD=libumockdev-preload.so.0" "LD_PRELOAD=${lib.getLib umockdev}/lib/libumockdev-preload.so.0"
   '';
 
   strictDeps = true;
@@ -76,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # https://gitlab.gnome.org/GNOME/libgudev/-/issues/10
   preCheck = ''
-    mesonCheckFlagsArray=( $(meson test --list | grep -v libgudev:test-gudevdevice) )
+    mesonCheckFlags=( $(meson test --list | grep -v libgudev:test-gudevdevice) )
   '';
 
   passthru = {
@@ -84,13 +85,17 @@ stdenv.mkDerivation (finalAttrs: {
       packageName = "libgudev";
       versionPolicy = "none";
     };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library that provides GObject bindings for libudev";
     homepage = "https://gitlab.gnome.org/GNOME/libgudev";
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl2Plus;
+    pkgConfigModules = [ "gudev-1.0" ];
   };
 })
