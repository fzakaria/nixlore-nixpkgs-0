From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] cmake: undo more `fixCmakeFiles` Darwin changes
Date: Thu, 11 Sep 2025 19:52:22 +0000
Message-ID: <442167.patch.c0b6a6aa8ce7@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/c0b6a6aa8ce7de7145ed102304fcbc9a71bca3c5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are as incorrect as the earlier ones, but were not previously
being reverted.
---
 .../cm/cmake/remove-impure-search-paths.patch | 61 +------------------
 1 file changed, 2 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
index cb304579e469..a70a83f6e382 100644
--- a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
+++ b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
@@ -1,16 +1,3 @@
-diff --git a/Modules/CMakeDetermineCompilerId.cmake b/Modules/CMakeDetermineCompilerId.cmake
-index 2b7d797920..0ad8cf3d06 100644
---- a/Modules/CMakeDetermineCompilerId.cmake
-+++ b/Modules/CMakeDetermineCompilerId.cmake
-@@ -275,7 +275,7 @@
-       RESULT_VARIABLE apple_sdk_res
-     )
-     string(JOIN "\" \"" apple_sdk_cmd ${apple_sdk_cmd})
--    if(apple_sdk_res EQUAL 0 AND apple_sdk_out MATCHES [["([^"]*)/usr/include/AvailabilityMacros\.h"]])
-+    if(apple_sdk_res EQUAL 0 AND apple_sdk_out MATCHES [["([^"]*)/var/empty/include/AvailabilityMacros\.h"]])
-       if(CMAKE_MATCH_1)
-         set(CMAKE_${lang}_COMPILER_APPLE_SYSROOT "${CMAKE_MATCH_1}")
-       else()
 diff --git a/Modules/CMakeDetermineJavaCompiler.cmake b/Modules/CMakeDetermineJavaCompiler.cmake
 index b20a255621..926bc5d710 100644
 --- a/Modules/CMakeDetermineJavaCompiler.cmake
@@ -1583,42 +1570,10 @@ index cf5e732833..fb12faa7ec 100644
 -  /usr/lib/w32api
 +  /var/empty/lib/w32api
    )
-diff --git a/Modules/Platform/Darwin-Initialize.cmake b/Modules/Platform/Darwin-Initialize.cmake
-index 7c4f123a1d..357f76fbd9 100644
---- a/Modules/Platform/Darwin-Initialize.cmake
-+++ b/Modules/Platform/Darwin-Initialize.cmake
-@@ -106,7 +106,7 @@
- 
- function(_apple_resolve_supported_archs_for_sdk_from_system_lib sdk_path ret ret_failed)
-   # Detect the supported SDK architectures by inspecting the main libSystem library.
--  set(common_lib_prefix "${sdk_path}/usr/lib/libSystem")
-+  set(common_lib_prefix "${sdk_path}/var/empty/lib/libSystem")
-   set(system_lib_dylib_path "${common_lib_prefix}.dylib")
-   set(system_lib_tbd_path "${common_lib_prefix}.tbd")
- 
-@@ -293,6 +293,6 @@
-     # Without -isysroot, some compiler drivers implicitly pass -L/usr/local/lib
-     # to the linker.  Since the macOS dynamic loader does not search it by
-     # default, it is not a fully-implemented implicit link directory.
--    /usr/local/lib
-+    /var/empty/local/lib
-   )
- endif()
 diff --git a/Modules/Platform/Darwin.cmake b/Modules/Platform/Darwin.cmake
-index 42c6b35424..dd24ee7fa3 100644
+index 42c6b35424..93fa1fbe74 100644
 --- a/Modules/Platform/Darwin.cmake
 +++ b/Modules/Platform/Darwin.cmake
-@@ -193,8 +193,8 @@
-   if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/lib)
-     list(INSERT CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES 0 ${_CMAKE_OSX_SYSROOT_PATH}/usr/lib)
-   endif()
--  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/local/lib)
--    list(INSERT CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES 0 ${_CMAKE_OSX_SYSROOT_PATH}/usr/local/lib)
-+  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/local/lib)
-+    list(INSERT CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES 0 ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/local/lib)
-   endif()
- endif()
- if (OSX_DEVELOPER_ROOT AND EXISTS "${OSX_DEVELOPER_ROOT}/Library/Frameworks")
 @@ -260,11 +260,11 @@
      list(PREPEND CMAKE_SYSTEM_PREFIX_PATH "${_cmake_homebrew_prefix}")
    elseif(CMAKE_SYSTEM_PROCESSOR STREQUAL "arm64")
@@ -1633,19 +1588,7 @@ index 42c6b35424..dd24ee7fa3 100644
        )
    endif()
    unset(_cmake_homebrew_prefix)
-@@ -278,14 +278,14 @@
-       list(APPEND _CMAKE_${lang}_IMPLICIT_INCLUDE_DIRECTORIES_INIT ${_CMAKE_OSX_SYSROOT_PATH}/usr/include)
-     endforeach()
-   endif()
--  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/local/include)
--    list(INSERT CMAKE_SYSTEM_PREFIX_PATH 0 ${_CMAKE_OSX_SYSROOT_PATH}/usr/local)
-+  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/local/include)
-+    list(INSERT CMAKE_SYSTEM_PREFIX_PATH 0 ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/local)
-     foreach(lang C CXX OBJC OBJCXX Swift)
--      list(APPEND _CMAKE_${lang}_IMPLICIT_INCLUDE_DIRECTORIES_INIT ${_CMAKE_OSX_SYSROOT_PATH}/usr/local/include)
-+      list(APPEND _CMAKE_${lang}_IMPLICIT_INCLUDE_DIRECTORIES_INIT ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/local/include)
-     endforeach()
-   endif()
+@@ -287,5 +287,5 @@
  endif()
  list(APPEND CMAKE_SYSTEM_PREFIX_PATH
    /sw        # Fink
