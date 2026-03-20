From: "dichgrem" <brcefy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cool-retro-term: 1.2.0 -> 2.0.0-beta1
Date: Fri, 20 Mar 2026 02:53:28 +0000
Message-ID: <501506.patch.bb5bab0c4f3e@nixpkgs.nixlore.dev>
In-Reply-To: <501506@nixpkgs.nixlore.dev>
References: <501506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501506/commits/bb5bab0c4f3e4d9a963c70b587423af45b2593c1
X-GitHub-Login: Dichgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cool-retro-term/package.nix | 45 ++++++++++++---------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/co/cool-retro-term/package.nix b/pkgs/by-name/co/cool-retro-term/package.nix
index 11023013463c..c3bc51d96893 100644
--- a/pkgs/by-name/co/cool-retro-term/package.nix
+++ b/pkgs/by-name/co/cool-retro-term/package.nix
@@ -1,41 +1,48 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  libsForQt5,
+  fetchgit,
+  qt6,
   nixosTests,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.2.0";
+  version = "2.0.0-beta1";
   pname = "cool-retro-term";
 
-  src = fetchFromGitHub {
-    owner = "Swordfish90";
-    repo = "cool-retro-term";
-    tag = finalAttrs.version;
-    hash = "sha256-PewHLVmo+RTBHIQ/y2FBkgXsIvujYd7u56JdFC10B4c=";
+  src = fetchgit {
+    url = "https://github.com/Swordfish90/cool-retro-term";
+    rev = "4c11f0800ba0ad3d32dd76179b58cf9ea1def412";
+    fetchSubmodules = true;
+    hash = "sha256-zr/10rBRJ40EmX1wTB9QZuQAljPHoWCDPiS2/6GVfVs=";
   };
 
-  patchPhase = ''
-    sed -i -e '/qmltermwidget/d' cool-retro-term.pro
-  '';
-
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qmltermwidget
-    libsForQt5.qtquickcontrols2
-    libsForQt5.qtgraphicaleffects
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    qt6.qt5compat
   ];
 
   nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.wrapQtAppsHook
+    qt6.qmake
+    qt6.wrapQtAppsHook
   ];
 
   installFlags = [ "INSTALL_ROOT=$(out)" ];
 
+  qtWrapperArgs = [
+    "--prefix NIXPKGS_QT6_QML_IMPORT_PATH : ${placeholder "out"}/lib/qt-6/qml"
+  ];
+
   preFixup = ''
+    if [ -d $out/nix/store ]; then
+      find $out/nix/store -name "QMLTermWidget" -type d | while read src; do
+        mkdir -p $out/lib/qt-6/qml
+        cp -r "$src" $out/lib/qt-6/qml/
+      done
+      rm -rf $out/nix/store
+    fi
+
     mv $out/usr/share $out/share
     mv $out/usr/bin $out/bin
     rmdir $out/usr
