From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] joystickwake: install autostart file directly
Date: Thu, 05 Nov 2026 14:34:07 +0000
Message-ID: <583637.patch.fa49f4c9e2cf@nixpkgs.nixlore.dev>
In-Reply-To: <583637@nixpkgs.nixlore.dev>
References: <583637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583637/commits/fa49f4c9e2cf8ddbd0da1a4c428de529a1537de4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joystickwake/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/jo/joystickwake/package.nix b/pkgs/by-name/jo/joystickwake/package.nix
index 982363de1147..1817ba9528e7 100644
--- a/pkgs/by-name/jo/joystickwake/package.nix
+++ b/pkgs/by-name/jo/joystickwake/package.nix
@@ -17,6 +17,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-p2zhoOLO3WLyn5U6X1c4diywNBmOZNb7Y9l9RoZDlQo=";
   };
 
+  # Make the path relative to put it under $out instead of /etc
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "/etc/xdg/autostart" "etc/xdg/autostart"
+  '';
+
   build-system = with python3Packages; [
     setuptools
   ];
@@ -27,11 +33,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python-xlib
   ];
 
-  postInstall = ''
-    # autostart file
-    ln -s $out/${python3Packages.python.sitePackages}/etc $out/etc
-  '';
-
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
