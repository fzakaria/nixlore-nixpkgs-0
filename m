From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imsprog: 1.8.6 -> 1.9.1
Date: Thu, 24 Sep 2026 08:36:57 +0000
Message-ID: <566422.patch.d3294c3e3229@nixpkgs.nixlore.dev>
In-Reply-To: <566422@nixpkgs.nixlore.dev>
References: <566422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566422/commits/d3294c3e32292a998b3832f8098a83142a0f5f96
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change also enables a QT6 based build.

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/im/imsprog/package.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
index 66cb93caa68c..9839d9ae3c2f 100644
--- a/pkgs/by-name/im/imsprog/package.nix
+++ b/pkgs/by-name/im/imsprog/package.nix
@@ -2,42 +2,50 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
   cmake,
   makeWrapper,
   pkg-config,
+
   bash,
+  libftdi1,
   libusb1,
-  qt5,
+  qt6,
   wget,
   zenity,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "imsprog";
-  version = "1.8.6";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "bigbigmdm";
     repo = "IMSProg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wYzhOQfkuXgc3fxYlkx284gu5gIYUH5SppM02WD1YWI=";
+    hash = "sha256-K7biDYnWl4wbQ2t69x5X7/Cz/bWUvWlDeDOeNKrjCTg=";
   };
 
+  env.LC_ALL = "C.UTF-8";
+
   strictDeps = true;
 
   nativeBuildInputs = [
     cmake
     makeWrapper
     pkg-config
-    qt5.wrapQtAppsHook
-    qt5.qttools
+    qt6.wrapQtAppsHook
+    qt6.qttools
   ];
 
   buildInputs = [
     bash # for patching the shebang in bin/IMSProg_database_update
+    libftdi1
     libusb1
-    qt5.qtbase
-    qt5.qtwayland
+    qt6.qtbase
+    qt6.qtwayland
   ];
 
   # change default hardcoded path for chip database file, udev rules et al
