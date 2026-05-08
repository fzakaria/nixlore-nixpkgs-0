From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpeditor: 7.1.1 -> 7.1.1-unstable-2026-04-07
Date: Fri, 08 May 2026 05:18:53 +0000
Message-ID: <517923.patch.146ffb43f739@nixpkgs.nixlore.dev>
In-Reply-To: <517923@nixpkgs.nixlore.dev>
References: <517923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517923/commits/146ffb43f7390536c081d348f77b5e815352e67f
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the KF5 syntax-highlighting dependency required by the Qt5 version is about to be removed, we are packaging the unreleased Qt6 branch instead.
---
 pkgs/by-name/cp/cpeditor/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cp/cpeditor/package.nix b/pkgs/by-name/cp/cpeditor/package.nix
index 839d49adf4a8..d6320e3be7e4 100644
--- a/pkgs/by-name/cp/cpeditor/package.nix
+++ b/pkgs/by-name/cp/cpeditor/package.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libsForQt5,
+  qt6,
+  kdePackages,
   pkg-config,
   cmake,
   ninja,
@@ -12,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpeditor";
-  version = "7.1.1";
+  version = "7.1.1-unstable-2026-04-07";
 
   src = fetchFromGitHub {
     owner = "cpeditor";
     repo = "cpeditor";
-    tag = finalAttrs.version;
-    hash = "sha256-zEK3137DjQmuc7Y4c/HF0n37bdokj9ci2/agSaG7nZE=";
+    rev = "912784abcbfb38d70911c45d15a308c339894cec";
+    hash = "sha256-udpDsYve1QIQTT75Xk8HHBV1lTTTjauDMyfJKbShgEs=";
     fetchSubmodules = true;
   };
 
@@ -26,13 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
-    libsForQt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
     python3
   ];
+
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qttools
-    libsForQt5.syntax-highlighting
+    qt6.qtbase
+    qt6.qttools
+    qt6.qt5compat
+    kdePackages.syntax-highlighting
   ];
 
   postPatch = ''
