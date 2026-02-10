From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anilibria-winmaclinux: migrate to by-name
Date: Tue, 10 Feb 2026 14:41:05 +0000
Message-ID: <489107.patch.e95f197c9cf4@nixpkgs.nixlore.dev>
In-Reply-To: <489107@nixpkgs.nixlore.dev>
References: <489107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489107/commits/e95f197c9cf49c25d71e4dbc2f50e252bd9c48bb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-installation-paths.patch         |  24 ----
 .../0002-disable-version-check.patch          |  12 --
 .../video/anilibria-winmaclinux/default.nix   | 115 ------------------
 .../0001-fix-installation-paths.patch         |  24 ++++
 .../0002-disable-version-check.patch          |  12 ++
 .../an/anilibria-winmaclinux/package.nix      | 110 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 146 insertions(+), 153 deletions(-)
 delete mode 100644 pkgs/applications/video/anilibria-winmaclinux/0001-fix-installation-paths.patch
 delete mode 100644 pkgs/applications/video/anilibria-winmaclinux/0002-disable-version-check.patch
 delete mode 100644 pkgs/applications/video/anilibria-winmaclinux/default.nix
 create mode 100644 pkgs/by-name/an/anilibria-winmaclinux/0001-fix-installation-paths.patch
 create mode 100644 pkgs/by-name/an/anilibria-winmaclinux/0002-disable-version-check.patch
 create mode 100644 pkgs/by-name/an/anilibria-winmaclinux/package.nix

diff --git a/pkgs/applications/video/anilibria-winmaclinux/0001-fix-installation-paths.patch b/pkgs/applications/video/anilibria-winmaclinux/0001-fix-installation-paths.patch
deleted file mode 100644
index 14f9799e46bd..000000000000
--- a/pkgs/applications/video/anilibria-winmaclinux/0001-fix-installation-paths.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/AniLibria.pro b/AniLibria.pro
-index 3eb7213..ea571ff 100644
---- a/AniLibria.pro
-+++ b/AniLibria.pro
-@@ -271,17 +271,8 @@ QML_IMPORT_PATH =
- # Additional import path used to resolve QML modules just for Qt Quick Designer
- QML_DESIGNER_IMPORT_PATH =
- 
--# Default rules for deployment.
--!flatpak{
--    qnx: target.path = /tmp/$${TARGET}/bin
--    else: unix:!android: target.path = /opt/$${TARGET}/bin
--}else{
--    target.path = $$PREFIX/bin
--}
--!isEmpty(target.path) {
--    unix: INSTALLS += target desktop $${UNIX_ICONS}
--    else:macx: INSTALLS += target
--}
-+target.path = $$PREFIX/bin
-+INSTALLS += target $${UNIX_ICONS}
- 
- flatpak {
-     metadata.path = $$PREFIX/share/metainfo
diff --git a/pkgs/applications/video/anilibria-winmaclinux/0002-disable-version-check.patch b/pkgs/applications/video/anilibria-winmaclinux/0002-disable-version-check.patch
deleted file mode 100644
index f8f00f15be1c..000000000000
--- a/pkgs/applications/video/anilibria-winmaclinux/0002-disable-version-check.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/AniLibria.pro b/AniLibria.pro
-index 3eb7213..3d39ec9 100644
---- a/AniLibria.pro
-+++ b/AniLibria.pro
-@@ -174,7 +174,6 @@ unix {
- DEFINES += QT_DEPRECATED_WARNINGS
- 
- # If you need not check version remove or comment this line
--DEFINES += USE_VERSION_CHECK
- 
- # You can also make your code fail to compile if it uses deprecated APIs.
- # In order to do so, uncomment the following line.
diff --git a/pkgs/applications/video/anilibria-winmaclinux/default.nix b/pkgs/applications/video/anilibria-winmaclinux/default.nix
deleted file mode 100644
index edc86454c5ef..000000000000
--- a/pkgs/applications/video/anilibria-winmaclinux/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  pkg-config,
-  qtbase,
-  qtquickcontrols2,
-  qtwebsockets,
-  qtmultimedia,
-  gst_all_1,
-  wrapQtAppsHook,
-  makeDesktopItem,
-  copyDesktopItems,
-
-  withVLC ? true,
-  libvlc,
-  withMPV ? true,
-  mpv-unwrapped,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "anilibria-winmaclinux";
-  version = "2.2.34";
-
-  src = fetchFromGitHub {
-    owner = "anilibria";
-    repo = "anilibria-winmaclinux";
-    rev = version;
-    hash = "sha256-58NFlB6viWXG13J+RBzMj6LlYFClpWpGQ/aCNxJ5wKQ=";
-  };
-
-  sourceRoot = "${src.name}/src";
-
-  qmakeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ]
-  ++ lib.optionals withVLC [ "CONFIG+=unixvlc" ]
-  ++ lib.optionals withMPV [ "CONFIG+=unixmpv" ];
-
-  patches = [
-    ./0001-fix-installation-paths.patch
-    ./0002-disable-version-check.patch
-  ];
-
-  preConfigure = ''
-    substituteInPlace AniLibria.pro \
-      --replace "\$\$PREFIX" '${placeholder "out"}'
-  '';
-
-  qtWrapperArgs = [
-    "--prefix GST_PLUGIN_PATH : ${
-      (
-        with gst_all_1;
-        lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
-          gst-plugins-bad
-          gst-plugins-good
-          gst-plugins-base
-          gst-libav
-          gstreamer
-        ]
-      )
-    }"
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    qtbase
-    qtquickcontrols2
-    qtwebsockets
-    qtmultimedia
-  ]
-  ++ (with gst_all_1; [
-    gst-plugins-bad
-    gst-plugins-good
-    gst-plugins-base
-    gst-libav
-    gstreamer
-  ])
-  ++ lib.optionals withVLC [ libvlc ]
-  ++ lib.optionals withMPV [ mpv-unwrapped.dev ];
-
-  desktopItems = [
-    (makeDesktopItem rec {
-      name = "AniLibria";
-      desktopName = name;
-      icon = "anilibria";
-      comment = meta.description;
-      genericName = "AniLibria desktop client";
-      categories = [
-        "Qt"
-        "AudioVideo"
-        "Player"
-      ];
-      keywords = [ "anime" ];
-      exec = name;
-      terminal = false;
-    })
-  ];
-
-  meta = {
-    homepage = "https://github.com/anilibria/anilibria-winmaclinux";
-    description = "AniLibria cross platform desktop client";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
-    inherit (qtbase.meta) platforms;
-    mainProgram = "AniLibria";
-  };
-}
diff --git a/pkgs/by-name/an/anilibria-winmaclinux/0001-fix-installation-paths.patch b/pkgs/by-name/an/anilibria-winmaclinux/0001-fix-installation-paths.patch
new file mode 100644
index 000000000000..14f9799e46bd
--- /dev/null
+++ b/pkgs/by-name/an/anilibria-winmaclinux/0001-fix-installation-paths.patch
@@ -0,0 +1,24 @@
+diff --git a/AniLibria.pro b/AniLibria.pro
+index 3eb7213..ea571ff 100644
+--- a/AniLibria.pro
++++ b/AniLibria.pro
+@@ -271,17 +271,8 @@ QML_IMPORT_PATH =
+ # Additional import path used to resolve QML modules just for Qt Quick Designer
+ QML_DESIGNER_IMPORT_PATH =
+ 
+-# Default rules for deployment.
+-!flatpak{
+-    qnx: target.path = /tmp/$${TARGET}/bin
+-    else: unix:!android: target.path = /opt/$${TARGET}/bin
+-}else{
+-    target.path = $$PREFIX/bin
+-}
+-!isEmpty(target.path) {
+-    unix: INSTALLS += target desktop $${UNIX_ICONS}
+-    else:macx: INSTALLS += target
+-}
++target.path = $$PREFIX/bin
++INSTALLS += target $${UNIX_ICONS}
+ 
+ flatpak {
+     metadata.path = $$PREFIX/share/metainfo
diff --git a/pkgs/by-name/an/anilibria-winmaclinux/0002-disable-version-check.patch b/pkgs/by-name/an/anilibria-winmaclinux/0002-disable-version-check.patch
new file mode 100644
index 000000000000..f8f00f15be1c
--- /dev/null
+++ b/pkgs/by-name/an/anilibria-winmaclinux/0002-disable-version-check.patch
@@ -0,0 +1,12 @@
+diff --git a/AniLibria.pro b/AniLibria.pro
+index 3eb7213..3d39ec9 100644
+--- a/AniLibria.pro
++++ b/AniLibria.pro
+@@ -174,7 +174,6 @@ unix {
+ DEFINES += QT_DEPRECATED_WARNINGS
+ 
+ # If you need not check version remove or comment this line
+-DEFINES += USE_VERSION_CHECK
+ 
+ # You can also make your code fail to compile if it uses deprecated APIs.
+ # In order to do so, uncomment the following line.
diff --git a/pkgs/by-name/an/anilibria-winmaclinux/package.nix b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
new file mode 100644
index 000000000000..0dc7db129217
--- /dev/null
+++ b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  pkg-config,
+  gst_all_1,
+  makeDesktopItem,
+  copyDesktopItems,
+
+  withVLC ? true,
+  libvlc,
+  withMPV ? true,
+  mpv-unwrapped,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "anilibria-winmaclinux";
+  version = "2.2.34";
+
+  src = fetchFromGitHub {
+    owner = "anilibria";
+    repo = "anilibria-winmaclinux";
+    rev = version;
+    hash = "sha256-58NFlB6viWXG13J+RBzMj6LlYFClpWpGQ/aCNxJ5wKQ=";
+  };
+
+  sourceRoot = "${src.name}/src";
+
+  qmakeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ]
+  ++ lib.optionals withVLC [ "CONFIG+=unixvlc" ]
+  ++ lib.optionals withMPV [ "CONFIG+=unixmpv" ];
+
+  patches = [
+    ./0001-fix-installation-paths.patch
+    ./0002-disable-version-check.patch
+  ];
+
+  preConfigure = ''
+    substituteInPlace AniLibria.pro \
+      --replace "\$\$PREFIX" '${placeholder "out"}'
+  '';
+
+  qtWrapperArgs = [
+    "--prefix GST_PLUGIN_PATH : ${
+      (
+        with gst_all_1;
+        lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
+          gst-plugins-bad
+          gst-plugins-good
+          gst-plugins-base
+          gst-libav
+          gstreamer
+        ]
+      )
+    }"
+  ];
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtquickcontrols2
+    libsForQt5.qtwebsockets
+    libsForQt5.qtmultimedia
+  ]
+  ++ (with gst_all_1; [
+    gst-plugins-bad
+    gst-plugins-good
+    gst-plugins-base
+    gst-libav
+    gstreamer
+  ])
+  ++ lib.optionals withVLC [ libvlc ]
+  ++ lib.optionals withMPV [ mpv-unwrapped.dev ];
+
+  desktopItems = [
+    (makeDesktopItem rec {
+      name = "AniLibria";
+      desktopName = name;
+      icon = "anilibria";
+      comment = meta.description;
+      genericName = "AniLibria desktop client";
+      categories = [
+        "Qt"
+        "AudioVideo"
+        "Player"
+      ];
+      keywords = [ "anime" ];
+      exec = name;
+      terminal = false;
+    })
+  ];
+
+  meta = {
+    homepage = "https://github.com/anilibria/anilibria-winmaclinux";
+    description = "AniLibria cross platform desktop client";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
+    inherit (libsForQt5.qtbase.meta) platforms;
+    mainProgram = "AniLibria";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4579e14b233f..5d3289a9e80e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9541,8 +9541,6 @@ with pkgs;
 
   activitywatch = callPackage ../applications/office/activitywatch/wrapper.nix { };
 
-  anilibria-winmaclinux = libsForQt5.callPackage ../applications/video/anilibria-winmaclinux { };
-
   masterpdfeditor4 = libsForQt5.callPackage ../applications/misc/masterpdfeditor4 { };
 
   inherit
