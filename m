From: "foolofafitz" <slarty79@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchance: 1.1.0 -> 1.4.0
Date: Fri, 23 Oct 2026 12:16:40 +0000
Message-ID: <577827.patch.be7844e0c2eb@nixpkgs.nixlore.dev>
In-Reply-To: <577827@nixpkgs.nixlore.dev>
References: <577827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577827/commits/be7844e0c2ebef1e55bedbe2d3963758b9bb5f20
X-GitHub-Login: foolofafitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patchance/package.nix | 30 ++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pa/patchance/package.nix b/pkgs/by-name/pa/patchance/package.nix
index 577d1dfab333..75e4c9469be9 100644
--- a/pkgs/by-name/pa/patchance/package.nix
+++ b/pkgs/by-name/pa/patchance/package.nix
@@ -3,33 +3,36 @@
   fetchurl,
   python3Packages,
   libjack2,
-  qt5,
+  qt6,
   which,
   bash,
 }:
-
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "patchance";
-  version = "1.1.0";
+  version = "1.4.0";
 
   src = fetchurl {
     url = "https://github.com/Houston4444/Patchance/releases/download/v${finalAttrs.version}/Patchance-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-wlkEKkPH2C/y7TQicIVycWbtLUdX2hICcUWi7nFN51w=";
+    hash = "sha256-U7/l+zz8T1cmEEYwr68N+J6G/K0rbJFmKUOveeVv7kw=";
   };
 
   pyproject = false;
 
   nativeBuildInputs = [
-    python3Packages.pyqt5 # pyuic5 and pyrcc5 to build resources.
-    qt5.qttools # lrelease to build translations.
+    python3Packages.pyqt6 # pyuic6 and pyrcc6 to build resources.
+    qt6.qttools # lrelease to build translations.
     which # which to find lrelease.
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
     libjack2
     bash
   ];
-  propagatedBuildInputs = [ python3Packages.pyqt5 ];
+  propagatedBuildInputs = [
+    python3Packages.pyqt6
+    python3Packages.qtpy
+    python3Packages.jack-client
+  ];
 
   dontWrapQtApps = true; # The program is a python script.
 
@@ -53,6 +56,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
     done
   '';
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'rcc -g python' '$(RCC) -g python'
+  '';
+
+  makeFlags = [
+    "QT_VERSION=6"
+    "QT_API=PyQt6"
+    "RCC=${qt6.qtbase}/libexec/rcc"
+  ];
+
   meta = {
     homepage = "https://github.com/Houston4444/Patchance";
     description = "JACK Patchbay GUI";
