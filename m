From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renderdoc: 1.46 -> 1.47
Date: Sat, 31 Oct 2026 20:04:28 +0000
Message-ID: <581517.patch.c8591c22caf6@nixpkgs.nixlore.dev>
In-Reply-To: <581517@nixpkgs.nixlore.dev>
References: <581517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581517/commits/c8591c22caf65670617fd6c5d18cdc8355ff4f41
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch failed to apply and had to be rebased, so i minimized it to prevent future failures
---
 pkgs/by-name/re/renderdoc/package.nix       |  7 ++---
 pkgs/by-name/re/renderdoc/remove-pcre.patch | 31 ++++-----------------
 2 files changed, 8 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/re/renderdoc/package.nix b/pkgs/by-name/re/renderdoc/package.nix
index 04c3afe3d92b..6df21f9487dc 100644
--- a/pkgs/by-name/re/renderdoc/package.nix
+++ b/pkgs/by-name/re/renderdoc/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renderdoc";
-  version = "1.46";
+  version = "1.47";
 
   src = fetchFromGitHub {
     owner = "baldurk";
     repo = "renderdoc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NW0gqSTKL5X6PWda/l/+qjdENySwh9dmD4k5CBr2kG0=";
+    hash = "sha256-87ltsDdrZ0GDLmPgIDbfHBQCcWeQ6oS1sohgKcpRbvc=";
   };
 
   outputs = [
@@ -54,8 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/baldurk/renderdoc/issues/2945
   # https://github.com/baldurk/renderdoc/issues/3902
   patches = [
-    # custom revert of
-    # https://github.com/baldurk/renderdoc/commit/adf8acbccd642c8bc62256fb5580795320364895
+    # trick the build to think PCRE is present, we use PCRE2 instead through fedora patches
     ./remove-pcre.patch
   ];
   swig_patches = [
diff --git a/pkgs/by-name/re/renderdoc/remove-pcre.patch b/pkgs/by-name/re/renderdoc/remove-pcre.patch
index 2440b426c435..7a61ef5513e6 100644
--- a/pkgs/by-name/re/renderdoc/remove-pcre.patch
+++ b/pkgs/by-name/re/renderdoc/remove-pcre.patch
@@ -1,34 +1,13 @@
 diff --git a/qrenderdoc/CMakeLists.txt b/qrenderdoc/CMakeLists.txt
-index 218c1ab..039fe4e 100644
+index 47fa949..1858b13 100644
 --- a/qrenderdoc/CMakeLists.txt
 +++ b/qrenderdoc/CMakeLists.txt
-@@ -159,29 +159,9 @@ if(NOT ${CMAKE_VERSION} VERSION_LESS "3.24")
-     cmake_policy(SET CMP0135 NEW)
- endif()
+@@ -163,7 +163,7 @@ CHECK_INCLUDE_FILE(pcre.h PCRE_HEADER)
  
--CHECK_INCLUDE_FILE(pcre.h PCRE_HEADER)
--
  set(PCRE_PREFIX_PATH "")
  
 -if(PCRE_HEADER)
--    message(STATUS "pcre library is found, using it as-is")
--
-     add_custom_target(local_pcre)
--else()
--    message(STATUS "pcre header is not found! building pcre locally")
--    
--    # fetch pcre if missing
--    ExternalProject_Add(local_pcre
--        # using an URL to a zip directly so we don't clone the history etc
--        URL ${RENDERDOC_PCRE_PACKAGE}
--        BUILD_IN_SOURCE 1
--        CONFIGURE_COMMAND autoreconf -f -v > /dev/null 2>&1
--        COMMAND CC=${SWIG_CONFIGURE_CC} CXX=${SWIG_CONFIGURE_CXX} CFLAGS=-fPIC CXXFLAGS=-fPIC ${SET_SYSTEM_PATH_COMMAND} ./configure --prefix=${CMAKE_BINARY_DIR} --disable-shared > /dev/null
--        BUILD_COMMAND ${GENERATOR_MAKE} ${GENERATOR_MAKE_PARAMS} > /dev/null 2>&1
--        INSTALL_COMMAND ${GENERATOR_MAKE} install > /dev/null 2>&1)
--
--    set(PCRE_PREFIX_PATH "--with-pcre-prefix=${CMAKE_BINARY_DIR}")
--endif()
++if(true)
+     message(STATUS "pcre library is found, using it as-is")
  
- # Compile our custom SWIG that will do scoped/strong enum classes
- ExternalProject_Add(custom_swig
+     add_custom_target(local_pcre)
