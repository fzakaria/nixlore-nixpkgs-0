From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] clucene-core: move to pkgs/by-name and rename from clucene_core
Date: Mon, 12 Jan 2026 16:31:29 +0000
Message-ID: <479415.patch.ff4964de3563@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/ff4964de3563a9c9461283cba38d04cb9c8037eb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../office/libreoffice/default.nix            |   4 +-
 pkgs/by-name/bi/bibletime/package.nix         |   6 +-
 ...ile-by-adding-clucene-shared-library.patch |  19 ++++
 ...B_configuration_in_shared_CMakeLists.patch |  20 ++++
 .../clucene-core_2/Install-contribs-lib.patch |  49 +++++++++
 .../cl/clucene-core_2/fix-darwin.patch        |  62 +++++++++++
 .../fix-missing-include-time.patch            |  49 +++++++++
 pkgs/by-name/cl/clucene-core_2/package.nix    | 103 ++++++++++++++++++
 .../cl/clucene-core_2/pthread-include.patch   |  14 +++
 pkgs/by-name/do/dovecot/package.nix           |   4 +-
 pkgs/by-name/sw/sword/package.nix             |   4 +-
 .../libraries/clucene-core/2.x.nix            | 103 ------------------
 ...ile-by-adding-clucene-shared-library.patch |  19 ----
 ...B_configuration_in_shared_CMakeLists.patch |  20 ----
 .../clucene-core/Install-contribs-lib.patch   |  49 ---------
 .../libraries/clucene-core/fix-darwin.patch   |  62 -----------
 .../fix-missing-include-time.patch            |  49 ---------
 .../clucene-core/pthread-include.patch        |  14 ---
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   4 +-
 20 files changed, 328 insertions(+), 328 deletions(-)
 create mode 100644 pkgs/by-name/cl/clucene-core_2/Fix-pkgconfig-file-by-adding-clucene-shared-library.patch
 create mode 100644 pkgs/by-name/cl/clucene-core_2/Fixing_ZLIB_configuration_in_shared_CMakeLists.patch
 create mode 100644 pkgs/by-name/cl/clucene-core_2/Install-contribs-lib.patch
 create mode 100644 pkgs/by-name/cl/clucene-core_2/fix-darwin.patch
 create mode 100644 pkgs/by-name/cl/clucene-core_2/fix-missing-include-time.patch
 create mode 100644 pkgs/by-name/cl/clucene-core_2/package.nix
 create mode 100644 pkgs/by-name/cl/clucene-core_2/pthread-include.patch
 delete mode 100644 pkgs/development/libraries/clucene-core/2.x.nix
 delete mode 100644 pkgs/development/libraries/clucene-core/Fix-pkgconfig-file-by-adding-clucene-shared-library.patch
 delete mode 100644 pkgs/development/libraries/clucene-core/Fixing_ZLIB_configuration_in_shared_CMakeLists.patch
 delete mode 100644 pkgs/development/libraries/clucene-core/Install-contribs-lib.patch
 delete mode 100644 pkgs/development/libraries/clucene-core/fix-darwin.patch
 delete mode 100644 pkgs/development/libraries/clucene-core/fix-missing-include-time.patch
 delete mode 100644 pkgs/development/libraries/clucene-core/pthread-include.patch

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index b6207c808046..a517dec53f94 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -66,7 +66,7 @@
   nspr,
   libwpg,
   dbus-glib,
-  clucene_core_2,
+  clucene-core_2,
   libcdr,
   lcms2,
   unixODBC,
@@ -408,7 +408,7 @@ stdenv.mkDerivation (finalAttrs: {
       bluez5
       box2d_2
       cairo
-      clucene_core_2
+      clucene-core_2
       cppunit
       cups
       curl
diff --git a/pkgs/by-name/bi/bibletime/package.nix b/pkgs/by-name/bi/bibletime/package.nix
index bc9fb7836e05..61e7063f4324 100644
--- a/pkgs/by-name/bi/bibletime/package.nix
+++ b/pkgs/by-name/bi/bibletime/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   boost,
-  clucene_core_2,
+  clucene-core_2,
   cmake,
   docbook_xml_dtd_45,
   docbook_xsl_ns,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    clucene_core_2
+    clucene-core_2
     qtbase
     qtsvg
     qttools
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preConfigure = ''
-    export CLUCENE_HOME=${clucene_core_2};
+    export CLUCENE_HOME=${clucene-core_2};
     export SWORD_HOME=${sword};
   '';
 
diff --git a/pkgs/by-name/cl/clucene-core_2/Fix-pkgconfig-file-by-adding-clucene-shared-library.patch b/pkgs/by-name/cl/clucene-core_2/Fix-pkgconfig-file-by-adding-clucene-shared-library.patch
new file mode 100644
index 000000000000..80e49a8e712e
--- /dev/null
+++ b/pkgs/by-name/cl/clucene-core_2/Fix-pkgconfig-file-by-adding-clucene-shared-library.patch
@@ -0,0 +1,19 @@
+From 7be4a19b76d98260cf95040a47935f854a4ba7a4 Mon Sep 17 00:00:00 2001
+From: Valentin Rusu <kde@rusu.info>
+Date: Sat, 17 Dec 2011 13:47:58 +0100
+Subject: [PATCH] Fix .pc file by adding clucene-shared library
+
+---
+ src/core/libclucene-core.pc.cmake |    2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+--- a/src/core/libclucene-core.pc.cmake
++++ b/src/core/libclucene-core.pc.cmake
+@@ -6,6 +6,6 @@ includedir=${prefix}/include:${prefix}/i
+ Name: libclucene
+ Description: CLucene - a C++ search engine, ported from the popular Apache Lucene
+ Version: @CLUCENE_VERSION_MAJOR@.@CLUCENE_VERSION_MINOR@.@CLUCENE_VERSION_REVISION@.@CLUCENE_VERSION_PATCH@
+-Libs: -L${prefix}/@LIB_DESTINATION@/ -lclucene-core
++Libs: -L${prefix}/@LIB_DESTINATION@/ -lclucene-core -lclucene-shared
+ Cflags: -I${prefix}/include -I${prefix}/include/CLucene/ext
+ ~
diff --git a/pkgs/by-name/cl/clucene-core_2/Fixing_ZLIB_configuration_in_shared_CMakeLists.patch b/pkgs/by-name/cl/clucene-core_2/Fixing_ZLIB_configuration_in_shared_CMakeLists.patch
new file mode 100644
index 000000000000..f5f44a7fa2c4
--- /dev/null
+++ b/pkgs/by-name/cl/clucene-core_2/Fixing_ZLIB_configuration_in_shared_CMakeLists.patch
@@ -0,0 +1,20 @@
+From 772481ca94071ddfe65102a451926e4f9aeb4d2c Mon Sep 17 00:00:00 2001
+From: Veit Jahns <idolum@users.sourceforge.net>
+Date: Thu, 26 May 2011 13:35:28 +0200
+Subject: [PATCH] Fixing ZLIB configuration in shared's CMakeLists
+
+---
+ src/shared/CMakeLists.txt |    2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+--- a/src/shared/CMakeLists.txt
++++ b/src/shared/CMakeLists.txt
+@@ -42,7 +42,7 @@ INCLUDE (CheckAtomicFunctions)
+ find_package(ZLIB)
+ IF ( ZLIB_FOUND )
+   SET ( EXTRA_LIBS ${EXTRA_LIBS} ${ZLIB_LIBRARY} )
+-ELSEIF ( ZLIB_FOUND )
++ELSE ( ZLIB_FOUND )
+   MESSAGE( "ZLIB not found, using local: ${clucene-ext_SOURCE_DIR}/zlib" )
+   SET(ZLIB_INCLUDE_DIR ${clucene-ext_SOURCE_DIR}/zlib )
+   SET(ZLIB_LIBRARY ${clucene-ext_BINARY_DIR})
diff --git a/pkgs/by-name/cl/clucene-core_2/Install-contribs-lib.patch b/pkgs/by-name/cl/clucene-core_2/Install-contribs-lib.patch
new file mode 100644
index 000000000000..899411fe02b4
--- /dev/null
+++ b/pkgs/by-name/cl/clucene-core_2/Install-contribs-lib.patch
@@ -0,0 +1,49 @@
+Description: contribs-lib is not built and installed even with config
+Author: Vitaliy Filippov
+Bug: https://sourceforge.net/tracker/index.php?func=detail&aid=3392466&group_id=80013&atid=558446
+ 
+---
+ CMakeLists.txt                  |    2 +-
+ src/contribs-lib/CMakeLists.txt |   17 +++++++++++++++++
+ 2 files changed, 18 insertions(+), 1 deletion(-)
+
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -163,7 +163,7 @@ IF ( BUILD_CONTRIBS )
+   SET(BUILD_CONTRIBS_LIB 1)
+ ENDIF ( BUILD_CONTRIBS )
+ IF ( BUILD_CONTRIBS_LIB )
+-  ADD_SUBDIRECTORY (src/contribs-lib EXCLUDE_FROM_ALL)
++  ADD_SUBDIRECTORY (src/contribs-lib)
+ ENDIF ( BUILD_CONTRIBS_LIB )
+ 
+ 
+--- a/src/contribs-lib/CMakeLists.txt
++++ b/src/contribs-lib/CMakeLists.txt
+@@ -106,9 +106,26 @@ add_library(clucene-contribs-lib SHARED
+ )
+ TARGET_LINK_LIBRARIES(clucene-contribs-lib ${clucene_contrib_extra_libs})
+ 
++#install public headers.
++FOREACH(file ${HEADERS})
++	get_filename_component(apath ${file} PATH)
++	get_filename_component(aname ${file} NAME)
++	file(RELATIVE_PATH relpath ${CMAKE_SOURCE_DIR}/src/contribs-lib ${apath})
++	IF ( NOT aname MATCHES "^_.*" )
++		install(FILES ${file} 
++		        DESTINATION include/${relpath}
++		        COMPONENT development)
++	ENDIF ( NOT aname MATCHES "^_.*" )
++ENDFOREACH(file)
++
+ #set properties on the libraries
+ SET_TARGET_PROPERTIES(clucene-contribs-lib PROPERTIES
+     VERSION ${CLUCENE_VERSION}
+     SOVERSION ${CLUCENE_SOVERSION}
+     COMPILE_DEFINITIONS_DEBUG _DEBUG
+ )
++
++#and install library
++install(TARGETS clucene-contribs-lib 
++        DESTINATION ${LIB_DESTINATION}  
++        COMPONENT runtime )
diff --git a/pkgs/by-name/cl/clucene-core_2/fix-darwin.patch b/pkgs/by-name/cl/clucene-core_2/fix-darwin.patch
new file mode 100644
index 000000000000..cb47a4f3763f
--- /dev/null
+++ b/pkgs/by-name/cl/clucene-core_2/fix-darwin.patch
@@ -0,0 +1,62 @@
+--- a/src/shared/CLucene/config/repl_tchar.h
++++ b/src/shared/CLucene/config/repl_tchar.h
+@@ -28,26 +28,26 @@
+         #define _istdigit iswdigit //* digit char check
+         #define _totlower towlower //* convert char to lower case
+         #define _totupper towupper //* convert char to lower case
+-        #define _tcslwr wcslwr //* convert string to lower case
++        #define _tcslwr std::wcslwr //* convert string to lower case
+ 
+         //these are the string handling functions
+         //we may need to create wide-character/multi-byte replacements for these
+-        #define _tcscpy wcscpy //copy a string to another string
+-        #define _tcsncpy wcsncpy //copy a specified amount of one string to another string.
+-        #define _tcscat wcscat //copy a string onto the end of the other string
+-    		#define _tcsncat wcsncat
+-        #define _tcschr wcschr //find location of one character
+-        #define _tcsstr wcsstr //find location of a string
+-        #define _tcslen wcslen //get length of a string
+-        #define _tcscmp wcscmp //case sensitive compare two strings
+-        #define _tcsncmp wcsncmp //case sensitive compare two strings
+-        #define _tcscspn wcscspn //location of any of a set of character in a string
++        #define _tcscpy std::wcscpy //copy a string to another string
++        #define _tcsncpy std::wcsncpy //copy a specified amount of one string to another string.
++        #define _tcscat std::wcscat //copy a string onto the end of the other string
++    		#define _tcsncat std::wcsncat
++        #define _tcschr std::wcschr //find location of one character
++        #define _tcsstr std::wcsstr //find location of a string
++        #define _tcslen std::wcslen //get length of a string
++        #define _tcscmp std::wcscmp //case sensitive compare two strings
++        #define _tcsncmp std::wcsncmp //case sensitive compare two strings
++        #define _tcscspn std::wcscspn //location of any of a set of character in a string
+ 
+ 				//string compare
+         #ifdef _CL_HAVE_FUNCTION_WCSICMP
+-            #define _tcsicmp wcsicmp //* case insensitive compare two string
++            #define _tcsicmp std::wcsicmp //* case insensitive compare two string
+         #else
+-            #define _tcsicmp wcscasecmp //* case insensitive compare two string
++            #define _tcsicmp std::wcscasecmp //* case insensitive compare two string
+         #endif
+ 				#if defined(_CL_HAVE_FUNCTION_WCSDUP)
+ 			  	#define _tcsdup	wcsdup
+@@ -56,8 +56,8 @@
+ 			  #endif
+ 
+         //conversion functions
+-        #define _tcstod wcstod //convert a string to a double
+-        #define _tcstoi64 wcstoll //* convers a string to an 64bit bit integer
++        #define _tcstod std::wcstod //convert a string to a double
++        #define _tcstoi64 std::wcstoll //* convers a string to an 64bit bit integer
+         #define _itot _i64tot
+         #define _i64tot lltow //* converts a 64 bit integer to a string (with base)
+     #else //if defined(_ASCII)
+@@ -105,7 +105,7 @@
+     //some tchar headers miss these...
+     #ifndef _tcstoi64
+         #if defined(_UCS2)
+-        	#define _tcstoi64 wcstoll //* convers a string to an 64bit bit integer
++        	#define _tcstoi64 std::wcstoll //* convers a string to an 64bit bit integer
+         #else
+         	#define _tcstoi64 strtoll
+         #endif
diff --git a/pkgs/by-name/cl/clucene-core_2/fix-missing-include-time.patch b/pkgs/by-name/cl/clucene-core_2/fix-missing-include-time.patch
new file mode 100644
index 000000000000..0ac26f76929a
--- /dev/null
+++ b/pkgs/by-name/cl/clucene-core_2/fix-missing-include-time.patch
@@ -0,0 +1,49 @@
+From c1c2000c35ff39b09cb70fbdf66a107d3b17a674 Mon Sep 17 00:00:00 2001
+From: Stephan Bergmann <sbergman@redhat.com>
+Date: Wed, 12 Oct 2022 08:40:49 +0200
+Subject: [PATCH] Fix missing #include <time.h>
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+At least on recent Fedora 37 beta, building now failed with
+
+> CLucene/document/DateTools.cpp:26:19: error: ‘gmtime’ was not declared in this scope
+>    26 |         tm *ptm = gmtime(&secs);
+>       |                   ^~~~~~
+
+etc.
+
+As it turns out, after 22f9d40320e3deeaa8d6aaa7a770077c20a21dae "git-svn-id:
+https://clucene.svn.sourceforge.net/svnroot/clucene/branches/lucene2_3_2@2672
+20ef185c-fe11-0410-a618-ba9304b01011" on 2008-06-26 had commented out
+_CL_TIME_WITH_SYS_TIME in clucene-config.h.cmake as "not actually used for
+anything", then cceccfb52917b5f4da447f1cf20c135952d41442 "Presenting DateTools
+and deprecating DateField. DateTools still requires some testing and its own
+unit testing" on 2008-06-29 had introduced this use of it (into then
+src/CLucene/document/DateTools.H).  And apparently most build environments have
+silently been happy ever since when the dead leading check for
+_CL_TIME_WITH_SYS_TIME didn't include both <sys/time.h> and <time.h>, but the
+following check for _CL_HAVE_SYS_TIME_H only included <sys/time.h> but not
+<time.h>.
+---
+ src/shared/CLucene/clucene-config.h.cmake | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/src/shared/CLucene/clucene-config.h.cmake b/src/shared/CLucene/clucene-config.h.cmake
+index bd8683a5..6fe0f92b 100644
+--- a/src/shared/CLucene/clucene-config.h.cmake
++++ b/src/shared/CLucene/clucene-config.h.cmake
+@@ -100,8 +100,7 @@ ${SYMBOL__T}
+ //#cmakedefine _CL_STAT_MACROS_BROKEN
+ 
+ /* Define to 1 if you can safely include both <sys/time.h> and <time.h>. */
+-//not actually used for anything...
+-//#cmakedefine _CL_TIME_WITH_SYS_TIME  1 
++#cmakedefine _CL_TIME_WITH_SYS_TIME  1 
+ 
+ /* Define that we will be using -fvisibility=hidden, and 
+  * make public classes visible using __attribute__ ((visibility("default")))
+-- 
+2.37.3
+
diff --git a/pkgs/by-name/cl/clucene-core_2/package.nix b/pkgs/by-name/cl/clucene-core_2/package.nix
new file mode 100644
index 000000000000..e3da56146fae
--- /dev/null
+++ b/pkgs/by-name/cl/clucene-core_2/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  cmake,
+  boost,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "clucene-core";
+  version = "2.3.3.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/clucene/clucene-core-${version}.tar.gz";
+    sha256 = "1arffdwivig88kkx685pldr784njm0249k0rb1f1plwavlrw9zfx";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    boost
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_CONTRIBS=ON"
+    "-DBUILD_CONTRIBS_LIB=ON"
+    "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-D_CL_HAVE_GCC_ATOMIC_FUNCTIONS=0"
+    "-D_CL_HAVE_NAMESPACES_EXITCODE=0"
+    "-D_CL_HAVE_NAMESPACES_EXITCODE__TRYRUN_OUTPUT="
+    "-D_CL_HAVE_NO_SNPRINTF_BUG_EXITCODE=0"
+    "-D_CL_HAVE_NO_SNPRINTF_BUG_EXITCODE__TRYRUN_OUTPUT="
+    "-D_CL_HAVE_TRY_BLOCKS_EXITCODE=0"
+    "-D_CL_HAVE_TRY_BLOCKS_EXITCODE__TRYRUN_OUTPUT="
+    "-D_CL_HAVE_PTHREAD_MUTEX_RECURSIVE=0"
+    "-DLUCENE_STATIC_CONSTANT_SYNTAX_EXITCODE=0"
+    "-DLUCENE_STATIC_CONSTANT_SYNTAX_EXITCODE__TRYRUN_OUTPUT="
+  ];
+
+  patches = [
+    # From debian
+    ./Fix-pkgconfig-file-by-adding-clucene-shared-library.patch
+    ./Fixing_ZLIB_configuration_in_shared_CMakeLists.patch
+    ./Install-contribs-lib.patch
+    # From arch
+    ./fix-missing-include-time.patch
+
+    # required for darwin and linux-musl
+    ./pthread-include.patch
+
+    # cmake 4 support
+    (fetchpatch {
+      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-cpp/clucene/files/clucene-2.3.3.4-cmake4.patch?id=e06df280c75b0f0803954338466e5278d777f984";
+      hash = "sha256-e0u6J91bnuy24hIrSl+Ap5Xwds/nzzGiWpzskwaGx9o=";
+    })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ./fix-darwin.patch
+
+    # see https://bugs.gentoo.org/869170
+    (fetchpatch {
+      url = "https://869170.bugs.gentoo.org/attachment.cgi?id=858825";
+      hash = "sha256-TbAfBKdXh+1HepZc8J6OhK1XGwhwBCMvO8QBDsad998=";
+    })
+  ];
+
+  # see https://github.com/macports/macports-ports/commit/236d43f2450c6be52dc42fd3a2bbabbaa5136201
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/shared/CMakeLists.txt --replace 'fstati64;_fstati64;fstat64;fstat;_fstat' 'fstat;_fstat'
+    substituteInPlace src/shared/CMakeLists.txt --replace 'stati64;_stati64;stat64;stat;_stat' 'stat;_stat'
+  '';
+
+  # fails with "Unable to find executable:
+  # /build/clucene-core-2.3.3.4/build/bin/cl_test"
+  doCheck = false;
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
+
+  meta = {
+    description = "Core library for full-featured text search engine";
+    longDescription = ''
+      CLucene is a high-performance, scalable, cross platform, full-featured,
+      open-source indexing and searching API. Specifically, CLucene is the guts
+      of a search engine, the hard stuff. You write the easy stuff: the UI and
+      the process of selecting and parsing your data files to pump them into
+      the search engine yourself, and any specialized queries to pull it back
+      for display or further processing.
+
+      CLucene is a port of the very popular Java Lucene text search engine API.
+    '';
+    homepage = "https://clucene.sourceforge.net";
+    platforms = lib.platforms.unix;
+    license = with lib.licenses; [
+      asl20
+      lgpl2
+    ];
+  };
+}
diff --git a/pkgs/by-name/cl/clucene-core_2/pthread-include.patch b/pkgs/by-name/cl/clucene-core_2/pthread-include.patch
new file mode 100644
index 000000000000..73a168c132f4
--- /dev/null
+++ b/pkgs/by-name/cl/clucene-core_2/pthread-include.patch
@@ -0,0 +1,14 @@
+--- a/src/shared/CLucene/LuceneThreads.h
++++ b/src/shared/CLucene/LuceneThreads.h
+@@ -7,6 +7,9 @@
+ #ifndef _LuceneThreads_h
+ #define  _LuceneThreads_h
+
++#if defined(_CL_HAVE_PTHREAD)
++	#include <pthread.h>
++#endif
+
+ CL_NS_DEF(util)
+ class CLuceneThreadIdCompare;
+
+
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index 92757140467b..52cd9b4b1e05 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -17,7 +17,7 @@
   pam,
   libcap,
   coreutils,
-  clucene_core_2,
+  clucene-core_2,
   icu75,
   libexttextcat,
   libsodium,
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     zlib
     zstd
     xz
-    clucene_core_2
+    clucene-core_2
     icu75
     libexttextcat
     libsodium
diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
index 3e9f942466d0..1c0afb3d13fb 100644
--- a/pkgs/by-name/sw/sword/package.nix
+++ b/pkgs/by-name/sw/sword/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   icu,
-  clucene_core,
+  clucene-core,
 
   autoreconfHook,
   bzip2,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (
       icu
     ]
     ++ (lib.optionals stdenv.hostPlatform.isUnix [
-      clucene_core
+      clucene-core
       curl
     ])
     ++ (lib.optionals stdenv.hostPlatform.isWindows [
diff --git a/pkgs/development/libraries/clucene-core/2.x.nix b/pkgs/development/libraries/clucene-core/2.x.nix
deleted file mode 100644
index e3da56146fae..000000000000
--- a/pkgs/development/libraries/clucene-core/2.x.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  cmake,
-  boost,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clucene-core";
-  version = "2.3.3.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/clucene/clucene-core-${version}.tar.gz";
-    sha256 = "1arffdwivig88kkx685pldr784njm0249k0rb1f1plwavlrw9zfx";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    boost
-    zlib
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_CONTRIBS=ON"
-    "-DBUILD_CONTRIBS_LIB=ON"
-    "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "-D_CL_HAVE_GCC_ATOMIC_FUNCTIONS=0"
-    "-D_CL_HAVE_NAMESPACES_EXITCODE=0"
-    "-D_CL_HAVE_NAMESPACES_EXITCODE__TRYRUN_OUTPUT="
-    "-D_CL_HAVE_NO_SNPRINTF_BUG_EXITCODE=0"
-    "-D_CL_HAVE_NO_SNPRINTF_BUG_EXITCODE__TRYRUN_OUTPUT="
-    "-D_CL_HAVE_TRY_BLOCKS_EXITCODE=0"
-    "-D_CL_HAVE_TRY_BLOCKS_EXITCODE__TRYRUN_OUTPUT="
-    "-D_CL_HAVE_PTHREAD_MUTEX_RECURSIVE=0"
-    "-DLUCENE_STATIC_CONSTANT_SYNTAX_EXITCODE=0"
-    "-DLUCENE_STATIC_CONSTANT_SYNTAX_EXITCODE__TRYRUN_OUTPUT="
-  ];
-
-  patches = [
-    # From debian
-    ./Fix-pkgconfig-file-by-adding-clucene-shared-library.patch
-    ./Fixing_ZLIB_configuration_in_shared_CMakeLists.patch
-    ./Install-contribs-lib.patch
-    # From arch
-    ./fix-missing-include-time.patch
-
-    # required for darwin and linux-musl
-    ./pthread-include.patch
-
-    # cmake 4 support
-    (fetchpatch {
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/dev-cpp/clucene/files/clucene-2.3.3.4-cmake4.patch?id=e06df280c75b0f0803954338466e5278d777f984";
-      hash = "sha256-e0u6J91bnuy24hIrSl+Ap5Xwds/nzzGiWpzskwaGx9o=";
-    })
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    ./fix-darwin.patch
-
-    # see https://bugs.gentoo.org/869170
-    (fetchpatch {
-      url = "https://869170.bugs.gentoo.org/attachment.cgi?id=858825";
-      hash = "sha256-TbAfBKdXh+1HepZc8J6OhK1XGwhwBCMvO8QBDsad998=";
-    })
-  ];
-
-  # see https://github.com/macports/macports-ports/commit/236d43f2450c6be52dc42fd3a2bbabbaa5136201
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace src/shared/CMakeLists.txt --replace 'fstati64;_fstati64;fstat64;fstat;_fstat' 'fstat;_fstat'
-    substituteInPlace src/shared/CMakeLists.txt --replace 'stati64;_stati64;stat64;stat;_stat' 'stat;_stat'
-  '';
-
-  # fails with "Unable to find executable:
-  # /build/clucene-core-2.3.3.4/build/bin/cl_test"
-  doCheck = false;
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
-
-  meta = {
-    description = "Core library for full-featured text search engine";
-    longDescription = ''
-      CLucene is a high-performance, scalable, cross platform, full-featured,
-      open-source indexing and searching API. Specifically, CLucene is the guts
-      of a search engine, the hard stuff. You write the easy stuff: the UI and
-      the process of selecting and parsing your data files to pump them into
-      the search engine yourself, and any specialized queries to pull it back
-      for display or further processing.
-
-      CLucene is a port of the very popular Java Lucene text search engine API.
-    '';
-    homepage = "https://clucene.sourceforge.net";
-    platforms = lib.platforms.unix;
-    license = with lib.licenses; [
-      asl20
-      lgpl2
-    ];
-  };
-}
diff --git a/pkgs/development/libraries/clucene-core/Fix-pkgconfig-file-by-adding-clucene-shared-library.patch b/pkgs/development/libraries/clucene-core/Fix-pkgconfig-file-by-adding-clucene-shared-library.patch
deleted file mode 100644
index 80e49a8e712e..000000000000
--- a/pkgs/development/libraries/clucene-core/Fix-pkgconfig-file-by-adding-clucene-shared-library.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-From 7be4a19b76d98260cf95040a47935f854a4ba7a4 Mon Sep 17 00:00:00 2001
-From: Valentin Rusu <kde@rusu.info>
-Date: Sat, 17 Dec 2011 13:47:58 +0100
-Subject: [PATCH] Fix .pc file by adding clucene-shared library
-
----
- src/core/libclucene-core.pc.cmake |    2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
---- a/src/core/libclucene-core.pc.cmake
-+++ b/src/core/libclucene-core.pc.cmake
-@@ -6,6 +6,6 @@ includedir=${prefix}/include:${prefix}/i
- Name: libclucene
- Description: CLucene - a C++ search engine, ported from the popular Apache Lucene
- Version: @CLUCENE_VERSION_MAJOR@.@CLUCENE_VERSION_MINOR@.@CLUCENE_VERSION_REVISION@.@CLUCENE_VERSION_PATCH@
--Libs: -L${prefix}/@LIB_DESTINATION@/ -lclucene-core
-+Libs: -L${prefix}/@LIB_DESTINATION@/ -lclucene-core -lclucene-shared
- Cflags: -I${prefix}/include -I${prefix}/include/CLucene/ext
- ~
diff --git a/pkgs/development/libraries/clucene-core/Fixing_ZLIB_configuration_in_shared_CMakeLists.patch b/pkgs/development/libraries/clucene-core/Fixing_ZLIB_configuration_in_shared_CMakeLists.patch
deleted file mode 100644
index f5f44a7fa2c4..000000000000
--- a/pkgs/development/libraries/clucene-core/Fixing_ZLIB_configuration_in_shared_CMakeLists.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-From 772481ca94071ddfe65102a451926e4f9aeb4d2c Mon Sep 17 00:00:00 2001
-From: Veit Jahns <idolum@users.sourceforge.net>
-Date: Thu, 26 May 2011 13:35:28 +0200
-Subject: [PATCH] Fixing ZLIB configuration in shared's CMakeLists
-
----
- src/shared/CMakeLists.txt |    2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
---- a/src/shared/CMakeLists.txt
-+++ b/src/shared/CMakeLists.txt
-@@ -42,7 +42,7 @@ INCLUDE (CheckAtomicFunctions)
- find_package(ZLIB)
- IF ( ZLIB_FOUND )
-   SET ( EXTRA_LIBS ${EXTRA_LIBS} ${ZLIB_LIBRARY} )
--ELSEIF ( ZLIB_FOUND )
-+ELSE ( ZLIB_FOUND )
-   MESSAGE( "ZLIB not found, using local: ${clucene-ext_SOURCE_DIR}/zlib" )
-   SET(ZLIB_INCLUDE_DIR ${clucene-ext_SOURCE_DIR}/zlib )
-   SET(ZLIB_LIBRARY ${clucene-ext_BINARY_DIR})
diff --git a/pkgs/development/libraries/clucene-core/Install-contribs-lib.patch b/pkgs/development/libraries/clucene-core/Install-contribs-lib.patch
deleted file mode 100644
index 899411fe02b4..000000000000
--- a/pkgs/development/libraries/clucene-core/Install-contribs-lib.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-Description: contribs-lib is not built and installed even with config
-Author: Vitaliy Filippov
-Bug: https://sourceforge.net/tracker/index.php?func=detail&aid=3392466&group_id=80013&atid=558446
- 
----
- CMakeLists.txt                  |    2 +-
- src/contribs-lib/CMakeLists.txt |   17 +++++++++++++++++
- 2 files changed, 18 insertions(+), 1 deletion(-)
-
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -163,7 +163,7 @@ IF ( BUILD_CONTRIBS )
-   SET(BUILD_CONTRIBS_LIB 1)
- ENDIF ( BUILD_CONTRIBS )
- IF ( BUILD_CONTRIBS_LIB )
--  ADD_SUBDIRECTORY (src/contribs-lib EXCLUDE_FROM_ALL)
-+  ADD_SUBDIRECTORY (src/contribs-lib)
- ENDIF ( BUILD_CONTRIBS_LIB )
- 
- 
---- a/src/contribs-lib/CMakeLists.txt
-+++ b/src/contribs-lib/CMakeLists.txt
-@@ -106,9 +106,26 @@ add_library(clucene-contribs-lib SHARED
- )
- TARGET_LINK_LIBRARIES(clucene-contribs-lib ${clucene_contrib_extra_libs})
- 
-+#install public headers.
-+FOREACH(file ${HEADERS})
-+	get_filename_component(apath ${file} PATH)
-+	get_filename_component(aname ${file} NAME)
-+	file(RELATIVE_PATH relpath ${CMAKE_SOURCE_DIR}/src/contribs-lib ${apath})
-+	IF ( NOT aname MATCHES "^_.*" )
-+		install(FILES ${file} 
-+		        DESTINATION include/${relpath}
-+		        COMPONENT development)
-+	ENDIF ( NOT aname MATCHES "^_.*" )
-+ENDFOREACH(file)
-+
- #set properties on the libraries
- SET_TARGET_PROPERTIES(clucene-contribs-lib PROPERTIES
-     VERSION ${CLUCENE_VERSION}
-     SOVERSION ${CLUCENE_SOVERSION}
-     COMPILE_DEFINITIONS_DEBUG _DEBUG
- )
-+
-+#and install library
-+install(TARGETS clucene-contribs-lib 
-+        DESTINATION ${LIB_DESTINATION}  
-+        COMPONENT runtime )
diff --git a/pkgs/development/libraries/clucene-core/fix-darwin.patch b/pkgs/development/libraries/clucene-core/fix-darwin.patch
deleted file mode 100644
index cb47a4f3763f..000000000000
--- a/pkgs/development/libraries/clucene-core/fix-darwin.patch
+++ /dev/null
@@ -1,62 +0,0 @@
---- a/src/shared/CLucene/config/repl_tchar.h
-+++ b/src/shared/CLucene/config/repl_tchar.h
-@@ -28,26 +28,26 @@
-         #define _istdigit iswdigit //* digit char check
-         #define _totlower towlower //* convert char to lower case
-         #define _totupper towupper //* convert char to lower case
--        #define _tcslwr wcslwr //* convert string to lower case
-+        #define _tcslwr std::wcslwr //* convert string to lower case
- 
-         //these are the string handling functions
-         //we may need to create wide-character/multi-byte replacements for these
--        #define _tcscpy wcscpy //copy a string to another string
--        #define _tcsncpy wcsncpy //copy a specified amount of one string to another string.
--        #define _tcscat wcscat //copy a string onto the end of the other string
--    		#define _tcsncat wcsncat
--        #define _tcschr wcschr //find location of one character
--        #define _tcsstr wcsstr //find location of a string
--        #define _tcslen wcslen //get length of a string
--        #define _tcscmp wcscmp //case sensitive compare two strings
--        #define _tcsncmp wcsncmp //case sensitive compare two strings
--        #define _tcscspn wcscspn //location of any of a set of character in a string
-+        #define _tcscpy std::wcscpy //copy a string to another string
-+        #define _tcsncpy std::wcsncpy //copy a specified amount of one string to another string.
-+        #define _tcscat std::wcscat //copy a string onto the end of the other string
-+    		#define _tcsncat std::wcsncat
-+        #define _tcschr std::wcschr //find location of one character
-+        #define _tcsstr std::wcsstr //find location of a string
-+        #define _tcslen std::wcslen //get length of a string
-+        #define _tcscmp std::wcscmp //case sensitive compare two strings
-+        #define _tcsncmp std::wcsncmp //case sensitive compare two strings
-+        #define _tcscspn std::wcscspn //location of any of a set of character in a string
- 
- 				//string compare
-         #ifdef _CL_HAVE_FUNCTION_WCSICMP
--            #define _tcsicmp wcsicmp //* case insensitive compare two string
-+            #define _tcsicmp std::wcsicmp //* case insensitive compare two string
-         #else
--            #define _tcsicmp wcscasecmp //* case insensitive compare two string
-+            #define _tcsicmp std::wcscasecmp //* case insensitive compare two string
-         #endif
- 				#if defined(_CL_HAVE_FUNCTION_WCSDUP)
- 			  	#define _tcsdup	wcsdup
-@@ -56,8 +56,8 @@
- 			  #endif
- 
-         //conversion functions
--        #define _tcstod wcstod //convert a string to a double
--        #define _tcstoi64 wcstoll //* convers a string to an 64bit bit integer
-+        #define _tcstod std::wcstod //convert a string to a double
-+        #define _tcstoi64 std::wcstoll //* convers a string to an 64bit bit integer
-         #define _itot _i64tot
-         #define _i64tot lltow //* converts a 64 bit integer to a string (with base)
-     #else //if defined(_ASCII)
-@@ -105,7 +105,7 @@
-     //some tchar headers miss these...
-     #ifndef _tcstoi64
-         #if defined(_UCS2)
--        	#define _tcstoi64 wcstoll //* convers a string to an 64bit bit integer
-+        	#define _tcstoi64 std::wcstoll //* convers a string to an 64bit bit integer
-         #else
-         	#define _tcstoi64 strtoll
-         #endif
diff --git a/pkgs/development/libraries/clucene-core/fix-missing-include-time.patch b/pkgs/development/libraries/clucene-core/fix-missing-include-time.patch
deleted file mode 100644
index 0ac26f76929a..000000000000
--- a/pkgs/development/libraries/clucene-core/fix-missing-include-time.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-From c1c2000c35ff39b09cb70fbdf66a107d3b17a674 Mon Sep 17 00:00:00 2001
-From: Stephan Bergmann <sbergman@redhat.com>
-Date: Wed, 12 Oct 2022 08:40:49 +0200
-Subject: [PATCH] Fix missing #include <time.h>
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-At least on recent Fedora 37 beta, building now failed with
-
-> CLucene/document/DateTools.cpp:26:19: error: ‘gmtime’ was not declared in this scope
->    26 |         tm *ptm = gmtime(&secs);
->       |                   ^~~~~~
-
-etc.
-
-As it turns out, after 22f9d40320e3deeaa8d6aaa7a770077c20a21dae "git-svn-id:
-https://clucene.svn.sourceforge.net/svnroot/clucene/branches/lucene2_3_2@2672
-20ef185c-fe11-0410-a618-ba9304b01011" on 2008-06-26 had commented out
-_CL_TIME_WITH_SYS_TIME in clucene-config.h.cmake as "not actually used for
-anything", then cceccfb52917b5f4da447f1cf20c135952d41442 "Presenting DateTools
-and deprecating DateField. DateTools still requires some testing and its own
-unit testing" on 2008-06-29 had introduced this use of it (into then
-src/CLucene/document/DateTools.H).  And apparently most build environments have
-silently been happy ever since when the dead leading check for
-_CL_TIME_WITH_SYS_TIME didn't include both <sys/time.h> and <time.h>, but the
-following check for _CL_HAVE_SYS_TIME_H only included <sys/time.h> but not
-<time.h>.
----
- src/shared/CLucene/clucene-config.h.cmake | 3 +--
- 1 file changed, 1 insertion(+), 2 deletions(-)
-
-diff --git a/src/shared/CLucene/clucene-config.h.cmake b/src/shared/CLucene/clucene-config.h.cmake
-index bd8683a5..6fe0f92b 100644
---- a/src/shared/CLucene/clucene-config.h.cmake
-+++ b/src/shared/CLucene/clucene-config.h.cmake
-@@ -100,8 +100,7 @@ ${SYMBOL__T}
- //#cmakedefine _CL_STAT_MACROS_BROKEN
- 
- /* Define to 1 if you can safely include both <sys/time.h> and <time.h>. */
--//not actually used for anything...
--//#cmakedefine _CL_TIME_WITH_SYS_TIME  1 
-+#cmakedefine _CL_TIME_WITH_SYS_TIME  1 
- 
- /* Define that we will be using -fvisibility=hidden, and 
-  * make public classes visible using __attribute__ ((visibility("default")))
--- 
-2.37.3
-
diff --git a/pkgs/development/libraries/clucene-core/pthread-include.patch b/pkgs/development/libraries/clucene-core/pthread-include.patch
deleted file mode 100644
index 73a168c132f4..000000000000
--- a/pkgs/development/libraries/clucene-core/pthread-include.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/src/shared/CLucene/LuceneThreads.h
-+++ b/src/shared/CLucene/LuceneThreads.h
-@@ -7,6 +7,9 @@
- #ifndef _LuceneThreads_h
- #define  _LuceneThreads_h
-
-+#if defined(_CL_HAVE_PTHREAD)
-+	#include <pthread.h>
-+#endif
-
- CL_NS_DEF(util)
- class CLuceneThreadIdCompare;
-
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c9074c59caf8..4e4ae3a8c880 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -465,6 +465,8 @@ mapAliases {
   clima = throw "'clima' has been removed, as it has been unmaintained upstream since December 2024, use glow instead"; # Added 2026-01-01
   clipbuzz = throw "clipbuzz has been removed, as it does not build with supported Zig versions"; # Added 2025-08-09
   cloudlogoffline = throw "cloudlogoffline has been removed"; # Added 2025-05-18
+  clucene_core = warnAlias "'clucene_core' has been renamed to 'clucene-core'" clucene-core; # Added 2026-01-12
+  clucene_core_2 = warnAlias "'clucene_core_2' has been renamed to 'clucene-core_2'" clucene-core_2; # Added 2026-01-12
   cockroachdb-bin = throw "'cockroachdb-bin' has been renamed to/replaced by 'cockroachdb'"; # Converted to throw 2025-10-27
   code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-gtk = throw "'code-browser-gtk' has been removed, as it was broken since 22.11"; # Added 2025-08-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f527f092abb..d634d335cf54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6659,9 +6659,7 @@ with pkgs;
     ]
   );
 
-  clucene_core_2 = callPackage ../development/libraries/clucene-core/2.x.nix { };
-
-  clucene_core = clucene_core_2;
+  clucene-core = clucene-core_2;
 
   codecserver = callPackage ../applications/audio/codecserver {
     protobuf = protobuf_21;
