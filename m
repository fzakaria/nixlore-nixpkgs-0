From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcompris: migrate to by-name
Date: Mon, 14 Jul 2025 14:59:33 +0000
Message-ID: <425121.patch.de8cd44bbd53@nixpkgs.nixlore.dev>
In-Reply-To: <425121@nixpkgs.nixlore.dev>
References: <425121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425121/commits/de8cd44bbd5357c811b2950048e1d8e6fdd6f25e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcompris: add with kdePackages

gcompris: treefmt
---
 pkgs/by-name/gc/gcompris/package.nix | 77 +++++++++++++++++++++++++
 pkgs/games/gcompris/default.nix      | 85 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 77 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/gc/gcompris/package.nix
 delete mode 100644 pkgs/games/gcompris/default.nix

diff --git a/pkgs/by-name/gc/gcompris/package.nix b/pkgs/by-name/gc/gcompris/package.nix
new file mode 100644
index 000000000000..df8f4c6e90f1
--- /dev/null
+++ b/pkgs/by-name/gc/gcompris/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchurl,
+  gettext,
+  gst_all_1,
+  ninja,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gcompris";
+  version = "25.1.1";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/gcompris/qt/src/gcompris-qt-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Y23pFov1/WKPrwYYRfGI8sOF0tp/ksSwRJE5zmxtoSo=";
+  };
+
+  # fix concatenation of absolute paths like
+  # /nix/store/77zcv3vmndif01d4wh1rh0d1dyvyqzpy-gcompris-25.1.1/bin/..//nix/store/77zcv3vmndif01d4wh1rh0d1dyvyqzpy-gcompris-25.1.1/share/gcompris-qt/rcc/core.rcc
+  postPatch = ''
+    substituteInPlace src/core/config.h.in  --replace-fail \
+      "../@_data_dest_dir@" "../share/gcompris-qt"
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "QML_BOX2D_LIBRARY" "${kdePackages.qmlbox2d}/${kdePackages.qtbase.qtQmlPrefix}/Box2D.2.1")
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    gettext
+    ninja
+    kdePackages.qttools
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    with kdePackages;
+    [
+      qmlbox2d
+      qtbase
+      qtcharts
+      qtdeclarative
+      qtimageformats
+      qtmultimedia
+      qtsensors
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+    ]);
+
+  postInstall = ''
+    install -Dm444 ../org.kde.gcompris.appdata.xml -t $out/share/metainfo
+
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  # we need a graphical environment for the tests
+  doCheck = false;
+
+  meta = {
+    description = "High quality educational software suite, including a large number of activities for children aged 2 to 10";
+    homepage = "https://gcompris.net/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "gcompris-qt";
+    maintainers = with lib.maintainers; [ guibou ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/games/gcompris/default.nix b/pkgs/games/gcompris/default.nix
deleted file mode 100644
index 2e51314004cd..000000000000
--- a/pkgs/games/gcompris/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchurl,
-  gettext,
-  gst_all_1,
-  ninja,
-  wrapQtAppsHook,
-  qmlbox2d,
-  qtbase,
-  qtcharts,
-  qtdeclarative,
-  qtimageformats,
-  qtmultimedia,
-  qtsensors,
-  qttools,
-  extra-cmake-modules,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gcompris";
-  version = "25.1.1";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/gcompris/qt/src/gcompris-qt-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Y23pFov1/WKPrwYYRfGI8sOF0tp/ksSwRJE5zmxtoSo=";
-  };
-
-  # fix concatenation of absolute paths like
-  # /nix/store/77zcv3vmndif01d4wh1rh0d1dyvyqzpy-gcompris-25.1.1/bin/..//nix/store/77zcv3vmndif01d4wh1rh0d1dyvyqzpy-gcompris-25.1.1/share/gcompris-qt/rcc/core.rcc
-  postPatch = ''
-    substituteInPlace src/core/config.h.in  --replace-fail \
-      "../@_data_dest_dir@" "../share/gcompris-qt"
-  '';
-
-  cmakeFlags = [
-    (lib.cmakeFeature "QML_BOX2D_LIBRARY" "${qmlbox2d}/${qtbase.qtQmlPrefix}/Box2D.2.1")
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    gettext
-    ninja
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      qmlbox2d
-      qtbase
-      qtcharts
-      qtdeclarative
-      qtimageformats
-      qtmultimedia
-      qtsensors
-    ]
-    ++ (with gst_all_1; [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-    ]);
-
-  postInstall = ''
-    install -Dm444 ../org.kde.gcompris.appdata.xml -t $out/share/metainfo
-
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  # we need a graphical environment for the tests
-  doCheck = false;
-
-  meta = {
-    description = "High quality educational software suite, including a large number of activities for children aged 2 to 10";
-    homepage = "https://gcompris.net/";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "gcompris-qt";
-    maintainers = with lib.maintainers; [ guibou ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d9af12de2a7..7ea1ad059879 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14785,8 +14785,6 @@ with pkgs;
 
   garden-of-coloured-lights = callPackage ../games/garden-of-coloured-lights { allegro = allegro4; };
 
-  gcompris = kdePackages.callPackage ../games/gcompris { };
-
   gl-gsync-demo = callPackage ../games/gl-gsync-demo {
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
   };
