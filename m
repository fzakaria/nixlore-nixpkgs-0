From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] joystickwake: modernize
Date: Thu, 05 Nov 2026 14:34:06 +0000
Message-ID: <583637.patch.d99bc3ac3a41@nixpkgs.nixlore.dev>
In-Reply-To: <583637@nixpkgs.nixlore.dev>
References: <583637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583637/commits/d99bc3ac3a41c16eda00d76d949510923f49768e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joystickwake/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jo/joystickwake/package.nix b/pkgs/by-name/jo/joystickwake/package.nix
index 4fb89a65a572..982363de1147 100644
--- a/pkgs/by-name/jo/joystickwake/package.nix
+++ b/pkgs/by-name/jo/joystickwake/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromCodeberg,
+  nix-update-script,
+  versionCheckHook,
 }:
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "joystickwake";
   version = "1.0";
   pyproject = true;
@@ -15,11 +17,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-p2zhoOLO3WLyn5U6X1c4diywNBmOZNb7Y9l9RoZDlQo=";
   };
 
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     setuptools
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     dbus-fast
     pyudev
     python-xlib
@@ -27,9 +29,16 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   postInstall = ''
     # autostart file
-    ln -s $out/${python3.sitePackages}/etc $out/etc
+    ln -s $out/${python3Packages.python.sitePackages}/etc $out/etc
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Joystick-aware screen waker";
     mainProgram = "joystickwake";
@@ -38,6 +47,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       This program works around the problem by suppressing screen blankers while joystick activity is detected.
     '';
     homepage = "https://codeberg.org/forestix/joystickwake";
+    changelog = "https://codeberg.org/forestix/joystickwake/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ bertof ];
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
