From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] opensubdiv: fix vtk_9_6 CUDA build by patching opensubdiv-config.cmake.in
Date: Thu, 08 Oct 2026 13:16:21 +0000
Message-ID: <571724.patch.284e0a0b80db@nixpkgs.nixlore.dev>
In-Reply-To: <571724@nixpkgs.nixlore.dev>
References: <571724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571724/commits/284e0a0b80db95b881958bb19c44fe0d3588d794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensubdiv/cmake-config.patch | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensubdiv/cmake-config.patch b/pkgs/by-name/op/opensubdiv/cmake-config.patch
index 214482a0e4b7..e8ab39ba0f33 100644
--- a/pkgs/by-name/op/opensubdiv/cmake-config.patch
+++ b/pkgs/by-name/op/opensubdiv/cmake-config.patch
@@ -2,12 +2,16 @@ diff --git a/opensubdiv-config.cmake.in b/opensubdiv-config.cmake.in
 index 08a005aa..48fd2cdc 100644
 --- a/opensubdiv-config.cmake.in
 +++ b/opensubdiv-config.cmake.in
-@@ -1,6 +1,6 @@
+@@ -1,6 +1,10 @@
  @PACKAGE_INIT@
  
 -set_and_check(OpenSubdiv_INCLUDE_DIR "${PACKAGE_PREFIX_DIR}/@CMAKE_INSTALL_INCLUDEDIR@")
 -set_and_check(OpenSubdiv_LIB_DIR "${PACKAGE_PREFIX_DIR}/@CMAKE_INSTALL_LIBDIR@")
 +set(OpenSubdiv_INCLUDE_DIR "@CMAKE_INSTALL_FULL_INCLUDEDIR@")
 +set(OpenSubdiv_LIB_DIR "@CMAKE_INSTALL_FULL_LIBDIR@")
++
++# The exported targets reference Threads::Threads (e.g. when built with CUDA)
++include(CMakeFindDependencyMacro)
++find_dependency(Threads)
  
  include("${CMAKE_CURRENT_LIST_DIR}/OpenSubdivTargets.cmake")
