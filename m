From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] amethyst-mod-manager: versionCheckHook
Date: Sat, 02 May 2026 12:15:23 +0000
Message-ID: <515858.patch.309db4274bab@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/309db4274bab08a6db433b2b946e706e3b3c43fe
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amethyst-mod-manager/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 72ff537efa49..ab2bb7954adb 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -19,6 +19,7 @@
   rustPlatform,
   umu-launcher,
   util-linux,
+  versionCheckHook,
   vgmstream,
   winetricks,
   xdg-utils,
@@ -73,8 +74,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     qt6.qtbase
   ];
 
-  # no tests
-  doCheck = false;
+  # no upstream tests; only run the version check
+  nativeCheckInputs = [ versionCheckHook ];
 
   postFixup = ''
     makeWrapperArgs+=(
@@ -143,6 +144,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     xdg-utils # xdg-open, xdg-mime, xdg-settings
   ];
 
+  versionCheckProgram = "${placeholder "out"}/bin/amethyst-mod-manager-cli";
+  versionCheckProgramArg = "--version";
+
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
