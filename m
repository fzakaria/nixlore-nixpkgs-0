From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lotus: 6.0.0 -> 6.0.5
Date: Wed, 28 Oct 2026 11:48:54 +0000
Message-ID: <580019.patch.c3f47595038e@nixpkgs.nixlore.dev>
In-Reply-To: <580019@nixpkgs.nixlore.dev>
References: <580019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580019/commits/c3f47595038edabca52347a2ed7f008b36ed444c
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lotus/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-lotus/package.nix b/pkgs/by-name/fc/fcitx5-lotus/package.nix
index 0a7a0b3e8c16..b5f01ab3a847 100644
--- a/pkgs/by-name/fc/fcitx5-lotus/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lotus/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   acl,
   cmake,
+  dbus,
   fcitx5,
   fetchFromGitHub,
   gettext,
@@ -11,6 +12,7 @@
   libevdev,
   libinput,
   libnotify,
+  libxcb,
   nix-update-script,
   pkg-config,
   python3,
@@ -29,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-lotus";
-  version = "6.0.0";
+  version = "6.0.5";
 
   src = fetchFromGitHub {
     owner = "LotusInputMethod";
     repo = "fcitx5-lotus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zWOnjTaifwhzIk9QLksf/g3EF/SOg1vJmM4IQ5P1+H8=";
+    hash = "sha256-l9/r6GIghNGl1PCSue1nkl9p+CI/6Au1yA36QcQzFe4=";
   };
 
   passthru = {
@@ -53,11 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     acl
+    dbus
     fcitx5
     kdePackages.extra-cmake-modules
     libevdev
     libinput
     libnotify
+    libxcb
     pythonEnv
     qt6.qtbase
     qt6.qtsvg
@@ -70,9 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
+  doCheck = true;
+
   cmakeFlags = [
     "-DLOTUS_ALT_EXECUTABLE_PREFIX=/nix/store/"
     "-DLOTUS_SETFACL_EXECUTABLE=${acl}/bin/setfacl"
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
   ];
 
   postFixup = ''
