From: "thomX75" <155175728+thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsuae-launcher: 3.1.70 -> 3.2.35
Date: Sat, 21 Nov 2026 20:06:55 +0000
Message-ID: <591446.patch.a7c7664db363@nixpkgs.nixlore.dev>
In-Reply-To: <591446@nixpkgs.nixlore.dev>
References: <591446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591446/commits/a7c7664db3633bf3d11881ebe11000ad7141f8c8
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FrodeSolheim/fs-uae-launcher/releases/tag/v3.2.35

Assisted-by: Claude (claude.ai) Sonnet 5.5
---
 pkgs/by-name/fs/fsuae-launcher/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fs/fsuae-launcher/package.nix b/pkgs/by-name/fs/fsuae-launcher/package.nix
index 016638cee84e..08139a3cc05d 100644
--- a/pkgs/by-name/fs/fsuae-launcher/package.nix
+++ b/pkgs/by-name/fs/fsuae-launcher/package.nix
@@ -1,30 +1,34 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   fsuae,
   gettext,
   python3Packages,
   stdenv,
-  libsForQt5,
+  kdePackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fs-uae-launcher";
-  version = "3.1.70";
+  version = "3.2.35";
 
-  src = fetchurl {
-    url = "https://fs-uae.net/files/FS-UAE-Launcher/Stable/${finalAttrs.version}/fs-uae-launcher-${finalAttrs.version}.tar.xz";
-    hash = "sha256-yvJ8sa44V13SEUJ6C9SgS+N2ZFH5+20TTL2ICY9A36c=";
+  src = fetchFromGitHub {
+    owner = "FrodeSolheim";
+    repo = "fs-uae-launcher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ggzius1jVtjWerzBpY5oLcPqymN9IVDCwQz+bW9igGg=";
   };
 
   nativeBuildInputs = [
     gettext
+    kdePackages.qtbase
+    kdePackages.wrapQtAppsHook
     python3Packages.python
-    libsForQt5.wrapQtAppsHook
+    python3Packages.pyopengl
   ];
 
   buildInputs = with python3Packages; [
-    pyqt5
+    pyqt6
     requests
     setuptools
   ];
