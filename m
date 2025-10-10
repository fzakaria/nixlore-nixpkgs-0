From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [HACK] python313Packages.pyside6: minimize dependencies
Date: Fri, 10 Oct 2025 07:04:38 +0000
Message-ID: <450577.patch.a0de35084bef@nixpkgs.nixlore.dev>
In-Reply-To: <450577@nixpkgs.nixlore.dev>
References: <450577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450577/commits/a0de35084befbddb4c4ae10e51b6a60cf80b51bc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyside6/default.nix        | 48 +++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index 0a9621aaa2d2..c33ac4a6157a 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -21,30 +21,30 @@ let
     qtbase
 
     # optional
-    qt3d
-    qtcharts
-    qtconnectivity
-    qtdatavis3d
+    # qt3d
+    # qtcharts
+    # qtconnectivity
+    # qtdatavis3d
     qtdeclarative
-    qthttpserver
-    qtmultimedia
-    qtnetworkauth
-    qtquick3d
-    qtremoteobjects
-    qtscxml
-    qtsensors
-    qtspeech
-    qtsvg
-    qtwebchannel
-    qtwebsockets
-    qtwebview
-    qtpositioning
-    qtlocation
-    qtshadertools
-    qtserialport
-    qtserialbus
-    qtgraphs
-    qttools
+    # qthttpserver
+    # qtmultimedia
+    # qtnetworkauth
+    # qtquick3d
+    # qtremoteobjects
+    # qtscxml
+    # qtsensors
+    # qtspeech
+    # qtsvg
+    # qtwebchannel
+    # qtwebsockets
+    # qtwebview
+    # qtpositioning
+    # qtlocation
+    # qtshadertools
+    # qtserialport
+    # qtserialbus
+    # qtgraphs
+    # qttools
   ];
   qt_linked = symlinkJoin {
     name = "qt_linked";
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     if stdenv.hostPlatform.isLinux then
       # qtwebengine fails under darwin
       # see https://github.com/NixOS/nixpkgs/pull/312987
-      packages ++ [ python.pkgs.qt6.qtwebengine ]
+      packages # ++ [ python.pkgs.qt6.qtwebengine ]
     else
       python.pkgs.qt6.darwinVersionInputs
       ++ [
