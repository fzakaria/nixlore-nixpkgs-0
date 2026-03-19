From: "Sebastian Kowalak" <sebastian@skowalak.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_088/100]_libinput:_1.29.2_=E2=86=92_1.31.0?=
Date: Thu, 19 Mar 2026 11:27:12 +0000
Message-ID: <501286.patch.44e17297dfa1@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/44e17297dfa17cd29a80294a3213737434254607
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/libinput/libinput/-/compare/1.29.2...1.31.0
---
 pkgs/development/libraries/libinput/default.nix       | 10 ++++------
 .../libraries/libinput/udev-absolute-path.patch       | 11 -----------
 2 files changed, 4 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/development/libraries/libinput/udev-absolute-path.patch

diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 7da2a96338ca..d1f433474798 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -7,6 +7,7 @@
   meson,
   ninja,
   libevdev,
+  lua5_4,
   mtdev,
   udev,
   wacomSupport ? stdenv.hostPlatform.isLinux,
@@ -53,7 +54,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libinput";
-  version = "1.29.2";
+  version = "1.31.0";
 
   outputs = [
     "bin"
@@ -66,13 +67,9 @@ stdenv.mkDerivation rec {
     owner = "libinput";
     repo = "libinput";
     rev = version;
-    hash = "sha256-oxDGUbZebxAmBd2j51qV9Jn8SXBjUX2NPRgkxbDz7Dk=";
+    hash = "sha256-sDe8BxR3E5CQj/RjuFWW2XSWb8tu98dtDuBSpACYkvY=";
   };
 
-  patches = [
-    ./udev-absolute-path.patch
-  ];
-
   nativeBuildInputs = [
     pkg-config
     meson
@@ -87,6 +84,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libevdev
+    lua5_4
     mtdev
     (python3.withPackages (
       pp: with pp; [
diff --git a/pkgs/development/libraries/libinput/udev-absolute-path.patch b/pkgs/development/libraries/libinput/udev-absolute-path.patch
deleted file mode 100644
index 5c85b8639486..000000000000
--- a/pkgs/development/libraries/libinput/udev-absolute-path.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/meson.build
-+++ b/meson.build
-@@ -100,7 +100,7 @@
-      args : model_quirks)
- 
- udev_rules_config = configuration_data()
--udev_rules_config.set('UDEV_TEST_PATH', '')
-+udev_rules_config.set('UDEV_TEST_PATH', dir_udev + '/')
- configure_file(input : 'udev/80-libinput-device-groups.rules.in',
- 	       output : '80-libinput-device-groups.rules',
- 	       install : true,
