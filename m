From: "foolofafitz" <slarty79@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchance: 1.1.0 -> 1.4.0
Date: Fri, 23 Oct 2026 11:51:50 +0000
Message-ID: <577814.patch.60e6785e8a4b@nixpkgs.nixlore.dev>
In-Reply-To: <577814@nixpkgs.nixlore.dev>
References: <577814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577814/commits/60e6785e8a4bb19b69f6c8077cc1ad5f0d1c119d
X-GitHub-Login: foolofafitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patchance/package.nix | 36 +++++++++++++++++++--------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pa/patchance/package.nix b/pkgs/by-name/pa/patchance/package.nix
index 577d1dfab333..e677da79e5c3 100644
--- a/pkgs/by-name/pa/patchance/package.nix
+++ b/pkgs/by-name/pa/patchance/package.nix
@@ -3,43 +3,46 @@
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
 
-  installFlags = [ "PREFIX=$(out)" ];
+  installFlags = ["PREFIX=$(out)"];
 
   makeWrapperArgs = [
     "--suffix"
     "LD_LIBRARY_PATH"
     ":"
-    (lib.makeLibraryPath [ libjack2 ])
+    (lib.makeLibraryPath [libjack2])
   ];
 
   preFixup = ''
@@ -53,12 +56,23 @@ python3Packages.buildPythonApplication (finalAttrs: {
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
     mainProgram = "patchance";
     license = lib.licenses.gpl2;
-    maintainers = [ ];
+    maintainers = [];
     platforms = lib.platforms.linux;
   };
 })
