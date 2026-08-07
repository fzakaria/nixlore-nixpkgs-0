From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lightdm: 1.32.0 -> 1.33.0
Date: Fri, 07 Aug 2026 10:56:47 +0000
Message-ID: <550143.patch.709d4c350790@nixpkgs.nixlore.dev>
In-Reply-To: <550143@nixpkgs.nixlore.dev>
References: <550143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550143/commits/709d4c3507903fee676d382d7a350f0f72f8fe25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ubuntu/lightdm/compare/1.32.0...1.33.0
---
 pkgs/by-name/li/lightdm/package.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/lightdm/package.nix b/pkgs/by-name/li/lightdm/package.nix
index a7822f5ef563..0bc4f2733e6a 100644
--- a/pkgs/by-name/li/lightdm/package.nix
+++ b/pkgs/by-name/li/lightdm/package.nix
@@ -28,14 +28,18 @@
   fetchpatch,
   withQt5 ? false,
   qt5,
+  withQt6 ? false,
+  qt6,
   yelp-tools,
   yelp-xsl,
   nixosTests,
 }:
 
+assert !(withQt5 && withQt6);
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightdm";
-  version = "1.32.0";
+  version = "1.33.0";
 
   outputs = [
     "out"
@@ -46,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ubuntu";
     repo = "lightdm";
     tag = finalAttrs.version;
-    sha256 = "sha256-ttNlhWD0Ran4d3QvZ+PxbFbSUGMkfrRm+hJdQxIDJvM=";
+    hash = "sha256-/OgG3jtqxCl3tAXHs+LaAkEAAun+bsUm5pZBffv1AWg=";
   };
 
   nativeBuildInputs = [
@@ -74,7 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
     pam
     polkit
   ]
-  ++ lib.optional withQt5 qt5.qtbase;
+  ++ lib.optional withQt5 qt5.qtbase
+  ++ lib.optional withQt6 qt6.qtbase;
 
   patches = [
     # Adds option to disable writing dmrc files
@@ -96,7 +101,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
+  preConfigure =
+    lib.optionalString withQt6 ''
+      # See m4/qt-validate-moc.m4 for how moc is found.
+      export PATH=${buildPackages.qt6Packages.qtbase}/libexec:$PATH
+    ''
+    + ''
+      NOCONFIGURE=1 ./autogen.sh
+    '';
 
   configureFlags = [
     "--localstatedir=/var"
@@ -104,7 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-tests"
     "--disable-dmrc"
   ]
-  ++ lib.optional withQt5 "--enable-liblightdm-qt5";
+  ++ lib.optional withQt5 "--enable-liblightdm-qt5"
+  ++ lib.optional withQt6 "--enable-liblightdm-qt6";
 
   installFlags = [
     "sysconfdir=${placeholder "out"}/etc"
@@ -113,10 +126,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   prePatch = ''
     substituteInPlace autogen.sh \
-      --replace "which" "${buildPackages.busybox}/bin/which"
+      --replace-fail "which" "${buildPackages.busybox}/bin/which"
 
     substituteInPlace src/shared-data-manager.c \
-      --replace /bin/rm ${busybox}/bin/rm
+      --replace-fail /bin/rm ${busybox}/bin/rm
   '';
 
   postInstall = ''
