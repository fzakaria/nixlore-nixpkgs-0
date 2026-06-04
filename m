From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] fcitx5-configtool: rename from qt6Packages.fcitx5-configtool
Date: Thu, 04 Jun 2026 22:19:38 +0000
Message-ID: <528151.patch.0334fcf48b16@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151/commits/0334fcf48b16db599c54bdd3ae3b013adfe58057
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcitx5-configtool depends on derivations from `kdePackages` & `qt6Packages`,
while `kdePackages` should extend `qt6Packages`, and we want no
backwards dependence of `qt6Packages` on `kdePackages`.
---
 pkgs/by-name/fc/fcitx5-configtool/package.nix | 67 ++++++++++++++++
 .../inputmethods/fcitx5/fcitx5-configtool.nix | 80 -------------------
 pkgs/top-level/aliases.nix                    |  1 -
 pkgs/top-level/qt6-packages.nix               |  5 +-
 4 files changed, 70 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/fc/fcitx5-configtool/package.nix
 delete mode 100644 pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix

diff --git a/pkgs/by-name/fc/fcitx5-configtool/package.nix b/pkgs/by-name/fc/fcitx5-configtool/package.nix
new file mode 100644
index 000000000000..efba7a5010f8
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-configtool/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  fcitx5,
+  kdePackages,
+  isocodes,
+  xkeyboard-config,
+  libxkbfile,
+  kcmSupport ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fcitx5-configtool";
+  version = "5.1.16";
+
+  src = fetchFromGitHub {
+    owner = "fcitx";
+    repo = pname;
+    rev = version;
+    hash = "sha256-d+BQgULy6X3GP5/DqQtY+QzNPYyKy8z1N1yiw7jaicY=";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "KDE_INSTALL_USE_QT_SYS_PATHS" true)
+    (lib.cmakeBool "ENABLE_KCM" kcmSupport)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    pkg-config
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    fcitx5
+    kdePackages.fcitx5-qt
+    kdePackages.qtbase
+    kdePackages.qtsvg
+    kdePackages.qtwayland
+    kdePackages.kitemviews
+    kdePackages.kwidgetsaddons
+    isocodes
+    xkeyboard-config
+    libxkbfile
+  ]
+  ++ lib.optionals kcmSupport [
+    kdePackages.qtdeclarative
+    kdePackages.kcoreaddons
+    kdePackages.kdeclarative
+    kdePackages.kcmutils
+    kdePackages.libplasma
+    kdePackages.kirigami
+  ];
+
+  meta = {
+    description = "Configuration Tool for Fcitx5";
+    homepage = "https://github.com/fcitx/fcitx5-configtool";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ poscat ];
+    platforms = lib.platforms.linux;
+    mainProgram = "fcitx5-config-qt";
+  };
+}
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix
deleted file mode 100644
index fddc2cbe8cb2..000000000000
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  fcitx5,
-  fcitx5-qt,
-  qtbase,
-  qtsvg,
-  qtwayland,
-  qtdeclarative,
-  kitemviews,
-  kwidgetsaddons,
-  kcmutils,
-  kcoreaddons,
-  kdeclarative,
-  kirigami ? null,
-  isocodes,
-  xkeyboard-config,
-  libxkbfile,
-  libplasma ? null,
-  wrapQtAppsHook,
-  kcmSupport ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fcitx5-configtool";
-  version = "5.1.16";
-
-  src = fetchFromGitHub {
-    owner = "fcitx";
-    repo = pname;
-    rev = version;
-    hash = "sha256-d+BQgULy6X3GP5/DqQtY+QzNPYyKy8z1N1yiw7jaicY=";
-  };
-
-  cmakeFlags = [
-    (lib.cmakeBool "KDE_INSTALL_USE_QT_SYS_PATHS" true)
-    (lib.cmakeBool "ENABLE_KCM" kcmSupport)
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    fcitx5
-    fcitx5-qt
-    qtbase
-    qtsvg
-    qtwayland
-    kitemviews
-    kwidgetsaddons
-    isocodes
-    xkeyboard-config
-    libxkbfile
-  ]
-  ++ lib.optionals kcmSupport [
-    qtdeclarative
-    kcoreaddons
-    kdeclarative
-    kcmutils
-    libplasma
-    kirigami
-  ];
-
-  meta = {
-    description = "Configuration Tool for Fcitx5";
-    homepage = "https://github.com/fcitx/fcitx5-configtool";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ poscat ];
-    platforms = lib.platforms.linux;
-    mainProgram = "fcitx5-config-qt";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0413cd40ce6a..5e42c12b2c1c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -878,7 +878,6 @@ mapAliases {
   fbpanel = throw "'fbpanel' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-16
   fcitx5-catppuccin = throw "'fcitx5-catppuccin' has been renamed to/replaced by 'catppuccin-fcitx5'"; # Converted to throw 2025-10-27
   fcitx5-chinese-addons = throw "'fcitx5-chinese-addons' has been renamed to/replaced by 'qt6Packages.fcitx5-chinese-addons'"; # Converted to throw 2025-10-27
-  fcitx5-configtool = throw "'fcitx5-configtool' has been renamed to/replaced by 'qt6Packages.fcitx5-configtool'"; # Converted to throw 2025-10-27
   fcitx5-skk-qt = throw "'fcitx5-skk-qt' has been renamed to/replaced by 'qt6Packages.fcitx5-skk-qt'"; # Converted to throw 2025-10-27
   fcitx5-unikey = throw "'fcitx5-unikey' has been renamed to/replaced by 'qt6Packages.fcitx5-unikey'"; # Converted to throw 2025-10-27
   fcitx5-with-addons = throw "'fcitx5-with-addons' has been renamed to/replaced by 'qt6Packages.fcitx5-with-addons'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 0be5b04a4763..cdc6dfe96880 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -49,8 +49,6 @@ makeScopeWithSplicing' {
 
       fcitx5-chinese-addons = callPackage ../tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix { };
 
-      fcitx5-configtool = kdePackages.callPackage ../tools/inputmethods/fcitx5/fcitx5-configtool.nix { };
-
       fcitx5-qt = callPackage ../tools/inputmethods/fcitx5/fcitx5-qt.nix { };
 
       fcitx5-skk-qt = pkgs.fcitx5-skk.override { enableQt = true; };
@@ -160,6 +158,9 @@ makeScopeWithSplicing' {
       wayqt = callPackage ../development/libraries/wayqt { };
     }
     // lib.optionalAttrs config.allowAliases {
+      fcitx5-configtool = throw ''
+        'qt6Packages.fcitx5-configtool' has been replaced by top-level 'fcitx5-configtool'.
+      ''; # Added 2026-11-01
       qt6gtk2 = throw "'qt6Packages.qt6gtk2' has been removed, as it relies on gtk2 libraries"; # Added 2026-09-21
       qwlroots = throw ''
         'qt6Packages.qwlroots' has been removed because it has been merged into treeland upstream.
