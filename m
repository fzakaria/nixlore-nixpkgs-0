From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/59] plasma-applet-volumewin7mixer: drop
Date: Sat, 02 Aug 2025 07:02:35 +0000
Message-ID: <430298.patch.980598e8f6b9@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/980598e8f6b93931d343ce45a0414b0233997173
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ported to Plasma 6.
---
 .../plasma-applet-volumewin7mixer/cmake.patch | 20 ---------
 .../plasma-applet-volumewin7mixer/default.nix | 45 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 4 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/misc/plasma-applet-volumewin7mixer/cmake.patch
 delete mode 100644 pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix

diff --git a/pkgs/applications/misc/plasma-applet-volumewin7mixer/cmake.patch b/pkgs/applications/misc/plasma-applet-volumewin7mixer/cmake.patch
deleted file mode 100644
index b33a3e174bc4..000000000000
--- a/pkgs/applications/misc/plasma-applet-volumewin7mixer/cmake.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff -Naur org.kde.plasma.volumewin7mixer/CMakeLists.txt org.kde.plasma.volumewin7mixer.patch/CMakeLists.txt
---- org.kde.plasma.volumewin7mixer/CMakeLists.txt	1970-01-01 01:00:00.000000000 +0100
-+++ org.kde.plasma.volumewin7mixer.patch/CMakeLists.txt	2016-04-19 11:23:35.137866949 +0200
-@@ -0,0 +1,15 @@
-+# Set minimum CMake version (required for CMake 3.0 or later)
-+cmake_minimum_required(VERSION 2.8.12)
-+
-+# Use Extra CMake Modules (ECM) for common functionality.
-+# See http://api.kde.org/ecm/manual/ecm.7.html
-+# and http://api.kde.org/ecm/manual/ecm-kde-modules.7.html
-+find_package(ECM REQUIRED NO_MODULE)
-+# Needed by find_package(KF5Plasma) below.
-+set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH} ${ECM_KDE_MODULE_DIR} ${CMAKE_MODULE_PATH})
-+
-+# Locate plasma_install_package macro.
-+find_package(KF5Plasma REQUIRED)
-+
-+# Add installatation target ("make install").
-+plasma_install_package(package org.kde.plasma.volumewin7mixer)
-
diff --git a/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix b/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix
deleted file mode 100644
index cba463516a68..000000000000
--- a/pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  extra-cmake-modules,
-  plasma-framework,
-  kwindowsystem,
-  plasma-pa,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "plasma-applet-volumewin7mixer";
-  version = "26";
-
-  src = fetchFromGitHub {
-    owner = "Zren";
-    repo = "plasma-applet-volumewin7mixer";
-    rev = "v${version}";
-    sha256 = "sha256-VMOUNtAURTHDuJBOGz2N0+3VzxBmVNC1O8dVuyUZAa4=";
-  };
-
-  # Adds the CMakeLists.txt not provided by upstream
-  patches = [ ./cmake.patch ];
-  postPatch = "rm build";
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-  buildInputs = [
-    plasma-framework
-    kwindowsystem
-    plasma-pa
-  ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    description = "Fork of the default volume plasmoid with a Windows 7 theme (vertical sliders)";
-    homepage = "https://github.com/Zren/plasma-applet-volumewin7mixer";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ mdevlamynck ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd2a91d05ca8..e4ef54826899 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1685,6 +1685,7 @@ mapAliases {
   pivx = throw "pivx has been removed as it was marked as broken"; # Added 2024-07-15
   pivxd = throw "pivxd has been removed as it was marked as broken"; # Added 2024-07-15
 
+  plasma-applet-volumewin7mixer = throw "'plasma-applet-volumewin7mixer' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   PlistCpp = plistcpp; # Added 2024-01-05
   pocket-updater-utility = pupdate; # Added 2024-01-25
   polipo = throw "'polipo' has been removed as it is unmaintained upstream"; # Added 2025-05-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1979d5de80a8..7f1bdb5be245 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14687,10 +14687,6 @@ with pkgs;
 
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
-  plasma-applet-volumewin7mixer =
-    libsForQt5.callPackage ../applications/misc/plasma-applet-volumewin7mixer
-      { };
-
   plasma-theme-switcher = libsForQt5.callPackage ../applications/misc/plasma-theme-switcher { };
 
   plasma-pass = libsForQt5.callPackage ../tools/security/plasma-pass { };
