From: "Thies Oelerich" <thies.oelerich@tuwien.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] plotjuggler: fixed package names according to new xorg naming conventions, added newly required options
Date: Mon, 30 Mar 2026 14:11:46 +0000
Message-ID: <505016.patch.1749cba28aca@nixpkgs.nixlore.dev>
In-Reply-To: <505016@nixpkgs.nixlore.dev>
References: <505016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505016/commits/1749cba28aca9d5120c75110793a2aac8931d3cb
X-GitHub-Login: Thieso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/plotjuggler/default.nix  | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/robotics/plotjuggler/default.nix b/pkgs/applications/science/robotics/plotjuggler/default.nix
index 856908311a5e..36564533769e 100644
--- a/pkgs/applications/science/robotics/plotjuggler/default.nix
+++ b/pkgs/applications/science/robotics/plotjuggler/default.nix
@@ -20,7 +20,12 @@
   stdenv,
   libglvnd,
   wrapQtAppsHook,
-  xorg,
+  libxcb,
+  libxcb-util,
+  libxcb-wm,
+  libxcb-image,
+  libxcb-keysyms,
+  libxcb-render-util,
 }:
 
 mkDerivation rec {
@@ -48,6 +53,9 @@ mkDerivation rec {
     sha256 = "sha256-hGfoU6oK7vh39TRCBTYnlqEsvGLWCsLVRBXh3RDrmnY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
@@ -72,12 +80,12 @@ mkDerivation rec {
     # OpenGL support on Linux
     libglvnd
     # XCB libraries for drag and drop support
-    xorg.libxcb
-    xorg.xcbutil
-    xorg.xcbutilwm
-    xorg.xcbutilimage
-    xorg.xcbutilkeysyms
-    xorg.xcbutilrenderutil
+    libxcb
+    libxcb-util
+    libxcb-wm
+    libxcb-image
+    libxcb-keysyms
+    libxcb-render-util
   ];
 
   cmakeFlags = [
@@ -105,8 +113,8 @@ mkDerivation rec {
     cp -r ${dataTamer}/* $NIX_BUILD_TOP/data_tamer/
     chmod -R u+w $NIX_BUILD_TOP/data_tamer
 
-    # Add WASMER_DIR to cmake flags
-    cmakeFlags="$cmakeFlags -DWASMER_DIR=$WASMER_DIR"
+    # Add WASMER_DIR to cmake flags (array syntax for structuredAttrs)
+    cmakeFlags+=("-DWASMER_DIR=$WASMER_DIR")
   '';
 
   # Rewrite cmake files to use system libraries
