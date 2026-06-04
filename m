From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] kdePackages.kquickimageeditor: rename from qt6Packages.kquickimageedit
Date: Thu, 04 Jun 2026 22:19:40 +0000
Message-ID: <528151.patch.e93cabdf20d7@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/e93cabdf20d728b425ad8ccf3a10953cfd301f08
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kquickimageedit/default.nix     | 52 -------------------
 pkgs/kde/default.nix                          |  3 +-
 pkgs/kde/misc/kquickimageeditor/default.nix   | 50 ++++++++++++++++++
 pkgs/top-level/qt6-packages.nix               |  4 +-
 4 files changed, 54 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/development/libraries/kquickimageedit/default.nix
 create mode 100644 pkgs/kde/misc/kquickimageeditor/default.nix

diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
deleted file mode 100644
index 46310c079345..000000000000
--- a/pkgs/development/libraries/kquickimageedit/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  kdePackages,
-  qtbase,
-  qtdeclarative,
-  libhwy,
-  opencv,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kquickimageeditor";
-  version = "0.7.0.1";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "libraries";
-    repo = "kquickimageeditor";
-    rev = "v${version}";
-    hash = "sha256-xNMXEVU/fflaHbDSgTwsj1QcH77CUFCgPJI5f60TEEg=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    kdePackages.extra-cmake-modules
-  ];
-  buildInputs = [
-    kdePackages.kirigami
-    qtbase
-    qtdeclarative
-    libhwy
-    (opencv.override {
-      enableCuda = false; # fails to compile, disabled in case someone sets config.cudaSupport
-      enabledModules = [
-        "core"
-        "imgproc"
-      ];
-      runAccuracyTests = false; # tests will fail because of missing plugins but that's okay
-    })
-  ];
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Set of QtQuick components providing basic image editing capabilities";
-    homepage = "https://invent.kde.org/libraries/kquickimageeditor";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.unix;
-    badPlatforms = lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 2b7d55a76741..9f8016241eb7 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -63,8 +63,7 @@ let
           zxing-cpp
           ;
 
-        # Alias to match metadata
-        kquickimageeditor = self.kquickimageedit;
+        kquickimageeditor = self.callPackage ./misc/kquickimageeditor { };
 
         selenium-webdriver-at-spi = null; # Used for integration tests that we don't run, stub
 
diff --git a/pkgs/kde/misc/kquickimageeditor/default.nix b/pkgs/kde/misc/kquickimageeditor/default.nix
new file mode 100644
index 000000000000..36b520e53016
--- /dev/null
+++ b/pkgs/kde/misc/kquickimageeditor/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchFromGitLab,
+  kirigami,
+  qtdeclarative,
+  libhwy,
+  opencv,
+}:
+
+mkKdeDerivation rec {
+  pname = "kquickimageeditor";
+  version = "0.7.0.1";
+
+  # Project doesn't appear in any ../../generated/sources/*.json files,
+  # although it appears in ../../generated/projects.json and
+  # ../../generated/dependencies.json
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "libraries";
+    repo = "kquickimageeditor";
+    rev = "v${version}";
+    hash = "sha256-xNMXEVU/fflaHbDSgTwsj1QcH77CUFCgPJI5f60TEEg=";
+  };
+
+  extraBuildInputs = [
+    kirigami
+    qtdeclarative
+    libhwy
+    (opencv.override {
+      enableCuda = false; # fails to compile, disabled in case someone sets config.cudaSupport
+      enabledModules = [
+        "core"
+        "imgproc"
+      ];
+      runAccuracyTests = false; # tests will fail because of missing plugins but that's okay
+    })
+  ];
+  dontWrapQtApps = true;
+
+  # Project doesn't exist in ../../generated/licenses.json so we write it
+  # ourselves.
+  meta = {
+    description = "Set of QtQuick components providing basic image editing capabilities";
+    homepage = "https://invent.kde.org/libraries/kquickimageeditor";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index a3a1737dd6af..5452269dc041 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -61,7 +61,6 @@ makeScopeWithSplicing' {
       kimageannotator = callPackage ../development/libraries/kimageannotator { };
 
       futuresql = callPackage ../development/libraries/futuresql { };
-      kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
 
       ktactilefeedback = kdePackages.callPackage ../development/libraries/ktactilefeedback { };
 
@@ -162,6 +161,9 @@ makeScopeWithSplicing' {
       fcitx5-configtool = throw ''
         'qt6Packages.fcitx5-configtool' has been replaced by top-level 'fcitx5-configtool'.
       ''; # Added 2026-11-01
+      kquickimageedit = throw ''
+        'qt6Packages.kquickimageedit' has been replaced by 'kdePackages.kquickimageeditor'.
+      ''; # Added 2026-11-01
       qt6gtk2 = throw "'qt6Packages.qt6gtk2' has been removed, as it relies on gtk2 libraries"; # Added 2026-09-21
       qwlroots = throw ''
         'qt6Packages.qwlroots' has been removed because it has been merged into treeland upstream.
