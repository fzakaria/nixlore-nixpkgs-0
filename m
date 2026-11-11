From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.datalab-platform: switch to qt6
Date: Wed, 11 Nov 2026 17:49:00 +0000
Message-ID: <586824.patch.4843976adf07@nixpkgs.nixlore.dev>
In-Reply-To: <586824@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824/commits/4843976adf075b3795e4eefe535f23c70aacb3d4
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../datalab-platform/default.nix              | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
index 17c4b0bf7553..d8704c012d31 100644
--- a/pkgs/development/python-modules/datalab-platform/default.nix
+++ b/pkgs/development/python-modules/datalab-platform/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 
   # build-time
-  qt5,
+  qt6,
 
   # build-system
   setuptools,
@@ -47,7 +47,7 @@
   sphinxext-opengraph,
   opencv-python-headless,
   pyinstaller,
-  pyqt5,
+  pyqt6,
 
   # tests
   httpx2,
@@ -74,18 +74,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-hbGXTjuSScPgC/nIocIqJWiO5w7DEjCGwh0+iNZTWk0=";
   };
 
-  # NOTE: DataLab is compatible with qt6, but it's apparently not perfect as
-  # the executable segfaults on startup. For now, let's use qt5 which works and
-  # migrate in the future.
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qt5.qtbase
+    qt6.qtbase
+    qt6.qtsvg
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qt5.qtwayland
+    qt6.qtwayland
   ];
 
   build-system = [
@@ -147,13 +145,13 @@ buildPythonPackage (finalAttrs: {
     exe = [
       opencv-python-headless
       pyinstaller
-      pyqt5
+      pyqt6
     ];
     opencv = [
       opencv-python-headless
     ];
     qt = [
-      pyqt5
+      pyqt6
     ];
   };
 
@@ -165,6 +163,9 @@ buildPythonPackage (finalAttrs: {
     versionCheckHook
   ];
 
+  preCheck = ''
+    export QT_PLUGIN_PATH="${lib.getBin qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}:${qt6.qtsvg}/${qt6.qtbase.qtPluginPrefix}"
+  '';
 
   nativeCheckInputs = [
     httpx2
