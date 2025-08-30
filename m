From: =?utf-8?q?Markus_Jylh=C3=A4nkangas?= <markus@jylhis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: migrate to pkgs/by-name, use qt6
Date: Sat, 30 Aug 2025 17:11:53 +0000
Message-ID: <438676.patch.0e805d89c1af@nixpkgs.nixlore.dev>
In-Reply-To: <438676@nixpkgs.nixlore.dev>
References: <438676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438676/commits/0e805d89c1af8e75b872d19916bd9e1586ae56f7
X-GitHub-Login: Jylhis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by qt5.qtwebengine being marked vulnerable (#435067):
- Move package from pkgs/data/documentation to pkgs/by-name/ze/zeal
- Switch from Qt5 to Qt6 as the default
- Remove zeal-qt5 and zeal-qt6 variants in favor of single Qt6 version
- Add aliases for deprecated Qt-specific variants
---
 pkgs/by-name/ze/zeal/package.nix         | 63 ++++++++++++++++++++
 pkgs/data/documentation/zeal/default.nix | 73 ------------------------
 pkgs/top-level/aliases.nix               |  2 +
 pkgs/top-level/all-packages.nix          |  6 --
 4 files changed, 65 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/ze/zeal/package.nix
 delete mode 100644 pkgs/data/documentation/zeal/default.nix

diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
new file mode 100644
index 000000000000..5c410836489c
--- /dev/null
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  httplib,
+  libarchive,
+  libXdmcp,
+  libpthreadstubs,
+  xcbutilkeysyms,
+  qt6,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zeal";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "zealdocs";
+    repo = "zeal";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-9tlo7+namWNWrWVQNqaOvtK4NQIdb0p8qvFrrbUamOo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    httplib
+    libXdmcp
+    libarchive
+    libpthreadstubs
+    qt6.qtbase
+    qt6.qtimageformats
+    qt6.qtwebengine
+    xcbutilkeysyms
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ZEAL_RELEASE_BUILD" true)
+  ];
+
+  meta = {
+    description = "Simple offline API documentation browser";
+    longDescription = ''
+      Zeal is a simple offline API documentation browser inspired by Dash (macOS
+      app), available for Linux and Windows.
+    '';
+    homepage = "https://zealdocs.org/";
+    changelog = "https://github.com/zealdocs/zeal/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+    ];
+    mainProgram = "zeal";
+    inherit (qt6.qtbase.meta) platforms;
+  };
+})
diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
deleted file mode 100644
index dde6f06a4182..000000000000
--- a/pkgs/data/documentation/zeal/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  httplib,
-  qtbase,
-  qtimageformats,
-  qtwebengine,
-  qtx11extras,
-  libarchive,
-  libXdmcp,
-  libpthreadstubs,
-  wrapQtAppsHook,
-  xcbutilkeysyms,
-}:
-
-let
-  isQt5 = lib.versions.major qtbase.version == "5";
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zeal";
-  version = "0.7.2";
-
-  src = fetchFromGitHub {
-    owner = "zealdocs";
-    repo = "zeal";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-9tlo7+namWNWrWVQNqaOvtK4NQIdb0p8qvFrrbUamOo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    httplib
-    libXdmcp
-    libarchive
-    libpthreadstubs
-    qtbase
-    qtimageformats
-    qtwebengine
-    xcbutilkeysyms
-  ]
-  ++ lib.optionals isQt5 [ qtx11extras ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "ZEAL_RELEASE_BUILD" true)
-  ];
-
-  meta = {
-    description = "Simple offline API documentation browser";
-    longDescription = ''
-      Zeal is a simple offline API documentation browser inspired by Dash (macOS
-      app), available for Linux and Windows.
-    '';
-    homepage = "https://zealdocs.org/";
-    changelog = "https://github.com/zealdocs/zeal/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      peterhoeg
-    ];
-    mainProgram = "zeal";
-    inherit (qtbase.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06decd7bd8db..b7b3ce3fa5eb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2536,6 +2536,8 @@ mapAliases {
   zabbix50 = throw "'zabbix50' has been removed, it would have reached its End of Life a few days after the release of NixOS 25.05. Consider upgrading to 'zabbix60' or 'zabbix70'.";
   zabbix64 = throw "'zabbix64' has been removed because it reached its End of Life. Consider upgrading to 'zabbix70'.";
   zbackup = throw "'zbackup' has been removed due to being unmaintained upstream"; # Added 2025-08-22
+  zeal-qt5 = lib.warnOnInstantiate "'zeal-qt5' has been removed from nixpkgs. Please use 'zeal' instead" zeal; # Added 2025-08-31
+  zeal-qt6 = lib.warnOnInstantiate "'zeal-qt6' has been renamed to 'zeal'" zeal; # Added 2025-08-31
   zeroadPackages = recurseIntoAttrs {
     zeroad = lib.warnOnInstantiate "'zeroadPackages.zeroad' has been renamed to 'zeroad'" zeroad; # Added 2025-03-22
     zeroad-data = lib.warnOnInstantiate "'zeroadPackages.zeroad-data' has been renamed to 'zeroad-data'" zeroad-data; # Added 2025-03-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 325ae8a848eb..77319f9ae72c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11178,12 +11178,6 @@ with pkgs;
 
   xlsx2csv = with python3Packages; toPythonApplication xlsx2csv;
 
-  zeal-qt5 = libsForQt5.callPackage ../data/documentation/zeal { };
-  zeal = zeal-qt5;
-  zeal-qt6 = qt6Packages.callPackage ../data/documentation/zeal {
-    qtx11extras = null; # Because it does not exist in qt6
-  };
-
   ### APPLICATIONS / GIS
 
   qgis-ltr = callPackage ../applications/gis/qgis/ltr.nix { };
