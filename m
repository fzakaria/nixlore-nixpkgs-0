From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] tagainijisho: move to by-name
Date: Mon, 05 Jan 2026 06:00:32 +0000
Message-ID: <477048.patch.ee50b580f601@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048/commits/ee50b580f601a6e6a350330745fac51f397a5165
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tagainijisho/0000-fix-cmake-min.patch     | 15 ------
 .../office/tagainijisho/default.nix           | 53 -------------------
 .../ta/tagainijisho/0000-fix-cmake-min.patch  | 15 ++++++
 pkgs/by-name/ta/tagainijisho/package.nix      | 51 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 66 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/applications/office/tagainijisho/0000-fix-cmake-min.patch
 delete mode 100644 pkgs/applications/office/tagainijisho/default.nix
 create mode 100644 pkgs/by-name/ta/tagainijisho/0000-fix-cmake-min.patch
 create mode 100644 pkgs/by-name/ta/tagainijisho/package.nix

diff --git a/pkgs/applications/office/tagainijisho/0000-fix-cmake-min.patch b/pkgs/applications/office/tagainijisho/0000-fix-cmake-min.patch
deleted file mode 100644
index 2c29318ae69e..000000000000
--- a/pkgs/applications/office/tagainijisho/0000-fix-cmake-min.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a3816f7..81116dd 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -19,8 +19,8 @@ set(VERSION 1.2.2)
- set(QTVERSION 5.12)
- set(CMAKE_AUTOMOC ON)
- 
--cmake_minimum_required(VERSION 2.8.12)
--cmake_policy(VERSION 2.8.12)
-+cmake_minimum_required(VERSION 3.10)
-+cmake_policy(VERSION 3.10)
- 
- find_package(Qt5 ${QTVERSION} REQUIRED COMPONENTS Core Widgets PrintSupport Network LinguistTools)
- 
diff --git a/pkgs/applications/office/tagainijisho/default.nix b/pkgs/applications/office/tagainijisho/default.nix
deleted file mode 100644
index be8bf1abcb18..000000000000
--- a/pkgs/applications/office/tagainijisho/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchzip,
-  qtbase,
-  qttools,
-  cmake,
-  sqlite,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tagainijisho";
-  version = "1.2.2";
-
-  src = fetchzip {
-    url = "https://github.com/Gnurou/tagainijisho/releases/download/${version}/tagainijisho-${version}.tar.gz";
-    hash = "sha256-CTDMoYGbVE4W0SDerW//aAdUVsySWFQycSy0I3a9+94=";
-  };
-
-  patches = [
-    ### Fix cmake minimum version
-    ./0000-fix-cmake-min.patch
-  ];
-
-  nativeBuildInputs = [
-    qttools
-    cmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    sqlite
-  ];
-
-  cmakeFlags = [
-    "-DEMBED_SQLITE=OFF"
-  ];
-
-  meta = {
-    description = "Free, open-source Japanese dictionary and kanji lookup tool";
-    mainProgram = "tagainijisho";
-    homepage = "https://www.tagaini.net/";
-    license = with lib.licenses; [
-      # program
-      gpl3Plus
-      # data
-      cc-by-sa-30
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ vbgl ];
-  };
-}
diff --git a/pkgs/by-name/ta/tagainijisho/0000-fix-cmake-min.patch b/pkgs/by-name/ta/tagainijisho/0000-fix-cmake-min.patch
new file mode 100644
index 000000000000..2c29318ae69e
--- /dev/null
+++ b/pkgs/by-name/ta/tagainijisho/0000-fix-cmake-min.patch
@@ -0,0 +1,15 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a3816f7..81116dd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -19,8 +19,8 @@ set(VERSION 1.2.2)
+ set(QTVERSION 5.12)
+ set(CMAKE_AUTOMOC ON)
+ 
+-cmake_minimum_required(VERSION 2.8.12)
+-cmake_policy(VERSION 2.8.12)
++cmake_minimum_required(VERSION 3.10)
++cmake_policy(VERSION 3.10)
+ 
+ find_package(Qt5 ${QTVERSION} REQUIRED COMPONENTS Core Widgets PrintSupport Network LinguistTools)
+ 
diff --git a/pkgs/by-name/ta/tagainijisho/package.nix b/pkgs/by-name/ta/tagainijisho/package.nix
new file mode 100644
index 000000000000..d0d6bb0bfa15
--- /dev/null
+++ b/pkgs/by-name/ta/tagainijisho/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  cmake,
+  sqlite,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tagainijisho";
+  version = "1.2.2";
+
+  src = fetchzip {
+    url = "https://github.com/Gnurou/tagainijisho/releases/download/${version}/tagainijisho-${version}.tar.gz";
+    hash = "sha256-CTDMoYGbVE4W0SDerW//aAdUVsySWFQycSy0I3a9+94=";
+  };
+
+  patches = [
+    ### Fix cmake minimum version
+    ./0000-fix-cmake-min.patch
+  ];
+
+  nativeBuildInputs = [
+    qt5.qttools
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt5.qtbase
+    sqlite
+  ];
+
+  cmakeFlags = [
+    "-DEMBED_SQLITE=OFF"
+  ];
+
+  meta = {
+    description = "Free, open-source Japanese dictionary and kanji lookup tool";
+    mainProgram = "tagainijisho";
+    homepage = "https://www.tagaini.net/";
+    license = with lib.licenses; [
+      # program
+      gpl3Plus
+      # data
+      cc-by-sa-30
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ vbgl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b28f596ac758..2a213e46b32d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11169,8 +11169,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages taffybar;
   };
 
-  tagainijisho = libsForQt5.callPackage ../applications/office/tagainijisho { };
-
   telegram-desktop =
     kdePackages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop
       {
