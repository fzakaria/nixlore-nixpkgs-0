From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.kdb: fix build for with cmake 4
Date: Fri, 24 Oct 2025 02:33:26 +0000
Message-ID: <455111.patch.8cf5a84efdda@nixpkgs.nixlore.dev>
In-Reply-To: <455111@nixpkgs.nixlore.dev>
References: <455111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455111/commits/8cf5a84efdda10d5502817944373f9aaf6ac6bdf
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kdb/cmake-minimum-required.patch          | 23 +++++++++++++++++++
 pkgs/development/libraries/kdb/default.nix    |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/kdb/cmake-minimum-required.patch

diff --git a/pkgs/development/libraries/kdb/cmake-minimum-required.patch b/pkgs/development/libraries/kdb/cmake-minimum-required.patch
new file mode 100644
index 000000000000..770a48465c9f
--- /dev/null
+++ b/pkgs/development/libraries/kdb/cmake-minimum-required.patch
@@ -0,0 +1,23 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 940acbaa..11256fe9 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 3.0 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.20 FATAL_ERROR)
+ find_package(ECM 1.8.0 REQUIRED NO_MODULE)
+ set(CMAKE_MODULE_PATH ${CMAKE_SOURCE_DIR}/cmake/modules ${ECM_MODULE_PATH} ${ECM_KDE_MODULE_DIR})
+ include(SetKDbCMakePolicies NO_POLICY_SCOPE)
+diff --git a/cmake/modules/SetKDbCMakePolicies.cmake b/cmake/modules/SetKDbCMakePolicies.cmake
+index bc28d8a8..85370c22 100644
+--- a/cmake/modules/SetKDbCMakePolicies.cmake
++++ b/cmake/modules/SetKDbCMakePolicies.cmake
+@@ -9,7 +9,7 @@ cmake_policy(SET CMP0053 NEW) # TODO remove, temporary fix for a bug in Qt 5.8's
+                               # "Simplify variable reference and escape sequence evaluation"
+ 
+ if(POLICY CMP0059) # Don’t treat DEFINITIONS as a built-in directory property.
+-    cmake_policy(SET CMP0059 OLD)
++    cmake_policy(SET CMP0059 NEW)
+ endif()
+ if(POLICY CMP0063) # Honor visibility properties for all target types (since cmake 3.3)
+     cmake_policy(SET CMP0063 NEW)
diff --git a/pkgs/development/libraries/kdb/default.nix b/pkgs/development/libraries/kdb/default.nix
index 8909caffcef7..4a374608e26f 100644
--- a/pkgs/development/libraries/kdb/default.nix
+++ b/pkgs/development/libraries/kdb/default.nix
@@ -23,6 +23,8 @@ mkDerivation rec {
   };
 
   patches = [
+    # fix build with newer CMake versions
+    ./cmake-minimum-required.patch
     # fix build with newer QT versions
     (fetchpatch {
       url = "https://github.com/KDE/kdb/commit/b36d74f13a1421437a725fb74502c993c359392a.patch";
