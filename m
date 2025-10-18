From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/29] jamesdsp: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:47 +0000
Message-ID: <453254.patch.6e90cd6ff337@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/6e90cd6ff337dd6ea49aa7cd6af6bd47b015e595
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/jamesdsp/default.nix  | 123 ------------------
 .../audio/jamesdsp/fix-build-on-qt6_9.diff    |  22 ----
 .../ja/jamesdsp/fix-build-on-qt6_9.diff       |  22 ++++
 pkgs/by-name/ja/jamesdsp/package.nix          | 119 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +-
 5 files changed, 142 insertions(+), 147 deletions(-)
 delete mode 100644 pkgs/applications/audio/jamesdsp/default.nix
 delete mode 100644 pkgs/applications/audio/jamesdsp/fix-build-on-qt6_9.diff
 create mode 100644 pkgs/by-name/ja/jamesdsp/fix-build-on-qt6_9.diff
 create mode 100644 pkgs/by-name/ja/jamesdsp/package.nix

diff --git a/pkgs/applications/audio/jamesdsp/default.nix b/pkgs/applications/audio/jamesdsp/default.nix
deleted file mode 100644
index a3917e48f509..000000000000
--- a/pkgs/applications/audio/jamesdsp/default.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{
-  copyDesktopItems,
-  fetchFromGitHub,
-  fetchpatch,
-  glibmm,
-  gst_all_1,
-  lib,
-  libarchive,
-  makeDesktopItem,
-  pipewire,
-  pkg-config,
-  pulseaudio,
-  qmake,
-  qtbase,
-  qtsvg,
-  qtwayland,
-  stdenv,
-  usePipewire ? true,
-  usePulseaudio ? false,
-  wrapQtAppsHook,
-}:
-
-assert lib.asserts.assertMsg (
-  usePipewire != usePulseaudio
-) "You need to enable one and only one of pulseaudio or pipewire support";
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "jamesdsp";
-  version = "2.7.0";
-
-  src = fetchFromGitHub {
-    owner = "Audio4Linux";
-    repo = "JDSP4Linux";
-    fetchSubmodules = true;
-    rev = finalAttrs.version;
-    hash = "sha256-eVndqIqJ3DRceuFMT++g2riXq0CL5r+TWbvzvaYIfZ8=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    copyDesktopItems
-    wrapQtAppsHook
-  ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/Audio4Linux/JDSP4Linux/pull/241.patch";
-      hash = "sha256-RtVKlw2ca8An4FodeD0RN95z9yHDHBgAxsEwLAmW7co=";
-      name = "fix-build-with-new-pipewire.patch";
-    })
-    ./fix-build-on-qt6_9.diff
-  ];
-
-  buildInputs = [
-    glibmm
-    libarchive
-    qtbase
-    qtsvg
-    qtwayland
-  ]
-  ++ lib.optionals usePipewire [
-    pipewire
-  ]
-  ++ lib.optionals usePulseaudio [
-    pulseaudio
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gstreamer
-  ];
-
-  preFixup = lib.optionalString usePulseaudio ''
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  qmakeFlags = lib.optionals usePulseaudio [ "CONFIG+=USE_PULSEAUDIO" ];
-
-  # https://github.com/Audio4Linux/JDSP4Linux/issues/228
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=incompatible-pointer-types"
-    "-Wno-error=implicit-int"
-    "-Wno-error=implicit-function-declaration"
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "jamesdsp";
-      desktopName = "JamesDSP";
-      genericName = "Audio effects processor";
-      exec = "jamesdsp";
-      icon = "jamesdsp";
-      comment = "JamesDSP for Linux";
-      categories = [
-        "AudioVideo"
-        "Audio"
-      ];
-      startupNotify = false;
-      keywords = [
-        "equalizer"
-        "audio"
-        "effect"
-      ];
-    })
-  ];
-
-  postInstall = ''
-    install -D resources/icons/icon.png $out/share/pixmaps/jamesdsp.png
-    install -D resources/icons/icon.svg $out/share/icons/hicolor/scalable/apps/jamesdsp.svg
-  '';
-
-  meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = "Audio effect processor for PipeWire clients";
-    mainProgram = "jamesdsp";
-    homepage = "https://github.com/Audio4Linux/JDSP4Linux";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      pasqui23
-      wineee
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/audio/jamesdsp/fix-build-on-qt6_9.diff b/pkgs/applications/audio/jamesdsp/fix-build-on-qt6_9.diff
deleted file mode 100644
index 9706aa8eb614..000000000000
--- a/pkgs/applications/audio/jamesdsp/fix-build-on-qt6_9.diff
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/subprojects/AutoEqIntegration/AeqPackageManager.cpp b/src/subprojects/AutoEqIntegration/AeqPackageManager.cpp
-index 01940a1..2ec9c5b 100644
---- a/src/subprojects/AutoEqIntegration/AeqPackageManager.cpp
-+++ b/src/subprojects/AutoEqIntegration/AeqPackageManager.cpp
-@@ -133,7 +133,7 @@ QtPromise::QPromise<AeqVersion> AeqPackageManager::getLocalVersion()
-     return QtPromise::QPromise<AeqVersion>{[&](
-         const QtPromise::QPromiseResolve<AeqVersion>& resolve,
-                 const QtPromise::QPromiseReject<AeqVersion>& reject) {
--            QFile versionJson = (databaseDirectory() + "/version.json");
-+            QFile versionJson(databaseDirectory() + "/version.json");
-             if(!versionJson.exists())
-             {
-                 reject();
-@@ -159,7 +159,7 @@ QtPromise::QPromise<QVector<AeqMeasurement>> AeqPackageManager::getLocalIndex()
-     return QtPromise::QPromise<QVector<AeqMeasurement>>{[&](
-         const QtPromise::QPromiseResolve<QVector<AeqMeasurement>>& resolve,
-                 const QtPromise::QPromiseReject<QVector<AeqMeasurement>>& reject) {
--            QFile indexJson = (databaseDirectory() + "/index.json");
-+            QFile indexJson(databaseDirectory() + "/index.json");
-             if(!indexJson.exists())
-             {
-                 reject();
diff --git a/pkgs/by-name/ja/jamesdsp/fix-build-on-qt6_9.diff b/pkgs/by-name/ja/jamesdsp/fix-build-on-qt6_9.diff
new file mode 100644
index 000000000000..9706aa8eb614
--- /dev/null
+++ b/pkgs/by-name/ja/jamesdsp/fix-build-on-qt6_9.diff
@@ -0,0 +1,22 @@
+diff --git a/src/subprojects/AutoEqIntegration/AeqPackageManager.cpp b/src/subprojects/AutoEqIntegration/AeqPackageManager.cpp
+index 01940a1..2ec9c5b 100644
+--- a/src/subprojects/AutoEqIntegration/AeqPackageManager.cpp
++++ b/src/subprojects/AutoEqIntegration/AeqPackageManager.cpp
+@@ -133,7 +133,7 @@ QtPromise::QPromise<AeqVersion> AeqPackageManager::getLocalVersion()
+     return QtPromise::QPromise<AeqVersion>{[&](
+         const QtPromise::QPromiseResolve<AeqVersion>& resolve,
+                 const QtPromise::QPromiseReject<AeqVersion>& reject) {
+-            QFile versionJson = (databaseDirectory() + "/version.json");
++            QFile versionJson(databaseDirectory() + "/version.json");
+             if(!versionJson.exists())
+             {
+                 reject();
+@@ -159,7 +159,7 @@ QtPromise::QPromise<QVector<AeqMeasurement>> AeqPackageManager::getLocalIndex()
+     return QtPromise::QPromise<QVector<AeqMeasurement>>{[&](
+         const QtPromise::QPromiseResolve<QVector<AeqMeasurement>>& resolve,
+                 const QtPromise::QPromiseReject<QVector<AeqMeasurement>>& reject) {
+-            QFile indexJson = (databaseDirectory() + "/index.json");
++            QFile indexJson(databaseDirectory() + "/index.json");
+             if(!indexJson.exists())
+             {
+                 reject();
diff --git a/pkgs/by-name/ja/jamesdsp/package.nix b/pkgs/by-name/ja/jamesdsp/package.nix
new file mode 100644
index 000000000000..6d7408c76ead
--- /dev/null
+++ b/pkgs/by-name/ja/jamesdsp/package.nix
@@ -0,0 +1,119 @@
+{
+  copyDesktopItems,
+  fetchFromGitHub,
+  fetchpatch,
+  glibmm,
+  gst_all_1,
+  lib,
+  libarchive,
+  makeDesktopItem,
+  pipewire,
+  pkg-config,
+  pulseaudio,
+  stdenv,
+  usePipewire ? true,
+  usePulseaudio ? false,
+  kdePackages,
+}:
+
+assert lib.asserts.assertMsg (
+  usePipewire != usePulseaudio
+) "You need to enable one and only one of pulseaudio or pipewire support";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jamesdsp";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "Audio4Linux";
+    repo = "JDSP4Linux";
+    fetchSubmodules = true;
+    tag = finalAttrs.version;
+    hash = "sha256-eVndqIqJ3DRceuFMT++g2riXq0CL5r+TWbvzvaYIfZ8=";
+  };
+
+  nativeBuildInputs = [
+    kdePackages.qmake
+    pkg-config
+    copyDesktopItems
+    kdePackages.wrapQtAppsHook
+  ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Audio4Linux/JDSP4Linux/pull/241.patch";
+      hash = "sha256-RtVKlw2ca8An4FodeD0RN95z9yHDHBgAxsEwLAmW7co=";
+      name = "fix-build-with-new-pipewire.patch";
+    })
+    ./fix-build-on-qt6_9.diff
+  ];
+
+  buildInputs = [
+    glibmm
+    libarchive
+    kdePackages.qtbase
+    kdePackages.qtsvg
+    kdePackages.qtwayland
+  ]
+  ++ lib.optionals usePipewire [
+    pipewire
+  ]
+  ++ lib.optionals usePulseaudio [
+    pulseaudio
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gstreamer
+  ];
+
+  preFixup = lib.optionalString usePulseaudio ''
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  qmakeFlags = lib.optionals usePulseaudio [ "CONFIG+=USE_PULSEAUDIO" ];
+
+  # https://github.com/Audio4Linux/JDSP4Linux/issues/228
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=incompatible-pointer-types"
+    "-Wno-error=implicit-int"
+    "-Wno-error=implicit-function-declaration"
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "jamesdsp";
+      desktopName = "JamesDSP";
+      genericName = "Audio effects processor";
+      exec = "jamesdsp";
+      icon = "jamesdsp";
+      comment = "JamesDSP for Linux";
+      categories = [
+        "AudioVideo"
+        "Audio"
+      ];
+      startupNotify = false;
+      keywords = [
+        "equalizer"
+        "audio"
+        "effect"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    install -D resources/icons/icon.png $out/share/pixmaps/jamesdsp.png
+    install -D resources/icons/icon.svg $out/share/icons/hicolor/scalable/apps/jamesdsp.svg
+  '';
+
+  meta = {
+    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    description = "Audio effect processor for PipeWire clients";
+    mainProgram = "jamesdsp";
+    homepage = "https://github.com/Audio4Linux/JDSP4Linux";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      pasqui23
+      wineee
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e794aad93dc..99ac71eaeac3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3143,8 +3143,7 @@ with pkgs;
 
   jackett = callPackage ../servers/jackett { };
 
-  jamesdsp = qt6Packages.callPackage ../applications/audio/jamesdsp { };
-  jamesdsp-pulse = qt6Packages.callPackage ../applications/audio/jamesdsp {
+  jamesdsp-pulse = callPackage ../by-name/ja/jamesdsp/package.nix {
     usePipewire = false;
     usePulseaudio = true;
   };
