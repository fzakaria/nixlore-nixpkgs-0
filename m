From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ktactilefeedback: rename from qt6Packages.ktactilefeedback
Date: Thu, 04 Jun 2026 22:19:43 +0000
Message-ID: <528151.patch.7439e6378ccd@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/7439e6378ccd71a5f28a7b6599bb5928684802ef
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kt/ktactilefeedback/package.nix  | 62 ++++++++++++++++++
 .../lomiri/qml/lomiri-ui-toolkit/default.nix  |  2 +-
 .../libraries/ktactilefeedback/default.nix    | 65 -------------------
 pkgs/top-level/qt6-packages.nix               |  5 +-
 4 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/kt/ktactilefeedback/package.nix
 delete mode 100644 pkgs/development/libraries/ktactilefeedback/default.nix

diff --git a/pkgs/by-name/kt/ktactilefeedback/package.nix b/pkgs/by-name/kt/ktactilefeedback/package.nix
new file mode 100644
index 000000000000..42134dd0900d
--- /dev/null
+++ b/pkgs/by-name/kt/ktactilefeedback/package.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  unstableGitUpdater,
+  cmake,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ktactilefeedback";
+  version = "0-unstable-2025-07-25";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "jbbgameich";
+    repo = "ktactilefeedback";
+    rev = "da7858aaa125588d4c309f273afefff93222e8f9";
+    hash = "sha256-VEGZkA6bWuKJK6fk4u6RB5aMV8fbabD8ymm8HC/ddzg=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    kdePackages.extra-cmake-modules
+    kdePackages.qtbase
+    kdePackages.qtmultimedia
+  ];
+
+  # Library
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    # Need to run these post-install, so QML import path exists
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
+  ];
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckTarget = "test";
+  preInstallCheck = ''
+    export QML2_IMPORT_PATH=$out/${kdePackages.qtbase.qtQmlPrefix}:${lib.getBin kdePackages.qtdeclarative}/${kdePackages.qtbase.qtQmlPrefix}
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Tactile feedback library for Qt";
+    homepage = "https://invent.kde.org/jbbgameich/ktactilefeedback";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [
+      OPNA2608
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
index e022cad10bbf..09723cb65aac 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
@@ -13,7 +13,7 @@
   glib,
   kdePackages,
   # Used on Qt6
-  ktactilefeedback ? null,
+  ktactilefeedback,
   libevdev,
   lttng-ust,
   mesa,
diff --git a/pkgs/development/libraries/ktactilefeedback/default.nix b/pkgs/development/libraries/ktactilefeedback/default.nix
deleted file mode 100644
index 2337b25b289b..000000000000
--- a/pkgs/development/libraries/ktactilefeedback/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  unstableGitUpdater,
-  cmake,
-  extra-cmake-modules,
-  qtbase,
-  qtdeclarative,
-  qtmultimedia,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ktactilefeedback";
-  version = "0-unstable-2025-07-25";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "jbbgameich";
-    repo = "ktactilefeedback";
-    rev = "da7858aaa125588d4c309f273afefff93222e8f9";
-    hash = "sha256-VEGZkA6bWuKJK6fk4u6RB5aMV8fbabD8ymm8HC/ddzg=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  buildInputs = [
-    extra-cmake-modules
-    qtbase
-    qtmultimedia
-  ];
-
-  # Library
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    # Need to run these post-install, so QML import path exists
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
-  ];
-
-  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  installCheckTarget = "test";
-  preInstallCheck = ''
-    export QML2_IMPORT_PATH=$out/${qtbase.qtQmlPrefix}:${lib.getBin qtdeclarative}/${qtbase.qtQmlPrefix}
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Tactile feedback library for Qt";
-    homepage = "https://invent.kde.org/jbbgameich/ktactilefeedback";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [
-      OPNA2608
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index ef44c682d664..3a1aa91f6ad3 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -62,8 +62,6 @@ makeScopeWithSplicing' {
 
       futuresql = callPackage ../development/libraries/futuresql { };
 
-      ktactilefeedback = kdePackages.callPackage ../development/libraries/ktactilefeedback { };
-
       libiodata = callPackage ../development/libraries/libiodata { };
 
       libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
@@ -157,6 +155,9 @@ makeScopeWithSplicing' {
       fcitx5-configtool = throw ''
         'qt6Packages.fcitx5-configtool' has been replaced by top-level 'fcitx5-configtool'.
       ''; # Added 2026-11-01
+      ktactilefeedback = throw ''
+        'qt6Packages.ktactilefeedback' has been replaced by top-level 'ktactilefeedback'
+      ''; # Added 2026-11-01
       kquickimageedit = throw ''
         'qt6Packages.kquickimageedit' has been replaced by 'kdePackages.kquickimageeditor'.
       ''; # Added 2026-11-01
