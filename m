From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/44] fancontrol-gui: drop
Date: Sun, 26 Apr 2026 12:56:41 +0000
Message-ID: <513691.patch.48d865097d18@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/48d865097d189ff0d0cd2d71e2f30274df27fe55
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fancontrol-gui/package.nix   | 67 --------------------
 pkgs/by-name/fa/fancontrol-gui/version.patch | 13 ----
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 1 insertion(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/fa/fancontrol-gui/package.nix
 delete mode 100644 pkgs/by-name/fa/fancontrol-gui/version.patch

diff --git a/pkgs/by-name/fa/fancontrol-gui/package.nix b/pkgs/by-name/fa/fancontrol-gui/package.nix
deleted file mode 100644
index dd38a9b4cba7..000000000000
--- a/pkgs/by-name/fa/fancontrol-gui/package.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  cmake,
-  extra-cmake-modules,
-  fancontrol-gui,
-  fetchFromGitHub,
-  lib,
-  libgcc,
-  libsForQt5,
-  nix-update-script,
-  stdenv,
-  testers,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fancontrol-gui";
-  version = "0.8";
-
-  src = fetchFromGitHub {
-    owner = "Maldela";
-    repo = "fancontrol-gui";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-hJaU8SL0b6GmTONGSIzUzzbex6KxHf2Np0bCX8YSSVM=";
-  };
-
-  buildInputs = with libsForQt5; [
-    libgcc
-    kcmutils
-    kdeclarative
-    kio
-    plasma-framework
-    qt5.qtdeclarative
-    qt5.qtquickcontrols
-    qt5.qtquickcontrols2
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  patches = [
-    ./version.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.0.2)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = fancontrol-gui;
-      command = "env QT_QPA_PLATFORM=minimal ${lib.getExe fancontrol-gui} --version";
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "GUI for fancontrol with QT and KDE framework 5";
-    homepage = "https://github.com/Maldela/fancontrol-gui";
-    changelog = "https://github.com/Maldela/fancontrol-gui/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "fancontrol_gui";
-    maintainers = with lib.maintainers; [ dashietm ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/fa/fancontrol-gui/version.patch b/pkgs/by-name/fa/fancontrol-gui/version.patch
deleted file mode 100644
index 9b0ea0943b8f..000000000000
--- a/pkgs/by-name/fa/fancontrol-gui/version.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/fancontrol-gui/src/main.cpp b/fancontrol-gui/src/main.cpp
-index 9f33fa0..ae0deb6 100644
---- a/fancontrol-gui/src/main.cpp
-+++ b/fancontrol-gui/src/main.cpp
-@@ -81,7 +81,7 @@ int main(int argc, char *argv[])
- 
-     auto about = KAboutData(QStringLiteral("org.kde.fancontrol.gui"),
-                             i18n("Fancontrol-GUI"),
--                            QStringLiteral("0.7"),
-+                            QStringLiteral("0.8"),
-                             i18n("Graphical user interface for fancontrol"),
-                             KAboutLicense::KAboutLicense::GPL_V2,
-                             QStringLiteral("Copyright (C) 2015 Malte Veerman"),
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ed5fd3103afb..541d7e57902b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -690,6 +690,7 @@ mapAliases {
   eww-wayland = throw "'eww-wayland' has been renamed to/replaced by 'eww'"; # Converted to throw 2025-10-27
   f3d_egl = warnAlias "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # Added 2025-07-18
   fabs = throw "'fabs' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
+  fancontrol-gui = throw "'fancontrol-gui' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
   fastJson = warnAlias "'fastJson' has been renamed to 'libfastjson'" libfastjson; # Added 2026-02-08
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-27
