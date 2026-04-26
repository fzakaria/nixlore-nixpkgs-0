From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/44] calligraplan: 3.3.0 -> 4.0.1, build with Qt6
Date: Sun, 26 Apr 2026 12:56:37 +0000
Message-ID: <513691.patch.9d745e58222d@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/9d745e58222d76eb3d89c3f5c2aa77f0973698ec
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calligraplan/package.nix | 60 +++++++++++++-----------
 1 file changed, 32 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ca/calligraplan/package.nix b/pkgs/by-name/ca/calligraplan/package.nix
index 0a6f049da2ad..abb2d290154f 100644
--- a/pkgs/by-name/ca/calligraplan/package.nix
+++ b/pkgs/by-name/ca/calligraplan/package.nix
@@ -2,53 +2,57 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
-  qt5,
-  libsForQt5,
+  qt6,
+  kdePackages,
   cmake,
-  extra-cmake-modules,
+  shared-mime-info,
   gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calligraplan";
-  version = "3.3.0";
+  version = "4.0.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "office";
     repo = "calligraplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-szPdRxbzJ2+nmgp+1FwmKZwHEDV8EtbDW/3jsw4J6HI=";
+    hash = "sha256-OD719omgw+RZrFz6qWiFDFB4t6Lvvh2M2QXYAIh0H2I=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/office/calligraplan/-/commit/cdd85c895b487a8b3837bf8b864103997e0af544.patch";
-      hash = "sha256-IMoJvvszPuIdWedeU7PQw8ngYmMA7k//wXfT+mZQP88=";
-    })
-  ];
-
   buildInputs = [
-    qt5.qtbase
-    libsForQt5.kdbusaddons
-    libsForQt5.kguiaddons
-    libsForQt5.ki18n
-    libsForQt5.kiconthemes
-    libsForQt5.kitemviews
-    libsForQt5.kjobwidgets
-    libsForQt5.kio
-    libsForQt5.knotifications
-    libsForQt5.kparts
-    libsForQt5.kinit
-    libsForQt5.kdiagram
-    libsForQt5.qt5.qtx11extras
+    qt6.qtbase
+    kdePackages.karchive
+    kdePackages.kcalendarcore
+    kdePackages.kconfig
+    kdePackages.kconfigwidgets
+    kdePackages.kcoreaddons
+    kdePackages.kdbusaddons
+    kdePackages.kdiagram
+    kdePackages.kguiaddons
+    kdePackages.kholidays
+    kdePackages.ki18n
+    kdePackages.kiconthemes
+    kdePackages.kio
+    kdePackages.kitemmodels
+    kdePackages.kitemviews
+    kdePackages.kjobwidgets
+    kdePackages.knotifications
+    kdePackages.kparts
+    kdePackages.ktextwidgets
+    kdePackages.kwidgetsaddons
+    kdePackages.kwindowsystem
+    kdePackages.kxmlgui
+    kdePackages.plasma-activities
+    kdePackages.sonnet
   ];
 
   nativeBuildInputs = [
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
     cmake
-    extra-cmake-modules
+    kdePackages.extra-cmake-modules
+    shared-mime-info
   ];
 
   passthru = {
