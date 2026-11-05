From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] joystickwake: format with pedantix
Date: Thu, 05 Nov 2026 14:34:09 +0000
Message-ID: <583637.patch.47e2bdcdfdaf@nixpkgs.nixlore.dev>
In-Reply-To: <583637@nixpkgs.nixlore.dev>
References: <583637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583637/commits/47e2bdcdfdafd8e94db0b439833beae858fd2e0c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joystickwake/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jo/joystickwake/package.nix b/pkgs/by-name/jo/joystickwake/package.nix
index 9c37e3b64321..97d4b92d8c6c 100644
--- a/pkgs/by-name/jo/joystickwake/package.nix
+++ b/pkgs/by-name/jo/joystickwake/package.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  python3Packages,
   fetchFromCodeberg,
   installShellFiles,
   nix-update-script,
+  python3Packages,
   versionCheckHook,
 }:
+
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "joystickwake";
   version = "1.0";
@@ -44,24 +45,25 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installManPage joystickwake.1
   '';
 
+  doInstallCheck = true;
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
-  doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Joystick-aware screen waker";
-    mainProgram = "joystickwake";
     longDescription = ''
       Linux gamers often find themselves unexpectedly staring at a blank screen, because their display server fails to recognize game controllers as input devices, allowing the screen blanker to activate during gameplay.
       This program works around the problem by suppressing screen blankers while joystick activity is detected.
     '';
     homepage = "https://codeberg.org/forestix/joystickwake";
     changelog = "https://codeberg.org/forestix/joystickwake/releases/tag/${finalAttrs.src.tag}";
-    maintainers = with lib.maintainers; [ bertof ];
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bertof ];
     platforms = lib.platforms.linux;
+    mainProgram = "joystickwake";
   };
 })
