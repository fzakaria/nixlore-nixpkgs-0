From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qr-backup: drop reference to pkgs
Date: Wed, 25 Nov 2026 15:39:54 +0000
Message-ID: <593136.patch.e26b5e540baf@nixpkgs.nixlore.dev>
In-Reply-To: <593136@nixpkgs.nixlore.dev>
References: <593136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593136/commits/e26b5e540bafd80c30a11223e58400fa64077122
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qr/qr-backup/package.nix | 28 ++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/qr/qr-backup/package.nix b/pkgs/by-name/qr/qr-backup/package.nix
index 6bd6488f8769..54aa01cd315a 100644
--- a/pkgs/by-name/qr/qr-backup/package.nix
+++ b/pkgs/by-name/qr/qr-backup/package.nix
@@ -2,7 +2,10 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  pkgs,
+  which,
+  zbar,
+  graphicsmagick-imagemagick-compat,
+  gnupg,
   installShellFiles,
   nix-update-script,
   versionCheckHook,
@@ -26,15 +29,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installShellFiles
   ];
 
-  dependencies = with pkgs; [
-    python3Packages.pillow
-    python3Packages.qrcode
-    python3Packages.reedsolo
-    which
-    zbar
-    graphicsmagick-imagemagick-compat
-    gnupg
-  ];
+  dependencies =
+    (with python3Packages; [
+      pillow
+      qrcode
+      reedsolo
+    ])
+    ++ [
+      which
+      zbar
+      graphicsmagick-imagemagick-compat
+      gnupg
+    ];
 
   patches = [
     # Backported from the upstream master branch so we can `doCheck` on
@@ -70,7 +76,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doCheck = true;
   doInstallCheck = true;
-  nativeCheckInputs = with pkgs; [
+  nativeCheckInputs = [
     versionCheckHook
     which
     zbar
