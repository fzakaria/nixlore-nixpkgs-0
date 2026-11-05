From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] joystickwake: install man page
Date: Thu, 05 Nov 2026 14:34:08 +0000
Message-ID: <583637.patch.6eedf9a6c77d@nixpkgs.nixlore.dev>
In-Reply-To: <583637@nixpkgs.nixlore.dev>
References: <583637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583637/commits/6eedf9a6c77d0b98258595c7a5aee5f386c2712f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joystickwake/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/jo/joystickwake/package.nix b/pkgs/by-name/jo/joystickwake/package.nix
index 1817ba9528e7..9c37e3b64321 100644
--- a/pkgs/by-name/jo/joystickwake/package.nix
+++ b/pkgs/by-name/jo/joystickwake/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromCodeberg,
+  installShellFiles,
   nix-update-script,
   versionCheckHook,
 }:
@@ -27,12 +28,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+    python3Packages.docutils
+  ];
+
   dependencies = with python3Packages; [
     dbus-fast
     pyudev
     python-xlib
   ];
 
+  postInstall = ''
+    rst2man README.rst joystickwake.1
+    installManPage joystickwake.1
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
