From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-glib: enable strictDeps, structuredAttrs, modernize
Date: Wed, 09 Dec 2026 23:16:52 +0000
Message-ID: <600087.patch.b8e6ef359b20@nixpkgs.nixlore.dev>
In-Reply-To: <600087@nixpkgs.nixlore.dev>
References: <600087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600087/commits/b8e6ef359b201b2ce06913b66ae868dededce95d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-glib/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbus-glib/package.nix b/pkgs/by-name/db/dbus-glib/package.nix
index 231d0ab12410..11c5193eca46 100644
--- a/pkgs/by-name/db/dbus-glib/package.nix
+++ b/pkgs/by-name/db/dbus-glib/package.nix
@@ -9,6 +9,7 @@
   libiconv,
   dbus,
   glib,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://dbus.freedesktop.org/releases/dbus-glib/dbus-glib-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-4/PUSH4og4AHcO1Yme0RG9xLpwVq80olXExGrYokhvM=";
+    hash = "sha256-4/PUSH4og4AHcO1Yme0RG9xLpwVq80olXExGrYokhvM=";
   };
 
   outputs = [
@@ -43,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     "--exec-prefix=${placeholder "dev"}"
   ]
@@ -52,7 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false;
 
-  passthru = { inherit dbus glib; };
+  passthru = {
+    inherit dbus glib;
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  __structuredAttrs = true;
 
   meta = {
     changelog = "https://gitlab.freedesktop.org/dbus/dbus-glib/-/blob/dbus-glib-${finalAttrs.version}/NEWS";
@@ -65,5 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "dbus-binding-tool";
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "dbus-glib-1" ];
   };
 })
