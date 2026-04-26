From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/44] kgraphviewer: drop
Date: Sun, 26 Apr 2026 12:56:45 +0000
Message-ID: <513691.patch.02124551116f@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/02124551116f60f2fc1d5e78ee4d3412984a1ad3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kgraphviewer/cmake-minimum-required.patch | 10 ----
 pkgs/by-name/kg/kgraphviewer/package.nix      | 56 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/kg/kgraphviewer/cmake-minimum-required.patch
 delete mode 100644 pkgs/by-name/kg/kgraphviewer/package.nix

diff --git a/pkgs/by-name/kg/kgraphviewer/cmake-minimum-required.patch b/pkgs/by-name/kg/kgraphviewer/cmake-minimum-required.patch
deleted file mode 100644
index 19ca4a46ec88..000000000000
--- a/pkgs/by-name/kg/kgraphviewer/cmake-minimum-required.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 03dfe43..33553f8 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,4 +1,4 @@
--cmake_minimum_required(VERSION 3.0)
-+cmake_minimum_required(VERSION 3.10)
- cmake_policy(SET CMP0048 NEW)
- project(kgraphviewer VERSION "2.4.3")
- set(KGRAPHVIEWERLIB_SOVERION 3)
diff --git a/pkgs/by-name/kg/kgraphviewer/package.nix b/pkgs/by-name/kg/kgraphviewer/package.nix
deleted file mode 100644
index 3247296c1608..000000000000
--- a/pkgs/by-name/kg/kgraphviewer/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  extra-cmake-modules,
-  pkg-config,
-  wrapGAppsHook3,
-  libsForQt5,
-  boost,
-  graphviz,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kgraphviewer";
-  version = "2.4.3";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kgraphviewer/${finalAttrs.version}/kgraphviewer-${finalAttrs.version}.tar.xz";
-    sha256 = "1h6pgg89gvxl8gw7wmkabyqqrzad5pxyv5lsmn1fl4ir8lcc5q2l";
-  };
-
-  patches = [ ./cmake-minimum-required.patch ];
-
-  buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
-    boost
-    graphviz
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wrapGAppsHook3
-    libsForQt5.kdoctools
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  propagatedBuildInputs = with libsForQt5; [
-    kconfig
-    kinit
-    kio
-    kparts
-    kwidgetsaddons
-  ];
-
-  meta = {
-    description = "Graphviz dot graph viewer for KDE";
-    mainProgram = "kgraphviewer";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b39fe34e6a92..24d945dffaa1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1026,6 +1026,7 @@ mapAliases {
   kdesvn = throw "'kdesvn' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   keepkey_agent = throw "'keepkey_agent' has been renamed to/replaced by 'keepkey-agent'"; # Converted to throw 2025-10-27
   keydb = throw "'keydb' has been removed as it was broken, vulnerable, and unmaintained upstream"; # Added 2025-11-08
+  kgraphviewer = throw "'kgraphviewer' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   kgx = throw "'kgx' has been renamed to/replaced by 'gnome-console'"; # Converted to throw 2025-10-27
   khd = throw "'khd' has been removed as it has been pulled upstream"; # Added 2025-12-18
   khoj = throw "khoj has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
