From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] csound-qt: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:58 +0000
Message-ID: <453254.patch.851a3d65acb7@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/851a3d65acb7ff91aea96279e9969ff6a1ee26c0
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/csound/csound-qt/default.nix        | 69 -------------------
 .../audio/csound/csound-qt/rtmidipath.patch   | 17 -----
 pkgs/by-name/cs/csound-qt/package.nix         | 66 ++++++++++++++++++
 pkgs/by-name/cs/csound-qt/rtmidipath.patch    | 17 +++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 83 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/applications/audio/csound/csound-qt/default.nix
 delete mode 100644 pkgs/applications/audio/csound/csound-qt/rtmidipath.patch
 create mode 100644 pkgs/by-name/cs/csound-qt/package.nix
 create mode 100644 pkgs/by-name/cs/csound-qt/rtmidipath.patch

diff --git a/pkgs/applications/audio/csound/csound-qt/default.nix b/pkgs/applications/audio/csound/csound-qt/default.nix
deleted file mode 100644
index 9ff6bb2de902..000000000000
--- a/pkgs/applications/audio/csound/csound-qt/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  csound,
-  desktop-file-utils,
-  fetchFromGitHub,
-  python3,
-  python-qt,
-  qmake,
-  qtwebengine,
-  qtxmlpatterns,
-  rtmidi,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "csound-qt";
-  version = "1.1.3";
-
-  src = fetchFromGitHub {
-    owner = "CsoundQt";
-    repo = "CsoundQt";
-    rev = "v${version}";
-    hash = "sha256-ZdQwWRAr6AKLmZ/L0lSxIlvWRLoZIKinn7BAQiR+luk=";
-  };
-
-  patches = [
-    ./rtmidipath.patch
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    qtwebengine
-    qtxmlpatterns
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    csound
-    desktop-file-utils
-    rtmidi
-  ];
-
-  qmakeFlags = [
-    "qcs.pro"
-    "CONFIG+=rtmidi"
-    "CONFIG+=pythonqt"
-    "CONFIG+=record_support"
-    "CONFIG+=html_webengine"
-    "CSOUND_INCLUDE_DIR=${csound}/include/csound"
-    "CSOUND_LIBRARY_DIR=${csound}/lib"
-    "RTMIDI_DIR=${rtmidi.src}"
-    "PYTHONQT_SRC_DIR=${python-qt.src}"
-    "PYTHONQT_LIB_DIR=${python-qt}/lib"
-    "LIBS+=-L${python-qt}/lib"
-    "INSTALL_DIR=${placeholder "out"}"
-    "SHARE_DIR=${placeholder "out"}/share"
-    "PYTHON_DIR=${python3}"
-    "PYTHON_VERSION=3.${python3.sourceVersion.minor}"
-  ];
-
-  meta = with lib; {
-    description = "CsoundQt is a frontend for Csound with editor, integrated help, widgets and other features";
-    homepage = "https://csoundqt.github.io/";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ hlolli ];
-  };
-}
diff --git a/pkgs/applications/audio/csound/csound-qt/rtmidipath.patch b/pkgs/applications/audio/csound/csound-qt/rtmidipath.patch
deleted file mode 100644
index 4e22295d43ff..000000000000
--- a/pkgs/applications/audio/csound/csound-qt/rtmidipath.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/src.pri b/src/src.pri
-index e5e0c896..9a9fa513 100644
---- a/src/src.pri
-+++ b/src/src.pri
-@@ -155,9 +155,9 @@ pythonqt {
-         "src/pyqcsobject.cpp"
- }
- rtmidi {
--    HEADERS += "src/../$${RTMIDI_DIR}/RtMidi.h"
--    SOURCES += "src/../$${RTMIDI_DIR}/RtMidi.cpp"
--    INCLUDEPATH += src/../$${RTMIDI_DIR}
-+    HEADERS += "$${RTMIDI_DIR}/RtMidi.h"
-+    SOURCES += "$${RTMIDI_DIR}/RtMidi.cpp"
-+    INCLUDEPATH += $${RTMIDI_DIR}
- }
- 
- perfThread_build {
diff --git a/pkgs/by-name/cs/csound-qt/package.nix b/pkgs/by-name/cs/csound-qt/package.nix
new file mode 100644
index 000000000000..1ef8907eaf19
--- /dev/null
+++ b/pkgs/by-name/cs/csound-qt/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  csound,
+  desktop-file-utils,
+  fetchFromGitHub,
+  python3,
+  python-qt,
+  rtmidi,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "csound-qt";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "CsoundQt";
+    repo = "CsoundQt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZdQwWRAr6AKLmZ/L0lSxIlvWRLoZIKinn7BAQiR+luk=";
+  };
+
+  patches = [
+    ./rtmidipath.patch
+  ];
+
+  nativeBuildInputs = with libsForQt5; [
+    qmake
+    qtwebengine
+    qtxmlpatterns
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    csound
+    desktop-file-utils
+    rtmidi
+  ];
+
+  qmakeFlags = [
+    "qcs.pro"
+    "CONFIG+=rtmidi"
+    "CONFIG+=pythonqt"
+    "CONFIG+=record_support"
+    "CONFIG+=html_webengine"
+    "CSOUND_INCLUDE_DIR=${csound}/include/csound"
+    "CSOUND_LIBRARY_DIR=${csound}/lib"
+    "RTMIDI_DIR=${rtmidi.src}"
+    "PYTHONQT_SRC_DIR=${python-qt.src}"
+    "PYTHONQT_LIB_DIR=${python-qt}/lib"
+    "LIBS+=-L${python-qt}/lib"
+    "INSTALL_DIR=${placeholder "out"}"
+    "SHARE_DIR=${placeholder "out"}/share"
+    "PYTHON_DIR=${python3}"
+    "PYTHON_VERSION=3.${python3.sourceVersion.minor}"
+  ];
+
+  meta = {
+    description = "CsoundQt is a frontend for Csound with editor, integrated help, widgets and other features";
+    homepage = "https://csoundqt.github.io/";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ hlolli ];
+  };
+})
diff --git a/pkgs/by-name/cs/csound-qt/rtmidipath.patch b/pkgs/by-name/cs/csound-qt/rtmidipath.patch
new file mode 100644
index 000000000000..4e22295d43ff
--- /dev/null
+++ b/pkgs/by-name/cs/csound-qt/rtmidipath.patch
@@ -0,0 +1,17 @@
+diff --git a/src/src.pri b/src/src.pri
+index e5e0c896..9a9fa513 100644
+--- a/src/src.pri
++++ b/src/src.pri
+@@ -155,9 +155,9 @@ pythonqt {
+         "src/pyqcsobject.cpp"
+ }
+ rtmidi {
+-    HEADERS += "src/../$${RTMIDI_DIR}/RtMidi.h"
+-    SOURCES += "src/../$${RTMIDI_DIR}/RtMidi.cpp"
+-    INCLUDEPATH += src/../$${RTMIDI_DIR}
++    HEADERS += "$${RTMIDI_DIR}/RtMidi.h"
++    SOURCES += "$${RTMIDI_DIR}/RtMidi.cpp"
++    INCLUDEPATH += $${RTMIDI_DIR}
+ }
+ 
+ perfThread_build {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0fcde01139ea..e17dbe4f5c9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10893,8 +10893,6 @@ with pkgs;
 
   copyq = qt6Packages.callPackage ../applications/misc/copyq { };
 
-  csound-qt = libsForQt5.callPackage ../applications/audio/csound/csound-qt { };
-
   codeblocksFull = codeblocks.override { contribPlugins = true; };
 
   cudatext-qt = callPackage ../applications/editors/cudatext { widgetset = "qt5"; };
