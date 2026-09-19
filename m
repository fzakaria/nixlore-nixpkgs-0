From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fceux-qt{5,6}: 2.6.6-unstable-2026-04-13 -> 2.6.6-unstable-2026-05-30
Date: Sat, 19 Sep 2026 16:48:49 +0000
Message-ID: <564980.patch.b0495ec42eeb@nixpkgs.nixlore.dev>
In-Reply-To: <564980@nixpkgs.nixlore.dev>
References: <564980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564980/commits/b0495ec42eeb4017d498fc5a1d553d0d9f0f5cfd
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-cmake-fix-qt6-build-on-linux.patch   | 37 -------------------
 pkgs/by-name/fc/fceux/package.nix             | 11 ++----
 2 files changed, 3 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/fc/fceux/0001-cmake-fix-qt6-build-on-linux.patch

diff --git a/pkgs/by-name/fc/fceux/0001-cmake-fix-qt6-build-on-linux.patch b/pkgs/by-name/fc/fceux/0001-cmake-fix-qt6-build-on-linux.patch
deleted file mode 100644
index 718c2d00743f..000000000000
--- a/pkgs/by-name/fc/fceux/0001-cmake-fix-qt6-build-on-linux.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 3635c26d6d5ec08b197c4903ed46a3221e574899 Mon Sep 17 00:00:00 2001
-From: Lukas Sabota <lukas@lwsabota.com>
-Date: Sun, 19 Apr 2026 13:05:51 -0400
-Subject: [PATCH] cmake: fix qt6 build on linux
-
----
- src/CMakeLists.txt | 7 +++++--
- 1 file changed, 5 insertions(+), 2 deletions(-)
-
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 7a432669..16386a70 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -47,8 +47,6 @@ if ( ${QT} EQUAL 6 )
- 	find_package( Qt6 COMPONENTS Help QUIET)
- 	find_package( Qt6 COMPONENTS Qml)
- 	find_package( Qt6 COMPONENTS UiTools)
--	add_definitions( ${Qt6Widgets_DEFINITIONS} ${Qt6Qml_DEFINITIONS} ${Qt6Network_DEFINITIONS} ${Qt6Help_DEFINITIONS} ${Qt6OpenGLWidgets_DEFINITIONS} )
--	# add_definitions(${Qt6UiTools_DEFINITIONS}) # Leave ${Qt6UiTools_DEFINITIONS} out as this is causing a build error
- 	include_directories( ${Qt6Widgets_INCLUDE_DIRS} ${Qt6Qml_INCLUDE_DIRS} ${Qt6UiTools_INCLUDE_DIRS} ${Qt6Network_INCLUDE_DIRS} ${Qt6Help_INCLUDE_DIRS} ${Qt6OpenGLWidgets_INCLUDE_DIRS} )
- 
- 	if (${Qt6Help_FOUND})
-@@ -757,6 +755,11 @@ target_link_libraries( ${APP_NAME}
-  	${SYS_LIBS}
- )
- 
-+if(NOT MSVC)
-+	# Add minizip subdirectory so #include<unzip.h> works without the "minizip" subdirectory in the directive
-+	target_include_directories(${APP_NAME} PRIVATE ${MINIZIP_INCLUDE_DIRS}/minizip)
-+endif()
-+
- if (WIN32)
- 	#   target_link_libraries( ${APP_NAME} wsock32 ws2_32 )
- 
--- 
-2.51.2
-
diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 0e8f1f34f995..de7d346fbec5 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -31,20 +31,15 @@ assert lib.elem ___qtVersion [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
-  version = "2.6.6-unstable-2026-04-13";
+  version = "2.6.6-unstable-2026-05-30";
 
   src = fetchFromGitHub {
     owner = "TASEmulators";
     repo = "fceux";
-    rev = "1e1168db6662ce86848460b5d078e17c6dc6e2ce";
-    hash = "sha256-FHNMDvEMgKnZjpm0DEN2rj0aI3T244zfcS+NEYWytaU=";
+    rev = "a62b868e9247c4aafd66f597cdfa8d2609704087";
+    hash = "sha256-nwlBRlIMUoLJO4T6Grle2AJYTpHt+as/cBMBegsL748=";
   };
 
-  patches = [
-    # https://github.com/TASEmulators/fceux/pull/834
-    ./0001-cmake-fix-qt6-build-on-linux.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
