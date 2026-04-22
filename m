From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] python3Packages.plover_4: move from plover.dev
Date: Wed, 22 Apr 2026 18:57:06 +0000
Message-ID: <512484.patch.0954aa206e19@nixpkgs.nixlore.dev>
In-Reply-To: <512484@nixpkgs.nixlore.dev>
References: <512484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512484/commits/0954aa206e197559dc7982212ed2ce1319949cd2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/applications/misc/plover/default.nix    | 113 -------------------
 pkgs/development/python-modules/plover/4.nix | 104 +++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 pkgs/top-level/python-packages.nix           |   4 +
 4 files changed, 108 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/misc/plover/default.nix
 create mode 100644 pkgs/development/python-modules/plover/4.nix

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
deleted file mode 100644
index af6620404e52..000000000000
--- a/pkgs/applications/misc/plover/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  lib,
-  config,
-  stdenv,
-  plover,
-  buildPythonPackage ? python3Packages.buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  versionCheckHook,
-  python3Packages,
-  libsForQt5,
-}:
-
-let
-  inherit (python3Packages)
-    buildPythonPackage
-    appdirs
-    babel
-    evdev
-    mock
-    pyqt5
-    pyserial
-    pytestCheckHook
-    pytest-qt
-    plover-stroke
-    rtf-tokenize
-    setuptools
-    wcwidth
-    wheel
-    xlib
-    ;
-  inherit (libsForQt5)
-    wrapQtAppsHook
-    ;
-in
-buildPythonPackage rec {
-  pname = "plover";
-  version = "4.0.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "openstenoproject";
-    repo = "plover";
-    tag = "v${version}";
-    hash = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";
-  };
-
-  postPatch = ''
-    sed -i 's/,<77//g' pyproject.toml # pythonRelaxDepsHook doesn't work for this for some reason
-  '';
-
-  build-system = [
-    babel
-    setuptools
-    pyqt5
-    wheel
-  ];
-  dependencies = [
-    appdirs
-    evdev
-    pyqt5
-    pyserial
-    plover-stroke
-    rtf-tokenize
-    setuptools
-    wcwidth
-    xlib
-  ];
-  nativeBuildInputs = [
-    wrapQtAppsHook
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    versionCheckHook
-    pytest-qt
-    mock
-  ];
-
-  # Segfaults?!
-  disabledTestPaths = [ "test/gui_qt/test_dictionaries_widget.py" ];
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  dontWrapQtApps = true;
-
-  pythonImportsCheck = [ "plover" ];
-
-  meta = {
-    description = "OpenSteno Plover stenography software";
-    homepage = "https://www.openstenoproject.org/plover/";
-    mainProgram = "plover";
-    maintainers = with lib.maintainers; [
-      twey
-      kovirobi
-      pandapip1
-    ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
-// lib.optionalAttrs config.allowAliases {
-  # TODO: After 26.05 branch-off, remove these aliases
-  dev =
-    if lib.versionOlder "25.05" lib.version then
-      throw "plover.dev was renamed. Use plover-dev instead." # added 2025-06-05`
-    else
-      plover;
-  stable = throw "plover.stable was renamed. Use plover instead."; # added 2022-06-05; updated 2025-06-27
-}
diff --git a/pkgs/development/python-modules/plover/4.nix b/pkgs/development/python-modules/plover/4.nix
new file mode 100644
index 000000000000..9c3cd4926213
--- /dev/null
+++ b/pkgs/development/python-modules/plover/4.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  config,
+  stdenv,
+  plover,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  versionCheckHook,
+  appdirs,
+  babel,
+  evdev,
+  mock,
+  pyqt5,
+  pyserial,
+  pytestCheckHook,
+  pytest-qt,
+  plover-stroke,
+  rtf-tokenize,
+  setuptools,
+  wcwidth,
+  wheel,
+  xlib,
+  wrapQtAppsHook,
+}:
+
+buildPythonPackage rec {
+  pname = "plover";
+  version = "4.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "openstenoproject";
+    repo = "plover";
+    tag = "v${version}";
+    hash = "sha256-VpQT25bl8yPG4J9IwLkhSkBt31Y8BgPJdwa88WlreA8=";
+  };
+
+  postPatch = ''
+    sed -i 's/,<77//g' pyproject.toml # pythonRelaxDepsHook doesn't work for this for some reason
+  '';
+
+  build-system = [
+    babel
+    setuptools
+    pyqt5
+    wheel
+  ];
+  dependencies = [
+    appdirs
+    evdev
+    pyqt5
+    pyserial
+    plover-stroke
+    rtf-tokenize
+    setuptools
+    wcwidth
+    xlib
+  ];
+  nativeBuildInputs = [
+    wrapQtAppsHook
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+    pytest-qt
+    mock
+  ];
+
+  # Segfaults?!
+  disabledTestPaths = [ "test/gui_qt/test_dictionaries_widget.py" ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  dontWrapQtApps = true;
+
+  pythonImportsCheck = [ "plover" ];
+
+  meta = {
+    description = "OpenSteno Plover stenography software";
+    homepage = "https://www.openstenoproject.org/plover/";
+    mainProgram = "plover";
+    maintainers = with lib.maintainers; [
+      twey
+      kovirobi
+      pandapip1
+    ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
+// lib.optionalAttrs config.allowAliases {
+  # TODO: After 26.05 branch-off, remove these aliases
+  dev =
+    if lib.versionOlder "25.05" lib.version then
+      throw "plover.dev was renamed. Use plover-dev instead." # added 2025-06-05`
+    else
+      plover;
+  stable = throw "plover.stable was renamed. Use plover instead."; # added 2022-06-05; updated 2025-06-27
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04f00495197a..7eb9ca19ac99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10132,8 +10132,6 @@ with pkgs;
 
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
 
-  plover = callPackage ../applications/misc/plover { };
-
   # perhaps there are better apps for this task? It's how I had configured my previous system.
   # And I don't want to rewrite all rules
   profanity = callPackage ../applications/networking/instant-messengers/profanity (
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 455b6d84bcf2..50ad5bc32506 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12666,6 +12666,10 @@ self: super: with self; {
 
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
 
+  plover_4 = callPackage ../development/python-modules/plover/4.nix {
+    inherit (pkgs.libsForQt5) wrapQtAppsHook;
+  };
+
   pluggy = callPackage ../development/python-modules/pluggy { };
 
   pluginbase = callPackage ../development/python-modules/pluginbase { };
