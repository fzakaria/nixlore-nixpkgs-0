From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jasp-desktop: fix build with boost189
Date: Mon, 02 Mar 2026 21:02:55 +0000
Message-ID: <495961.patch.a3724141a867@nixpkgs.nixlore.dev>
In-Reply-To: <495961@nixpkgs.nixlore.dev>
References: <495961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495961/commits/a3724141a867265eac94aa118df6f5f96856ac80
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasp-desktop/boost.patch      | 41 +++++++++++++++++++
 .../jasp-desktop/link-boost-dynamically.patch | 13 ------
 pkgs/by-name/ja/jasp-desktop/package.nix      |  2 +-
 3 files changed, 42 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/ja/jasp-desktop/boost.patch
 delete mode 100644 pkgs/by-name/ja/jasp-desktop/link-boost-dynamically.patch

diff --git a/pkgs/by-name/ja/jasp-desktop/boost.patch b/pkgs/by-name/ja/jasp-desktop/boost.patch
new file mode 100644
index 000000000000..d69bc3f0a402
--- /dev/null
+++ b/pkgs/by-name/ja/jasp-desktop/boost.patch
@@ -0,0 +1,41 @@
+diff --git a/Common/CMakeLists.txt b/Common/CMakeLists.txt
+index 4251554..1600f77 100644
+--- a/Common/CMakeLists.txt
++++ b/Common/CMakeLists.txt
+@@ -31,7 +31,6 @@ target_include_directories(
+ target_link_libraries(
+ 	Common
+ 	PUBLIC
+-	Boost::system
+ 	Boost::date_time
+ 	Boost::timer
+ 	Boost::chrono
+diff --git a/Engine/CMakeLists.txt b/Engine/CMakeLists.txt
+index f3a87e1..1949b2a 100644
+--- a/Engine/CMakeLists.txt
++++ b/Engine/CMakeLists.txt
+@@ -34,7 +34,6 @@ target_link_libraries(
+ 	QMLComponents
+ 	CommonData
+ 	Common
+-	Boost::system
+ 	Boost::date_time
+ 	Boost::timer
+ 	Boost::chrono
+diff --git a/Tools/CMake/Libraries.cmake b/Tools/CMake/Libraries.cmake
+index 3b950e1..149747b 100644
+--- a/Tools/CMake/Libraries.cmake
++++ b/Tools/CMake/Libraries.cmake
+@@ -67,11 +67,10 @@ if((NOT LibArchive_FOUND) AND (NOT WIN32))
+   endif()
+ endif()
+ 
+-set(Boost_USE_STATIC_LIBS ON)
++add_definitions(-DBOOST_LOG_DYN_LINK)
+ find_package(
+   Boost 1.78 REQUIRED
+   COMPONENTS filesystem
+-             system
+              date_time
+              timer
+              chrono)
diff --git a/pkgs/by-name/ja/jasp-desktop/link-boost-dynamically.patch b/pkgs/by-name/ja/jasp-desktop/link-boost-dynamically.patch
deleted file mode 100644
index 7505155dd11c..000000000000
--- a/pkgs/by-name/ja/jasp-desktop/link-boost-dynamically.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Tools/CMake/Libraries.cmake b/Tools/CMake/Libraries.cmake
-index a6673d9..a079021 100644
---- a/Tools/CMake/Libraries.cmake
-+++ b/Tools/CMake/Libraries.cmake
-@@ -67,7 +67,7 @@ if((NOT LibArchive_FOUND) AND (NOT WIN32))
-   endif()
- endif()
- 
--set(Boost_USE_STATIC_LIBS ON)
-+add_definitions(-DBOOST_LOG_DYN_LINK)
- find_package(
-   Boost 1.78 REQUIRED
-   COMPONENTS filesystem
diff --git a/pkgs/by-name/ja/jasp-desktop/package.nix b/pkgs/by-name/ja/jasp-desktop/package.nix
index 12a859281212..76eb48ebde5f 100644
--- a/pkgs/by-name/ja/jasp-desktop/package.nix
+++ b/pkgs/by-name/ja/jasp-desktop/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    ./link-boost-dynamically.patch
+    ./boost.patch # link boost dynamically, don't try to link removed system stub library
     ./disable-module-install-logic.patch # don't try to install modules via cmake
     ./disable-renv-logic.patch
     ./dont-check-for-module-deps.patch # dont't check for dependencies required for building modules
