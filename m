From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaidan: enable unit tests; sort dependencies
Date: Mon, 08 Dec 2025 16:13:23 +0000
Message-ID: <469026.patch.0288c5c90f65@nixpkgs.nixlore.dev>
In-Reply-To: <469026@nixpkgs.nixlore.dev>
References: <469026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469026/commits/0288c5c90f65bb731c19b24f16fc2c572eb05dd0
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaidan/package.nix | 41 +++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
index db66a12f88a8..b5fd38ab73d0 100644
--- a/pkgs/by-name/ka/kaidan/package.nix
+++ b/pkgs/by-name/ka/kaidan/package.nix
@@ -1,16 +1,21 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitLab,
+  nix-update-script,
+
+  # build
   cmake,
   extra-cmake-modules,
-  pkg-config,
   kdePackages,
+  pkg-config,
+  writableTmpDirAsHomeHook,
+
+  # runtime
+  gst_all_1,
   kdsingleapplication,
-  zxing-cpp,
   qxmpp,
-  gst_all_1,
-  nix-update-script,
+  zxing-cpp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,32 +37,38 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
-    pkg-config
     kdePackages.wrapQtAppsHook
+    pkg-config
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
+    (gst_all_1.gst-plugins-good.override { qt6Support = true; })
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
     kdePackages.kio
     kdePackages.kirigami
     kdePackages.kirigami-addons
     kdePackages.knotifications
-    kdePackages.kquickimageedit
+    kdePackages.kquickimageeditor
     kdePackages.prison
+    kdePackages.qqc2-desktop-style
     kdePackages.qtbase
     kdePackages.qtkeychain
-    kdePackages.qttools
-    kdePackages.qtmultimedia
     kdePackages.qtlocation
-    kdePackages.qqc2-desktop-style
+    kdePackages.qtmultimedia
+    kdePackages.qttools
     kdePackages.sonnet
     kdsingleapplication
-    zxing-cpp
     qxmpp
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    (gst_all_1.gst-plugins-good.override { qt6Support = true; })
+    zxing-cpp
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=ON"
   ];
+
   postInstall = ''
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
   '';
