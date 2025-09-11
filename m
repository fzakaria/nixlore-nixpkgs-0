From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/22] cmake: undo `fixCmakeFiles` Darwin changes from `postFixup`
Date: Thu, 11 Sep 2025 19:52:10 +0000
Message-ID: <442167.patch.8d564f1ae4f2@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/8d564f1ae4f2d7791d0c154476f774ae07bf4628
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix             |  8 ------
 .../cm/cmake/remove-impure-search-paths.patch | 25 +++++--------------
 2 files changed, 6 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 395ceaac778d..7e3b689f4567 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -185,14 +185,6 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i 's|bin/cmake|${buildPackages.cmakeMinimal}/bin/cmake|g' Makefile
   '';
 
-  # Undo some of `fixCmakeFiles` for Darwin to make sure that checks for libraries in the SDK find them
-  # (e.g., `find_library(MATH_LIBRARY m)` should find `$SDKROOT/usr/lib/libm.tbd`).
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace "$out/share/cmake-${lib.versions.majorMinor finalAttrs.version}/Modules/Platform/Darwin.cmake" \
-       --replace-fail '/var/empty/include' '/usr/include' \
-       --replace-fail '/var/empty/lib' '/usr/lib'
-  '';
-
   dontUseCmakeConfigure = true;
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
index f67166281e95..fddde4f45a4c 100644
--- a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
+++ b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
@@ -3009,17 +3009,12 @@ index 7c4f123a1d..9ef4433620 100644
    )
  endif()
 diff --git a/Modules/Platform/Darwin.cmake b/Modules/Platform/Darwin.cmake
-index 42c6b35424..d873b4bb48 100644
+index 42c6b35424..dd24ee7fa3 100644
 --- a/Modules/Platform/Darwin.cmake
 +++ b/Modules/Platform/Darwin.cmake
-@@ -190,11 +190,11 @@
-     endif()
-   endforeach()
- 
--  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/lib)
--    list(INSERT CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES 0 ${_CMAKE_OSX_SYSROOT_PATH}/usr/lib)
-+  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/lib)
-+    list(INSERT CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES 0 ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/lib)
+@@ -193,8 +193,8 @@
+   if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/lib)
+     list(INSERT CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES 0 ${_CMAKE_OSX_SYSROOT_PATH}/usr/lib)
    endif()
 -  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/local/lib)
 -    list(INSERT CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES 0 ${_CMAKE_OSX_SYSROOT_PATH}/usr/local/lib)
@@ -3042,16 +3037,8 @@ index 42c6b35424..d873b4bb48 100644
        )
    endif()
    unset(_cmake_homebrew_prefix)
-@@ -272,20 +272,20 @@
- endif()
- 
- if(_CMAKE_OSX_SYSROOT_PATH)
--  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/include)
-+  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/include)
-     list(INSERT CMAKE_SYSTEM_PREFIX_PATH 0 ${_CMAKE_OSX_SYSROOT_PATH}/usr)
-     foreach(lang C CXX OBJC OBJCXX Swift)
--      list(APPEND _CMAKE_${lang}_IMPLICIT_INCLUDE_DIRECTORIES_INIT ${_CMAKE_OSX_SYSROOT_PATH}/usr/include)
-+      list(APPEND _CMAKE_${lang}_IMPLICIT_INCLUDE_DIRECTORIES_INIT ${_CMAKE_OSX_SYSROOT_PATH}/var/empty/include)
+@@ -278,14 +278,14 @@
+       list(APPEND _CMAKE_${lang}_IMPLICIT_INCLUDE_DIRECTORIES_INIT ${_CMAKE_OSX_SYSROOT_PATH}/usr/include)
      endforeach()
    endif()
 -  if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/local/include)
