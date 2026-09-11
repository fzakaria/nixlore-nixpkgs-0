From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renderdoc: 1.45 -> 1.46
Date: Fri, 11 Sep 2026 10:56:36 +0000
Message-ID: <562245.patch.91d23d7925f4@nixpkgs.nixlore.dev>
In-Reply-To: <562245@nixpkgs.nixlore.dev>
References: <562245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562245/commits/91d23d7925f410ff129e283fd51be64c8fa644c9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream still won't budge on PCRE, so I authored a new patch to replace the reverted commit that no longer applies.
---
 pkgs/by-name/re/renderdoc/package.nix       | 17 +++++------
 pkgs/by-name/re/renderdoc/remove-pcre.patch | 34 +++++++++++++++++++++
 2 files changed, 41 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/re/renderdoc/remove-pcre.patch

diff --git a/pkgs/by-name/re/renderdoc/package.nix b/pkgs/by-name/re/renderdoc/package.nix
index 12912b92fcaa..6a0ab872da1d 100644
--- a/pkgs/by-name/re/renderdoc/package.nix
+++ b/pkgs/by-name/re/renderdoc/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renderdoc";
-  version = "1.45";
+  version = "1.46";
 
   src = fetchFromGitHub {
     owner = "baldurk";
     repo = "renderdoc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0XwKOLzkFN5u2ItRKPxNVC3hP3X6RVZyEL82LvYS0EA=";
+    hash = "sha256-NW0gqSTKL5X6PWda/l/+qjdENySwh9dmD4k5CBr2kG0=";
   };
 
   outputs = [
@@ -51,15 +51,12 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  # https://github.com/baldurk/renderdoc/issues/2945
+  # https://github.com/baldurk/renderdoc/issues/3902
   patches = [
-    (fetchpatch {
-      # https://github.com/baldurk/renderdoc/issues/2945
-      # https://github.com/baldurk/renderdoc/commit/adf8acbccd642c8bc62256fb5580795320364895
-      name = "devendor-pcre.patch";
-      url = "https://github.com/baldurk/renderdoc/commit/adf8acbccd642c8bc62256fb5580795320364895.patch?full_index=1";
-      hash = "sha256-uQoSVmgU09tw7ccTnH1MrisDisTUbaXTelA1YdsYPlM=";
-      revert = true;
-    })
+    # custom revert of
+    # https://github.com/baldurk/renderdoc/commit/adf8acbccd642c8bc62256fb5580795320364895
+    ./remove-pcre.patch
   ];
   swig_patches = [
     # use PCRE2 instead of PCRE
diff --git a/pkgs/by-name/re/renderdoc/remove-pcre.patch b/pkgs/by-name/re/renderdoc/remove-pcre.patch
new file mode 100644
index 000000000000..2440b426c435
--- /dev/null
+++ b/pkgs/by-name/re/renderdoc/remove-pcre.patch
@@ -0,0 +1,34 @@
+diff --git a/qrenderdoc/CMakeLists.txt b/qrenderdoc/CMakeLists.txt
+index 218c1ab..039fe4e 100644
+--- a/qrenderdoc/CMakeLists.txt
++++ b/qrenderdoc/CMakeLists.txt
+@@ -159,29 +159,9 @@ if(NOT ${CMAKE_VERSION} VERSION_LESS "3.24")
+     cmake_policy(SET CMP0135 NEW)
+ endif()
+ 
+-CHECK_INCLUDE_FILE(pcre.h PCRE_HEADER)
+-
+ set(PCRE_PREFIX_PATH "")
+ 
+-if(PCRE_HEADER)
+-    message(STATUS "pcre library is found, using it as-is")
+-
+     add_custom_target(local_pcre)
+-else()
+-    message(STATUS "pcre header is not found! building pcre locally")
+-    
+-    # fetch pcre if missing
+-    ExternalProject_Add(local_pcre
+-        # using an URL to a zip directly so we don't clone the history etc
+-        URL ${RENDERDOC_PCRE_PACKAGE}
+-        BUILD_IN_SOURCE 1
+-        CONFIGURE_COMMAND autoreconf -f -v > /dev/null 2>&1
+-        COMMAND CC=${SWIG_CONFIGURE_CC} CXX=${SWIG_CONFIGURE_CXX} CFLAGS=-fPIC CXXFLAGS=-fPIC ${SET_SYSTEM_PATH_COMMAND} ./configure --prefix=${CMAKE_BINARY_DIR} --disable-shared > /dev/null
+-        BUILD_COMMAND ${GENERATOR_MAKE} ${GENERATOR_MAKE_PARAMS} > /dev/null 2>&1
+-        INSTALL_COMMAND ${GENERATOR_MAKE} install > /dev/null 2>&1)
+-
+-    set(PCRE_PREFIX_PATH "--with-pcre-prefix=${CMAKE_BINARY_DIR}")
+-endif()
+ 
+ # Compile our custom SWIG that will do scoped/strong enum classes
+ ExternalProject_Add(custom_swig
