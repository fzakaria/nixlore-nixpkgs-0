From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] melonDS: drop qt 6.10 patch
Date: Sun, 09 Nov 2025 07:53:44 +0000
Message-ID: <459995.patch.e0472106fdd9@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/e0472106fdd973dacd3850f31b5702fe1b9a7695
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonDS/fix-build-qt-6.10.patch | 15 ---------------
 pkgs/by-name/me/melonDS/package.nix             |  2 --
 2 files changed, 17 deletions(-)
 delete mode 100644 pkgs/by-name/me/melonDS/fix-build-qt-6.10.patch

diff --git a/pkgs/by-name/me/melonDS/fix-build-qt-6.10.patch b/pkgs/by-name/me/melonDS/fix-build-qt-6.10.patch
deleted file mode 100644
index a7138372240e..000000000000
--- a/pkgs/by-name/me/melonDS/fix-build-qt-6.10.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/frontend/qt_sdl/CMakeLists.txt b/src/frontend/qt_sdl/CMakeLists.txt
-index 1afa856f..dcd36f84 100644
---- a/src/frontend/qt_sdl/CMakeLists.txt
-+++ b/src/frontend/qt_sdl/CMakeLists.txt
-@@ -65,6 +65,10 @@ option(USE_QT6 "Use Qt 6 instead of Qt 5" ON)
- if (USE_QT6)
-     find_package(Qt6 COMPONENTS Core Gui Widgets Network Multimedia OpenGL OpenGLWidgets Svg REQUIRED)
-     set(QT_LINK_LIBS Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Network Qt6::Multimedia Qt6::OpenGL Qt6::OpenGLWidgets)
-+    if(Qt6Gui_VERSION VERSION_GREATER_EQUAL "6.10")
-+        find_package(Qt6 COMPONENTS GuiPrivate REQUIRED)
-+        list(APPEND QT_LINK_LIBS Qt6::GuiPrivate)
-+    endif()
- else()
-     find_package(Qt5 COMPONENTS Core Gui Widgets Network Multimedia Svg REQUIRED)
-     set(QT_LINK_LIBS Qt5::Core Qt5::Gui Qt5::Widgets Qt5::Network Qt5::Multimedia)
diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index bde7555c6e54..831f12648b4e 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -38,8 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-04Wr7xUwz6Q9JDiEfTQh6Vx5q71dFVI9rScIpt6ywGY=";
   };
 
-  patches = [ ./fix-build-qt-6.10.patch ];
-
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
