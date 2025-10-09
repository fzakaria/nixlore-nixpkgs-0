From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtins: fix build with cmake 4
Date: Thu, 09 Oct 2025 13:10:32 +0000
Message-ID: <450277.patch.d96224c6176c@nixpkgs.nixlore.dev>
In-Reply-To: <450277@nixpkgs.nixlore.dev>
References: <450277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450277/commits/d96224c6176c270874be5d140db61e907b06b8d9
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches CMakeLists.txt and CheckCXXFeatures.cmake to require CMake 3.10
instead of 2.8.x. CMake 4 doesn't support versions older than 3.5, and
versions between 3.5-3.10 are deprecated.

Upstream PR: https://github.com/mfontanini/libtins/pull/553

Fixes: #450198
Signed-off-by: Dave Walker <dave@daviey.com>
---
 pkgs/by-name/li/libtins/cmake-3.10.patch | 47 ++++++++++++++++++++++++
 pkgs/by-name/li/libtins/package.nix      |  3 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/li/libtins/cmake-3.10.patch

diff --git a/pkgs/by-name/li/libtins/cmake-3.10.patch b/pkgs/by-name/li/libtins/cmake-3.10.patch
new file mode 100644
index 000000000000..23f6d504a5f4
--- /dev/null
+++ b/pkgs/by-name/li/libtins/cmake-3.10.patch
@@ -0,0 +1,47 @@
+From c49fc6ddb1a305a1ff7390b26de83eb35a5b8b12 Mon Sep 17 00:00:00 2001
+From: Dave Walker <dave@daviey.com>
+Date: Thu, 9 Oct 2025 11:28:45 +0100
+Subject: [PATCH] Update CMake minimum required version to 3.10
+
+CMake 4 removed compatibility with CMake versions < 3.5, and versions
+between 3.5-3.10 are deprecated.
+
+This change updates the minimum required version to 3.10 to ensure
+compatibility with modern CMake versions including CMake 4.x.
+
+This issue is affecting NixOS users (see
+https://github.com/NixOS/nixpkgs/issues/450198) and will likely impact
+other distributions as they upgrade to CMake 4.x.
+
+Upstream PR: https://github.com/mfontanini/libtins/pull/553
+---
+ CMakeLists.txt                       | 2 +-
+ cmake/Modules/CheckCXXFeatures.cmake | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3eb435f..a011a19 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-CMAKE_MINIMUM_REQUIRED(VERSION 2.8.1)
++CMAKE_MINIMUM_REQUIRED(VERSION 3.10)
+ PROJECT(libtins)
+ 
+ OPTION(LIBTINS_BUILD_EXAMPLES "Build examples" ON)
+diff --git a/cmake/Modules/CheckCXXFeatures.cmake b/cmake/Modules/CheckCXXFeatures.cmake
+index b7b7f14..d924ddc 100644
+--- a/cmake/Modules/CheckCXXFeatures.cmake
++++ b/cmake/Modules/CheckCXXFeatures.cmake
+@@ -50,7 +50,7 @@ if (NOT CMAKE_CXX_COMPILER_LOADED)
+     message(FATAL_ERROR "CheckCXX11Features modules only works if language CXX is enabled")
+ endif ()
+ 
+-cmake_minimum_required(VERSION 2.8.3)
++cmake_minimum_required(VERSION 3.10)
+ 
+ #
+ ### Check for needed compiler flags
+-- 
+2.51.0
+
diff --git a/pkgs/by-name/li/libtins/package.nix b/pkgs/by-name/li/libtins/package.nix
index 3653b7671d78..dc2e5b51ea51 100644
--- a/pkgs/by-name/li/libtins/package.nix
+++ b/pkgs/by-name/li/libtins/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
     # See also an upstream report for gtest 1.13+ and C++14:
     # https://github.com/mfontanini/libtins/issues/
     ./0001-force-cpp-17.patch
+    # Update CMake minimum required version for CMake 4 compatibility
+    # https://github.com/mfontanini/libtins/pull/553
+    ./cmake-3.10.patch
   ];
 
   postPatch = ''
