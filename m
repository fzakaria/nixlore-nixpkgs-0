From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake: 4.4.2 -> 4.4.3
Date: Sat, 05 Sep 2026 19:14:18 +0000
Message-ID: <560301.patch.39632953ba16@nixpkgs.nixlore.dev>
In-Reply-To: <560301@nixpkgs.nixlore.dev>
References: <560301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560301/commits/39632953ba1618678280b7aa498a07c8cd80acc7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://cmake.org/cmake/help/v4.4/release/4.4.html
Diff: https://github.com/Kitware/CMake/compare/v4.4.2...v4.4.3
---
 .../cm/cmake/add-nixpkgs-libc-paths.patch     |   4 +-
 .../cm/cmake/darwin-binary-paths.patch        |  22 +-
 .../cm/cmake/darwin-bsd-binary-paths.patch    |  20 +-
 .../cm/cmake/nixpkgs-cmake-prefix-path.patch  |   8 +-
 pkgs/by-name/cm/cmake/package.nix             |   4 +-
 .../cm/cmake/remove-impure-search-paths.patch | 374 +++++++++---------
 6 files changed, 222 insertions(+), 210 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/add-nixpkgs-libc-paths.patch b/pkgs/by-name/cm/cmake/add-nixpkgs-libc-paths.patch
index 3a1cbf0e11ac..00dda8b8038a 100644
--- a/pkgs/by-name/cm/cmake/add-nixpkgs-libc-paths.patch
+++ b/pkgs/by-name/cm/cmake/add-nixpkgs-libc-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/Modules/Platform/UnixPaths.cmake b/Modules/Platform/UnixPaths.cmake
-index e95da44ea4..bdf4155232 100644
+index 9aa659e4fd..ba9974c316 100644
 --- a/Modules/Platform/UnixPaths.cmake
 +++ b/Modules/Platform/UnixPaths.cmake
-@@ -71,28 +71,38 @@
+@@ -81,28 +81,38 @@ list(APPEND CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES
    /lib /lib32 /lib64 /usr/lib /usr/lib32 /usr/lib64
    )
  
diff --git a/pkgs/by-name/cm/cmake/darwin-binary-paths.patch b/pkgs/by-name/cm/cmake/darwin-binary-paths.patch
index af9d5af2cfe1..cea6c95ed169 100644
--- a/pkgs/by-name/cm/cmake/darwin-binary-paths.patch
+++ b/pkgs/by-name/cm/cmake/darwin-binary-paths.patch
@@ -1,21 +1,21 @@
 diff --git a/Modules/Platform/Darwin-Initialize.cmake b/Modules/Platform/Darwin-Initialize.cmake
-index 196ab18b0b..31dd4346b1 100644
+index c9c88b36f5..0b1fda27d7 100644
 --- a/Modules/Platform/Darwin-Initialize.cmake
 +++ b/Modules/Platform/Darwin-Initialize.cmake
-@@ -16,7 +16,7 @@
- endif()
+@@ -290,7 +290,7 @@ endif()
+ # CMAKE_OSX_DEPLOYMENT_TARGET
  
  if(NOT CMAKE_CROSSCOMPILING)
 -  execute_process(COMMAND sw_vers -productVersion
 +  execute_process(COMMAND @sw_vers@ -productVersion
      OUTPUT_VARIABLE _CMAKE_HOST_OSX_VERSION
-     OUTPUT_STRIP_TRAILING_WHITESPACE)
- endif()
+     OUTPUT_STRIP_TRAILING_WHITESPACE
+     RESULT_VARIABLE _result)
 diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
-index c65587edbe..0a7cc380c3 100644
+index 743c224437..173ceb0a64 100644
 --- a/Source/kwsys/SystemInformation.cxx
 +++ b/Source/kwsys/SystemInformation.cxx
-@@ -3833,7 +3833,7 @@
+@@ -3835,7 +3835,7 @@ long long SystemInformationImplementation::GetHostMemoryUsed()
    }
    char const* names[3] = { "Pages wired down:", "Pages active:", nullptr };
    long long values[2] = { 0 };
@@ -24,7 +24,7 @@ index c65587edbe..0a7cc380c3 100644
    if (ierr) {
      return -1;
    }
-@@ -5586,7 +5586,7 @@
+@@ -5506,7 +5506,7 @@ int SystemInformationImplementation::CallSwVers(char const* arg,
  {
  #ifdef __APPLE__
    std::vector<char const*> args;
@@ -34,10 +34,10 @@ index c65587edbe..0a7cc380c3 100644
    args.push_back(nullptr);
    ver = this->RunProcess(args);
 diff --git a/Tests/CMakeLists.txt b/Tests/CMakeLists.txt
-index 15a1e2c0c3..33bb304cf7 100644
+index 8020d96833..d32e6a6693 100644
 --- a/Tests/CMakeLists.txt
 +++ b/Tests/CMakeLists.txt
-@@ -1958,7 +1958,7 @@
+@@ -1977,7 +1977,7 @@ if(BUILD_TESTING)
    if(CMake_TEST_XCODE_VERSION AND NOT CMake_TEST_XCODE_VERSION VERSION_LESS 5)
      if(NOT CMake_TEST_XCTest_DEPLOYMENT_TARGET)
        execute_process(
@@ -45,4 +45,4 @@ index 15a1e2c0c3..33bb304cf7 100644
 +        COMMAND @sw_vers@ -productVersion
          OUTPUT_VARIABLE OSX_VERSION
          OUTPUT_STRIP_TRAILING_WHITESPACE
-         )
+         RESULT_VARIABLE _sw_vers_result
diff --git a/pkgs/by-name/cm/cmake/darwin-bsd-binary-paths.patch b/pkgs/by-name/cm/cmake/darwin-bsd-binary-paths.patch
index 8fe699ac2953..4c23425eb79d 100644
--- a/pkgs/by-name/cm/cmake/darwin-bsd-binary-paths.patch
+++ b/pkgs/by-name/cm/cmake/darwin-bsd-binary-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/Modules/CMakeDetermineSystem.cmake b/Modules/CMakeDetermineSystem.cmake
-index dc26258eac..dd8d30e3d9 100644
+index c70fea184d..10b18675b0 100644
 --- a/Modules/CMakeDetermineSystem.cmake
 +++ b/Modules/CMakeDetermineSystem.cmake
-@@ -68,7 +68,7 @@
+@@ -74,7 +74,7 @@ if(CMAKE_HOST_UNIX)
        endif()
        if(_CMAKE_APPLE_SILICON_PROCESSOR)
          if(";${_CMAKE_APPLE_SILICON_PROCESSOR};" MATCHES "^;(arm64|x86_64);$")
@@ -12,10 +12,10 @@ index dc26258eac..dd8d30e3d9 100644
              ERROR_VARIABLE _sysctl_stderr
              RESULT_VARIABLE _sysctl_result
 diff --git a/Modules/Platform/Darwin-Initialize.cmake b/Modules/Platform/Darwin-Initialize.cmake
-index 31dd4346b1..7c4f123a1d 100644
+index 0b1fda27d7..f5491ef048 100644
 --- a/Modules/Platform/Darwin-Initialize.cmake
 +++ b/Modules/Platform/Darwin-Initialize.cmake
-@@ -28,7 +28,7 @@
+@@ -22,7 +22,7 @@ set(CMAKE_OSX_ARCHITECTURES "$ENV{CMAKE_OSX_ARCHITECTURES}" CACHE STRING
  if(NOT CMAKE_CROSSCOMPILING AND
     CMAKE_SYSTEM_NAME STREQUAL "Darwin" AND
     CMAKE_HOST_SYSTEM_PROCESSOR MATCHES "^(arm64|x86_64)$")
@@ -25,10 +25,10 @@ index 31dd4346b1..7c4f123a1d 100644
      ERROR_VARIABLE _sysctl_stderr
      RESULT_VARIABLE _sysctl_result
 diff --git a/Modules/ProcessorCount.cmake b/Modules/ProcessorCount.cmake
-index 260b6631c0..ffb8fcd8d2 100644
+index b8fa1fabc0..7c3112b817 100644
 --- a/Modules/ProcessorCount.cmake
 +++ b/Modules/ProcessorCount.cmake
-@@ -87,8 +87,7 @@
+@@ -87,8 +87,7 @@ function(ProcessorCount var)
  
    if(NOT count)
      # Mac, FreeBSD, OpenBSD (systems with sysctl):
@@ -52,10 +52,10 @@ index 8c22b4e43a..6d9ccef5e7 100644
  #elif defined(__sun) && (defined(__SVR4) || defined(__svr4__)) /* Solaris */
  #  define KWSYSPE_PS_COMMAND "ps -e -o pid,ppid"
 diff --git a/Source/kwsys/SystemInformation.cxx b/Source/kwsys/SystemInformation.cxx
-index 0a7cc380c3..9923dc4ab9 100644
+index 173ceb0a64..7bddddf955 100644
 --- a/Source/kwsys/SystemInformation.cxx
 +++ b/Source/kwsys/SystemInformation.cxx
-@@ -3876,7 +3876,7 @@
+@@ -3878,7 +3878,7 @@ long long SystemInformationImplementation::GetProcMemoryUsed()
    long long memUsed = 0;
    pid_t pid = getpid();
    std::ostringstream oss;
@@ -65,10 +65,10 @@ index 0a7cc380c3..9923dc4ab9 100644
    if (!file) {
      return -1;
 diff --git a/Tests/CMakeLists.txt b/Tests/CMakeLists.txt
-index 33bb304cf7..7dbda40a81 100644
+index d32e6a6693..683e27ece7 100644
 --- a/Tests/CMakeLists.txt
 +++ b/Tests/CMakeLists.txt
-@@ -216,7 +216,7 @@
+@@ -249,7 +249,7 @@ if(BUILD_TESTING)
    endif()
  
    if(CMAKE_SYSTEM_NAME STREQUAL "Darwin" AND NOT DEFINED CMake_TEST_APPLE_SILICON)
diff --git a/pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch b/pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch
index 8a572fc08320..896e3aeffe57 100644
--- a/pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch
+++ b/pkgs/by-name/cm/cmake/nixpkgs-cmake-prefix-path.patch
@@ -1,8 +1,8 @@
 diff --git a/Source/cmFindBase.cxx b/Source/cmFindBase.cxx
-index b8d4765692..902c1e5290 100644
+index e9e8dfd4b9..d115cd1897 100644
 --- a/Source/cmFindBase.cxx
 +++ b/Source/cmFindBase.cxx
-@@ -312,6 +312,11 @@ void cmFindBase::FillCMakeEnvironmentPath()
+@@ -308,6 +308,11 @@ void cmFindBase::FillCMakeEnvironmentPath()
    // Add CMAKE_*_PATH environment variables
    std::string var = cmStrCat("CMAKE_", this->CMakePathName, "_PATH");
    paths.AddEnvPrefixPath("CMAKE_PREFIX_PATH");
@@ -15,10 +15,10 @@ index b8d4765692..902c1e5290 100644
  
    if (this->CMakePathName == "PROGRAM") {
 diff --git a/Source/cmFindPackageCommand.cxx b/Source/cmFindPackageCommand.cxx
-index 6201894fd1..9533862a2b 100644
+index 2f2c5c6662..4594afd0e7 100644
 --- a/Source/cmFindPackageCommand.cxx
 +++ b/Source/cmFindPackageCommand.cxx
-@@ -2467,6 +2467,7 @@ void cmFindPackageCommand::FillPrefixesCMakeEnvironment()
+@@ -2520,6 +2520,7 @@ void cmFindPackageCommand::FillPrefixesCMakeEnvironment()
  
    // And now the general CMake environment variables
    paths.AddEnvPath("CMAKE_PREFIX_PATH");
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index 94a68528777c..8d5908b8f5b8 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -52,11 +52,11 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString isMinimalBuild "-minimal"
     + lib.optionalString cursesUI "-cursesUI"
     + lib.optionalString qt5UI "-qt5UI";
-  version = "4.4.2";
+  version = "4.4.3";
 
   src = fetchurl {
     url = "https://cmake.org/files/v${lib.versions.majorMinor finalAttrs.version}/cmake-${finalAttrs.version}.tar.gz";
-    hash = "sha256-HbnmHmC24IdMhjhjQLkQOC88XnW5+/tE0SIGMSmieJ0=";
+    hash = "sha256-xGQAYYtPHytDUH8k+yLzroMMNBbPI7d24W4dQTqokvA=";
   };
 
   patches = [
diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
index 0e396847f7c6..89d12e93aab1 100644
--- a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
+++ b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
@@ -1,8 +1,8 @@
 diff --git a/Modules/CMakeDetermineJavaCompiler.cmake b/Modules/CMakeDetermineJavaCompiler.cmake
-index b20a255621..bc67fdf4aa 100644
+index f66402e304..175b2235d2 100644
 --- a/Modules/CMakeDetermineJavaCompiler.cmake
 +++ b/Modules/CMakeDetermineJavaCompiler.cmake
-@@ -42,19 +42,6 @@
+@@ -42,19 +42,6 @@ if(NOT CMAKE_Java_COMPILER)
      "[HKEY_LOCAL_MACHINE\\SOFTWARE\\JavaSoft\\Java Development Kit\\1.4;JavaHome]/bin"
      "[HKEY_LOCAL_MACHINE\\SOFTWARE\\JavaSoft\\Java Development Kit\\1.3;JavaHome]/bin"
      $ENV{JAVA_HOME}/bin
@@ -23,7 +23,7 @@ index b20a255621..bc67fdf4aa 100644
    # if no compiler has been specified yet, then look for one
    if(CMAKE_Java_COMPILER_INIT)
 diff --git a/Modules/CMakeDetermineSystem.cmake b/Modules/CMakeDetermineSystem.cmake
-index dd8d30e3d9..d500364ba5 100644
+index 10b18675b0..3f9b62f02f 100644
 --- a/Modules/CMakeDetermineSystem.cmake
 +++ b/Modules/CMakeDetermineSystem.cmake
 @@ -9,7 +9,7 @@
@@ -39,7 +39,7 @@ diff --git a/Modules/CMakeFindFrameworks.cmake b/Modules/CMakeFindFrameworks.cma
 index 87ad38b46b..95f226be40 100644
 --- a/Modules/CMakeFindFrameworks.cmake
 +++ b/Modules/CMakeFindFrameworks.cmake
-@@ -39,22 +39,10 @@
+@@ -39,22 +39,10 @@ if(NOT CMAKE_FIND_FRAMEWORKS_INCLUDED)
    macro(CMAKE_FIND_FRAMEWORKS fwk)
      set(${fwk}_FRAMEWORKS)
      if(APPLE)
@@ -63,7 +63,7 @@ index 87ad38b46b..95f226be40 100644
  
        # For backwards compatibility reasons,
 diff --git a/Modules/CMakeFindJavaCommon.cmake b/Modules/CMakeFindJavaCommon.cmake
-index 95ca9b57b6..616295e031 100644
+index f3e34936b4..cc4514c1e9 100644
 --- a/Modules/CMakeFindJavaCommon.cmake
 +++ b/Modules/CMakeFindJavaCommon.cmake
 @@ -15,21 +15,6 @@ else()
@@ -89,10 +89,10 @@ index 95ca9b57b6..616295e031 100644
    unset(_ENV_JAVA_HOME)
  endif()
 diff --git a/Modules/CMakeFindPackageMode.cmake b/Modules/CMakeFindPackageMode.cmake
-index 6e2762cf41..f88cf2f7c1 100644
+index 62e33e047f..c5253b9f66 100644
 --- a/Modules/CMakeFindPackageMode.cmake
 +++ b/Modules/CMakeFindPackageMode.cmake
-@@ -64,7 +64,7 @@
+@@ -64,7 +64,7 @@ if(UNIX)
    # from the outside
    if(NOT CMAKE_SIZEOF_VOID_P)
      set(CMAKE_SIZEOF_VOID_P 4)
@@ -101,7 +101,7 @@ index 6e2762cf41..f88cf2f7c1 100644
        set(CMAKE_SIZEOF_VOID_P 8)
      else()
        # use the file utility to check whether itself is 64 bit:
-@@ -79,22 +79,6 @@
+@@ -81,22 +81,6 @@ if(UNIX)
      endif()
    endif()
  
@@ -145,10 +145,10 @@ index fc0ec313b8..46d8418d2c 100644
  
  if(CMAKE_SUBLIMETEXT_EXECUTABLE)
 diff --git a/Modules/CPackIFW.cmake b/Modules/CPackIFW.cmake
-index 2a2f478fd7..f22281bdca 100644
+index 03427823e4..aa6f062581 100644
 --- a/Modules/CPackIFW.cmake
 +++ b/Modules/CPackIFW.cmake
-@@ -426,7 +426,7 @@
+@@ -432,7 +432,7 @@ if(WIN32)
  else()
    list(APPEND _CPACK_IFW_PATHS
      "$ENV{HOME}/Qt"
@@ -183,10 +183,10 @@ index 9f986a78e7..5a6a9758ea 100644
      list(GET _ACML_ROOT 0 _ACML_ROOT)
      list(GET _ACML_GPU_ROOT 0 _ACML_GPU_ROOT)
 diff --git a/Modules/FindCUDA.cmake b/Modules/FindCUDA.cmake
-index bceb615ca0..2350b15655 100644
+index 96b16598ab..0827dbbd73 100644
 --- a/Modules/FindCUDA.cmake
 +++ b/Modules/FindCUDA.cmake
-@@ -854,7 +854,6 @@
+@@ -852,7 +852,6 @@ if(NOT CUDA_TOOLKIT_ROOT_DIR AND NOT CMAKE_CROSSCOMPILING)
    # Now search default paths
    find_program(CUDA_TOOLKIT_ROOT_DIR_NVCC
      NAMES nvcc nvcc.exe
@@ -194,7 +194,7 @@ index bceb615ca0..2350b15655 100644
      PATH_SUFFIXES cuda/bin
      DOC "Toolkit location."
      )
-@@ -1014,7 +1013,6 @@
+@@ -1012,7 +1011,6 @@ macro(cuda_find_library_local_first_with_path_ext _var _names _doc _path_ext )
      # Search default search paths, after we search our own set of paths.
      find_library(${_var}
        NAMES ${_names}
@@ -202,7 +202,7 @@ index bceb615ca0..2350b15655 100644
        DOC ${_doc}
        )
    endif()
-@@ -1114,11 +1112,6 @@
+@@ -1112,11 +1110,6 @@ elseif(CUDA_USE_STATIC_CUDA_RUNTIME AND CUDA_cudart_static_LIBRARY)
    if (CUDA_rt_LIBRARY)
      list(APPEND CUDA_LIBRARIES ${CUDA_rt_LIBRARY})
    endif()
@@ -214,7 +214,7 @@ index bceb615ca0..2350b15655 100644
  else()
    list(APPEND CUDA_LIBRARIES ${CUDA_CUDART_LIBRARY})
  endif()
-@@ -1223,8 +1216,6 @@
+@@ -1221,8 +1214,6 @@ find_path(CUDA_SDK_ROOT_DIR common/inc/cutil.h
    "$ENV{NVSDKCOMPUTE_ROOT}/C"
    ENV NVSDKCUDA_ROOT
    "[HKEY_LOCAL_MACHINE\\SOFTWARE\\NVIDIA Corporation\\Installed Products\\NVIDIA SDK 10\\Compute;InstallDir]"
@@ -223,7 +223,7 @@ index bceb615ca0..2350b15655 100644
    )
  
  # Keep the CUDA_SDK_ROOT_DIR first in order to be able to override the
-@@ -1236,7 +1227,6 @@
+@@ -1234,7 +1225,6 @@ set(CUDA_SDK_SEARCH_PATH
    "${CUDA_TOOLKIT_ROOT_DIR}/NV_CUDA_SDK"
    "$ENV{HOME}/NVIDIA_CUDA_SDK"
    "$ENV{HOME}/NVIDIA_CUDA_SDK_MACOSX"
@@ -232,10 +232,10 @@ index bceb615ca0..2350b15655 100644
  
  # Example of how to find an include file from the CUDA_SDK_ROOT_DIR
 diff --git a/Modules/FindCUDAToolkit.cmake b/Modules/FindCUDAToolkit.cmake
-index df36f9a19b..825d1e7386 100644
+index 20ca4a47a2..4827c8b8d7 100644
 --- a/Modules/FindCUDAToolkit.cmake
 +++ b/Modules/FindCUDAToolkit.cmake
-@@ -830,18 +830,9 @@ else()
+@@ -861,18 +861,9 @@ else()
      # We will also search the default symlink location /usr/local/cuda first since
      # if CUDAToolkit_ROOT is not specified, it is assumed that the symlinked
      # directory is the desired location.
@@ -255,7 +255,7 @@ index df36f9a19b..825d1e7386 100644
      # Iterate the glob results and create a descending list.
      set(versions)
      foreach(p ${possible_paths})
-@@ -857,14 +848,6 @@ else()
+@@ -888,14 +879,6 @@ else()
  
      # With a descending list of versions, populate possible paths to search.
      set(search_paths)
@@ -270,7 +270,7 @@ index df36f9a19b..825d1e7386 100644
  
      # Now search for the toolkit again using the platform default search paths.
      _CUDAToolkit_find_root_dir(SEARCH_PATHS "${search_paths}" FIND_FLAGS PATH_SUFFIXES bin)
-@@ -889,12 +872,6 @@ else()
+@@ -920,12 +903,6 @@ else()
        elseif(CUDAToolkit_ROOT_DIR AND EXISTS "${CUDAToolkit_ROOT_DIR}/${vf}")
          set(${result_variable} "${CUDAToolkit_ROOT_DIR}/${vf}" PARENT_SCOPE)
          break()
@@ -284,10 +284,10 @@ index df36f9a19b..825d1e7386 100644
      endforeach()
    endfunction()
 diff --git a/Modules/FindCoin3D.cmake b/Modules/FindCoin3D.cmake
-index 1d89c604e0..5b70e71a87 100644
+index 07cbb69e26..f54b31f204 100644
 --- a/Modules/FindCoin3D.cmake
 +++ b/Modules/FindCoin3D.cmake
-@@ -76,10 +76,8 @@
+@@ -106,10 +106,8 @@ if (WIN32)
  else ()
    if(APPLE)
      find_path(COIN3D_INCLUDE_DIRS Inventor/So.h
@@ -299,10 +299,10 @@ index 1d89c604e0..5b70e71a87 100644
      set(COIN3D_LIBRARIES "-framework Coin3d" CACHE STRING "Coin3D library for OSX")
    else()
 diff --git a/Modules/FindCurses.cmake b/Modules/FindCurses.cmake
-index 64600c6c64..de6af241a1 100644
+index c93cb8651a..edaf83b2ec 100644
 --- a/Modules/FindCurses.cmake
 +++ b/Modules/FindCurses.cmake
-@@ -136,15 +136,7 @@
+@@ -147,15 +147,7 @@ endif()
  # message.  Cygwin is an ncurses package, so force ncurses on
  # cygwin if the curses.h is missing
  if(CURSES_NCURSES_LIBRARY AND CYGWIN)
@@ -320,10 +320,10 @@ index 64600c6c64..de6af241a1 100644
  
  
 diff --git a/Modules/FindDCMTK.cmake b/Modules/FindDCMTK.cmake
-index 4e0ff47f52..6db26cb855 100644
+index 181142c4bb..1bff8ec1b5 100644
 --- a/Modules/FindDCMTK.cmake
 +++ b/Modules/FindDCMTK.cmake
-@@ -88,14 +88,7 @@
+@@ -158,14 +158,7 @@ files instead:
  
  set(_dcmtk_dir_description "The directory of DCMTK build or install tree.")
  
@@ -340,10 +340,10 @@ index 4e0ff47f52..6db26cb855 100644
  set(_SAVED_DCMTK_DIR ${DCMTK_DIR})
  
 diff --git a/Modules/FindDart.cmake b/Modules/FindDart.cmake
-index 96cce45590..245dffaf21 100644
+index 6d4b9a3e72..a23e33c1c5 100644
 --- a/Modules/FindDart.cmake
 +++ b/Modules/FindDart.cmake
-@@ -24,7 +24,6 @@
+@@ -46,7 +46,6 @@ find_path(DART_ROOT README.INSTALL
        ENV DART_ROOT
      PATHS
        ${PROJECT_SOURCE_DIR}
@@ -352,10 +352,10 @@ index 96cce45590..245dffaf21 100644
        "C:/Program Files"
        ${PROJECT_SOURCE_DIR}/..
 diff --git a/Modules/FindDoxygen.cmake b/Modules/FindDoxygen.cmake
-index 2d430994e8..335c733150 100644
+index 888fd2d83e..a84dd74d58 100644
 --- a/Modules/FindDoxygen.cmake
 +++ b/Modules/FindDoxygen.cmake
-@@ -755,10 +755,6 @@
+@@ -773,10 +773,6 @@ macro(_Doxygen_find_doxygen)
          NAMES doxygen
          PATHS
              "[HKEY_LOCAL_MACHINE\\SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\doxygen_is1;Inno Setup: App Path]/bin"
@@ -366,7 +366,7 @@ index 2d430994e8..335c733150 100644
          DOC "Doxygen documentation generation tool (https://www.doxygen.nl)"
          VALIDATOR _Doxygen_version_validator
      )
-@@ -845,12 +841,6 @@
+@@ -864,12 +860,6 @@ macro(_Doxygen_find_dot)
              "$ENV{ProgramFiles}/ATT/Graphviz/bin"
              "C:/Program Files/ATT/Graphviz/bin"
              [HKEY_LOCAL_MACHINE\\SOFTWARE\\ATT\\Graphviz;InstallPath]/bin
@@ -380,10 +380,10 @@ index 2d430994e8..335c733150 100644
      )
      mark_as_advanced(DOXYGEN_DOT_EXECUTABLE)
 diff --git a/Modules/FindFontconfig.cmake b/Modules/FindFontconfig.cmake
-index 218ad2fbfa..94e6052564 100644
+index 1e37c7c4eb..5c24e9fb5e 100644
 --- a/Modules/FindFontconfig.cmake
 +++ b/Modules/FindFontconfig.cmake
-@@ -64,7 +64,6 @@
+@@ -68,7 +68,6 @@ find_path( Fontconfig_INCLUDE_DIR
      fontconfig/fontconfig.h
    HINTS
      ${PKG_FONTCONFIG_INCLUDE_DIRS}
@@ -392,10 +392,10 @@ index 218ad2fbfa..94e6052564 100644
  
  find_library( Fontconfig_LIBRARY
 diff --git a/Modules/FindGLUT.cmake b/Modules/FindGLUT.cmake
-index e29758dc1c..d6255f98c2 100644
+index dcb0359f1c..b46b8ccb77 100644
 --- a/Modules/FindGLUT.cmake
 +++ b/Modules/FindGLUT.cmake
-@@ -120,12 +120,10 @@
+@@ -125,12 +125,10 @@ else()
      set(_GLUT_glut_LIB_DIR /boot/develop/lib/x86)
    else()
      find_library( GLUT_Xi_LIBRARY Xi
@@ -408,7 +408,7 @@ index e29758dc1c..d6255f98c2 100644
        )
      mark_as_advanced(GLUT_Xmu_LIBRARY)
  
-@@ -145,11 +143,6 @@
+@@ -150,11 +148,6 @@ else()
  
    find_path( GLUT_INCLUDE_DIR GL/glut.h
      PATHS
@@ -420,7 +420,7 @@ index e29758dc1c..d6255f98c2 100644
      ${_GLUT_INC_DIR}
      HINTS
      ${PC_GLUT_INCLUDE_DIRS}
-@@ -158,7 +151,6 @@
+@@ -163,7 +156,6 @@ else()
  
    find_library( GLUT_glut_LIBRARY glut
      PATHS
@@ -429,10 +429,10 @@ index e29758dc1c..d6255f98c2 100644
      HINTS
      ${PC_GLUT_LIBRARY_DIRS}
 diff --git a/Modules/FindGTK.cmake b/Modules/FindGTK.cmake
-index 6e39f5a989..df231de76e 100644
+index 87325e25b5..f07dc59787 100644
 --- a/Modules/FindGTK.cmake
 +++ b/Modules/FindGTK.cmake
-@@ -71,9 +71,6 @@
+@@ -75,9 +75,6 @@ if(UNIX)
    find_path( GTK_gtk_INCLUDE_PATH NAMES gtk/gtk.h
      PATH_SUFFIXES gtk-1.2 gtk12
      PATHS
@@ -442,7 +442,7 @@ index 6e39f5a989..df231de76e 100644
    )
  
    # Some Linux distributions (e.g. Red Hat) have glibconfig.h
-@@ -84,26 +81,17 @@
+@@ -88,26 +85,17 @@ if(UNIX)
    find_path( GTK_glibconfig_INCLUDE_PATH NAMES glibconfig.h
      PATH_SUFFIXES glib/include lib/glib/include include/glib12
      PATHS
@@ -469,7 +469,7 @@ index 6e39f5a989..df231de76e 100644
    )
  
    #
-@@ -112,38 +100,26 @@
+@@ -116,38 +104,26 @@ if(UNIX)
  
    find_library( GTK_gtk_LIBRARY
      NAMES  gtk gtk12
@@ -509,10 +509,10 @@ index 6e39f5a989..df231de76e 100644
  
    if(GTK_gtk_INCLUDE_PATH
 diff --git a/Modules/FindGTK2.cmake b/Modules/FindGTK2.cmake
-index 9c5bc63272..87f8f81149 100644
+index 2cbb3a6075..68db0ef40b 100644
 --- a/Modules/FindGTK2.cmake
 +++ b/Modules/FindGTK2.cmake
-@@ -377,34 +377,12 @@
+@@ -382,34 +382,12 @@ function(_GTK2_FIND_INCLUDE_DIR _var _hdr)
                         "include suffixes = ${_suffixes}")
      endif()
  
@@ -547,7 +547,7 @@ index 9c5bc63272..87f8f81149 100644
              $ENV{GTKMM_BASEPATH}/include
              $ENV{GTKMM_BASEPATH}/lib
              [HKEY_CURRENT_USER\\SOFTWARE\\gtkmm\\2.4;Path]/include
-@@ -509,8 +487,6 @@
+@@ -514,8 +492,6 @@ function(_GTK2_FIND_LIBRARY _var _lib _expand_vc _append_version)
      find_library(GTK2_${_var}_LIBRARY_RELEASE
          NAMES ${_lib_list}
          PATHS
@@ -557,10 +557,10 @@ index 9c5bc63272..87f8f81149 100644
              [HKEY_CURRENT_USER\\SOFTWARE\\gtkmm\\2.4;Path]/lib
              [HKEY_LOCAL_MACHINE\\SOFTWARE\\gtkmm\\2.4;Path]/lib
 diff --git a/Modules/FindIce.cmake b/Modules/FindIce.cmake
-index 82156747d3..cc3f2a64af 100644
+index f672ba86ee..cbe5595183 100644
 --- a/Modules/FindIce.cmake
 +++ b/Modules/FindIce.cmake
-@@ -629,11 +629,6 @@
+@@ -634,11 +634,6 @@ function(_Ice_FIND)
          list(APPEND ice_roots "${ice_location}")
        endif()
      endforeach()
@@ -572,7 +572,7 @@ index 82156747d3..cc3f2a64af 100644
    endif()
  
    # Find all Ice programs
-@@ -689,7 +684,7 @@
+@@ -695,7 +690,7 @@ function(_Ice_FIND)
    # In common use on Linux, MacOS X (homebrew) and FreeBSD; prefer
    # version-specific dir
    list(APPEND ice_slice_paths
@@ -582,10 +582,10 @@ index 82156747d3..cc3f2a64af 100644
         "Ice-${Ice_VERSION_SLICE2CPP_FULL}/slice"
         "Ice-${Ice_VERSION_SLICE2CPP_SHORT}/slice"
 diff --git a/Modules/FindJNI.cmake b/Modules/FindJNI.cmake
-index a70b00f330..1962b55d4a 100644
+index 5ad87279c2..d16db0806d 100644
 --- a/Modules/FindJNI.cmake
 +++ b/Modules/FindJNI.cmake
-@@ -367,56 +367,6 @@ if (WIN32)
+@@ -367,68 +367,6 @@ if (WIN32)
  endif()
  
  set(_JNI_JAVA_DIRECTORIES_BASE
@@ -639,14 +639,26 @@ index a70b00f330..1962b55d4a 100644
 -  # SuSE specific paths for default JVM
 -  /usr/lib64/jvm/java
 -  /usr/lib64/jvm/jre
+-  /usr/lib64/jvm/java-26-openjdk
+-  /usr/lib64/jvm/jre-26-openjdk
+-  /usr/lib64/jvm/java-25-openjdk
+-  /usr/lib64/jvm/jre-25-openjdk
+-  /usr/lib64/jvm/java-21-openjdk
+-  /usr/lib64/jvm/jre-21-openjdk
+-  /usr/lib64/jvm/java-17-openjdk
+-  /usr/lib64/jvm/jre-17-openjdk
+-  /usr/lib64/jvm/java-11-openjdk
+-  /usr/lib64/jvm/jre-11-openjdk
+-  /usr/lib64/jvm/java-1.8.0-openjdk
+-  /usr/lib64/jvm/jre-1.8.0-openjdk
    )
  
  set(_JNI_JAVA_AWT_LIBRARY_TRIES)
 diff --git a/Modules/FindJava.cmake b/Modules/FindJava.cmake
-index 1587ce648b..e92213cba7 100644
+index 09e9fd7a7a..dad434ec86 100644
 --- a/Modules/FindJava.cmake
 +++ b/Modules/FindJava.cmake
-@@ -199,17 +199,6 @@
+@@ -207,17 +207,6 @@ endif()
  # Hard-coded guesses should still go in PATHS. This ensures that the user
  # environment can always override hard guesses.
  set(_JAVA_PATHS
@@ -665,10 +677,10 @@ index 1587ce648b..e92213cba7 100644
  find_program(Java_JAVA_EXECUTABLE
    NAMES java
 diff --git a/Modules/FindKDE3.cmake b/Modules/FindKDE3.cmake
-index ccfad5e7fb..265e99eb1a 100644
+index bc6b0e420e..3da4206065 100644
 --- a/Modules/FindKDE3.cmake
 +++ b/Modules/FindKDE3.cmake
-@@ -234,9 +234,6 @@
+@@ -240,9 +240,6 @@ find_package(X11 ${_REQ_STRING_KDE3})
  find_program(KDECONFIG_EXECUTABLE NAMES kde-config
    HINTS
      $ENV{KDEDIR}/bin
@@ -678,7 +690,7 @@ index ccfad5e7fb..265e99eb1a 100644
    )
  
  set(KDE3PREFIX)
-@@ -261,9 +258,6 @@
+@@ -267,9 +264,6 @@ find_path(KDE3_INCLUDE_DIR kpassdlg.h
    HINTS
      $ENV{KDEDIR}/include
      ${KDE3PREFIX}/include
@@ -688,7 +700,7 @@ index ccfad5e7fb..265e99eb1a 100644
    PATH_SUFFIXES include/kde
    )
  
-@@ -272,9 +266,6 @@
+@@ -278,9 +272,6 @@ find_library(KDE3_KDECORE_LIBRARY NAMES kdecore
    HINTS
      $ENV{KDEDIR}/lib
      ${KDE3PREFIX}/lib
@@ -698,7 +710,7 @@ index ccfad5e7fb..265e99eb1a 100644
  )
  
  set(QT_AND_KDECORE_LIBS ${QT_LIBRARIES} ${KDE3_KDECORE_LIBRARY})
-@@ -296,27 +287,18 @@
+@@ -302,27 +293,18 @@ find_program(KDE3_DCOPIDL_EXECUTABLE NAMES dcopidl
    HINTS
      $ENV{KDEDIR}/bin
      ${KDE3PREFIX}/bin
@@ -727,10 +739,10 @@ index ccfad5e7fb..265e99eb1a 100644
  
  
 diff --git a/Modules/FindKDE4.cmake b/Modules/FindKDE4.cmake
-index 220906b2de..7eb7b692d8 100644
+index 04c76da73d..0b78a56867 100644
 --- a/Modules/FindKDE4.cmake
 +++ b/Modules/FindKDE4.cmake
-@@ -52,7 +52,6 @@
+@@ -248,7 +248,6 @@ find_program(KDE4_KDECONFIG_EXECUTABLE NAMES kde4-config
     HINTS
     ${CMAKE_INSTALL_PREFIX}
     ${_KDEDIRS}
@@ -739,10 +751,10 @@ index 220906b2de..7eb7b692d8 100644
     )
  
 diff --git a/Modules/FindLATEX.cmake b/Modules/FindLATEX.cmake
-index e272770af3..9f702c3f6d 100644
+index 7db4fc6805..66d92e9c42 100644
 --- a/Modules/FindLATEX.cmake
 +++ b/Modules/FindLATEX.cmake
-@@ -203,14 +203,12 @@
+@@ -209,14 +209,12 @@ endif ()
  find_program(LATEX_COMPILER
    NAMES latex
    PATHS ${MIKTEX_BINARY_PATH}
@@ -757,7 +769,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (PDFLATEX_COMPILER)
    set(LATEX_PDFLATEX_FOUND TRUE)
-@@ -222,7 +220,6 @@
+@@ -228,7 +226,6 @@ endif()
  find_program(XELATEX_COMPILER
    NAMES xelatex
    PATHS ${MIKTEX_BINARY_PATH}
@@ -765,7 +777,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (XELATEX_COMPILER)
    set(LATEX_XELATEX_FOUND TRUE)
-@@ -234,7 +231,6 @@
+@@ -240,7 +237,6 @@ endif()
  find_program(LUALATEX_COMPILER
    NAMES lualatex
    PATHS ${MIKTEX_BINARY_PATH}
@@ -773,7 +785,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (LUALATEX_COMPILER)
    set(LATEX_LUALATEX_FOUND TRUE)
-@@ -246,7 +242,6 @@
+@@ -252,7 +248,6 @@ endif()
  find_program(BIBTEX_COMPILER
    NAMES bibtex
    PATHS ${MIKTEX_BINARY_PATH}
@@ -781,7 +793,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (BIBTEX_COMPILER)
    set(LATEX_BIBTEX_FOUND TRUE)
-@@ -258,7 +253,6 @@
+@@ -264,7 +259,6 @@ endif()
  find_program(BIBER_COMPILER
    NAMES biber
    PATHS ${MIKTEX_BINARY_PATH}
@@ -789,7 +801,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (BIBER_COMPILER)
    set(LATEX_BIBER_FOUND TRUE)
-@@ -270,7 +264,6 @@
+@@ -276,7 +270,6 @@ endif()
  find_program(MAKEINDEX_COMPILER
    NAMES makeindex
    PATHS ${MIKTEX_BINARY_PATH}
@@ -797,7 +809,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (MAKEINDEX_COMPILER)
    set(LATEX_MAKEINDEX_FOUND TRUE)
-@@ -282,7 +275,6 @@
+@@ -288,7 +281,6 @@ endif()
  find_program(XINDY_COMPILER
    NAMES xindy
    PATHS ${MIKTEX_BINARY_PATH}
@@ -805,7 +817,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (XINDY_COMPILER)
    set(LATEX_XINDY_FOUND TRUE)
-@@ -294,7 +286,6 @@
+@@ -300,7 +292,6 @@ endif()
  find_program(DVIPS_CONVERTER
    NAMES dvips
    PATHS ${MIKTEX_BINARY_PATH}
@@ -813,7 +825,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (DVIPS_CONVERTER)
    set(LATEX_DVIPS_FOUND TRUE)
-@@ -306,7 +297,6 @@
+@@ -312,7 +303,6 @@ endif()
  find_program(DVIPDF_CONVERTER
    NAMES dvipdfm dvipdft dvipdf
    PATHS ${MIKTEX_BINARY_PATH}
@@ -821,7 +833,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (DVIPDF_CONVERTER)
    set(LATEX_DVIPDF_FOUND TRUE)
-@@ -336,7 +326,6 @@
+@@ -342,7 +332,6 @@ endif()
  find_program(PDFTOPS_CONVERTER
    NAMES pdftops
    PATHS ${MIKTEX_BINARY_PATH}
@@ -829,7 +841,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (PDFTOPS_CONVERTER)
    set(LATEX_PDFTOPS_FOUND TRUE)
-@@ -348,7 +337,6 @@
+@@ -354,7 +343,6 @@ endif()
  find_program(LATEX2HTML_CONVERTER
    NAMES latex2html
    PATHS ${MIKTEX_BINARY_PATH}
@@ -837,7 +849,7 @@ index e272770af3..9f702c3f6d 100644
  )
  if (LATEX2HTML_CONVERTER)
    set(LATEX_LATEX2HTML_FOUND TRUE)
-@@ -360,7 +348,6 @@
+@@ -366,7 +354,6 @@ endif()
  find_program(HTLATEX_COMPILER
    NAMES htlatex
    PATHS ${MIKTEX_BINARY_PATH}
@@ -846,10 +858,10 @@ index e272770af3..9f702c3f6d 100644
  if (HTLATEX_COMPILER)
    set(LATEX_HTLATEX_FOUND TRUE)
 diff --git a/Modules/FindLua50.cmake b/Modules/FindLua50.cmake
-index ac36c86640..fe5d2147e8 100644
+index 0651a56708..c3228777f9 100644
 --- a/Modules/FindLua50.cmake
 +++ b/Modules/FindLua50.cmake
-@@ -84,10 +84,6 @@
+@@ -102,10 +102,6 @@ find_path(LUA_INCLUDE_DIR lua.h
    HINTS
      ENV LUA_DIR
    PATH_SUFFIXES lua50 lua5.0 lua5 lua
@@ -860,7 +872,7 @@ index ac36c86640..fe5d2147e8 100644
  )
  
  find_library(LUA_LIBRARY_lua
-@@ -95,10 +91,6 @@
+@@ -113,10 +109,6 @@ find_library(LUA_LIBRARY_lua
    HINTS
      ENV LUA_DIR
    PATH_SUFFIXES lib
@@ -871,7 +883,7 @@ index ac36c86640..fe5d2147e8 100644
  )
  
  # In an OS X framework, lualib is usually included as part of the framework
-@@ -113,7 +105,6 @@
+@@ -131,7 +123,6 @@ else()
        ENV LUA_DIR
      PATH_SUFFIXES lib
      PATHS
@@ -880,10 +892,10 @@ index ac36c86640..fe5d2147e8 100644
    if(LUA_LIBRARY_lualib AND LUA_LIBRARY_lua)
      # include the math library for Unix
 diff --git a/Modules/FindLua51.cmake b/Modules/FindLua51.cmake
-index cba30e4b58..21a95cb89f 100644
+index ad8a8ea373..9bc6dcb598 100644
 --- a/Modules/FindLua51.cmake
 +++ b/Modules/FindLua51.cmake
-@@ -87,10 +87,6 @@
+@@ -115,10 +115,6 @@ find_path(LUA_INCLUDE_DIR lua.h
    HINTS
      ENV LUA_DIR
    PATH_SUFFIXES lua51 lua5.1 lua-5.1 lua
@@ -894,7 +906,7 @@ index cba30e4b58..21a95cb89f 100644
  )
  
  find_library(LUA_LIBRARY
-@@ -98,10 +94,6 @@
+@@ -126,10 +122,6 @@ find_library(LUA_LIBRARY
    HINTS
      ENV LUA_DIR
    PATH_SUFFIXES lib
@@ -906,10 +918,10 @@ index cba30e4b58..21a95cb89f 100644
  
  if(LUA_LIBRARY)
 diff --git a/Modules/FindMPI.cmake b/Modules/FindMPI.cmake
-index 78b1c5c915..741f86aaef 100644
+index ebfd79fe3e..4f22333eb1 100644
 --- a/Modules/FindMPI.cmake
 +++ b/Modules/FindMPI.cmake
-@@ -1349,15 +1349,6 @@
+@@ -1510,15 +1510,6 @@ macro(MPI_search_mpi_prefix_folder PREFIX_FOLDER)
  endmacro()
  
  set(MPI_HINT_DIRS ${MPI_HOME} $ENV{MPI_HOME} $ENV{I_MPI_ROOT})
@@ -926,10 +938,10 @@ index 78b1c5c915..741f86aaef 100644
  # Most MPI distributions have some form of mpiexec or mpirun which gives us something we can look for.
  # The MPI standard does not mandate the existence of either, but instead only makes requirements if a distribution
 diff --git a/Modules/FindMatlab.cmake b/Modules/FindMatlab.cmake
-index 8a7bd80957..74009fbebc 100644
+index 5f7c83bc51..5890068ba7 100644
 --- a/Modules/FindMatlab.cmake
 +++ b/Modules/FindMatlab.cmake
-@@ -1529,7 +1529,7 @@
+@@ -1749,7 +1749,7 @@ function(_Matlab_find_instances_macos matlab_roots)
    endif()
  
    foreach(_matlab_current_release IN LISTS _matlab_releases)
@@ -939,10 +951,10 @@ index 8a7bd80957..74009fbebc 100644
        string(REPLACE "." "" _matlab_current_version_without_dot "${_matlab_current_version}")
        set(_matlab_base_path "${_macos_app_base}/MATLAB_${_matlab_current_release}.app")
 diff --git a/Modules/FindMotif.cmake b/Modules/FindMotif.cmake
-index d72b19309e..5753e5c3dc 100644
+index 1ce164c157..f700305dd6 100644
 --- a/Modules/FindMotif.cmake
 +++ b/Modules/FindMotif.cmake
-@@ -39,12 +39,10 @@
+@@ -69,12 +69,10 @@ project target:
  if(UNIX)
    find_path(MOTIF_INCLUDE_DIR
      Xm/Xm.h
@@ -956,10 +968,10 @@ index d72b19309e..5753e5c3dc 100644
  
  endif()
 diff --git a/Modules/FindOpenAL.cmake b/Modules/FindOpenAL.cmake
-index dad9ada128..32d02db7c3 100644
+index 766c563824..4bc2a7c887 100644
 --- a/Modules/FindOpenAL.cmake
 +++ b/Modules/FindOpenAL.cmake
-@@ -95,9 +95,6 @@
+@@ -109,9 +109,6 @@ find_path(OPENAL_INCLUDE_DIR al.h
    HINTS
      ENV OPENALDIR
    PATHS
@@ -969,7 +981,7 @@ index dad9ada128..32d02db7c3 100644
      [HKEY_LOCAL_MACHINE\\SOFTWARE\\Creative\ Labs\\OpenAL\ 1.1\ Software\ Development\ Kit\\1.00.0000;InstallDir]
    PATH_SUFFIXES include/AL include/OpenAL include AL OpenAL
    )
-@@ -113,9 +110,6 @@
+@@ -127,9 +124,6 @@ find_library(OPENAL_LIBRARY
    HINTS
      ENV OPENALDIR
    PATHS
@@ -980,10 +992,10 @@ index dad9ada128..32d02db7c3 100644
    PATH_SUFFIXES libx32 lib64 lib libs64 libs ${_OpenAL_ARCH_DIR}
    )
 diff --git a/Modules/FindOpenCL.cmake b/Modules/FindOpenCL.cmake
-index 3be945ba1b..4086ebe2f2 100644
+index ff4e1d2c9d..b2893cc9cd 100644
 --- a/Modules/FindOpenCL.cmake
 +++ b/Modules/FindOpenCL.cmake
-@@ -113,8 +113,6 @@
+@@ -159,8 +159,6 @@ find_path(OpenCL_INCLUDE_DIR
      ENV CUDA_PATH
      ENV ATISTREAMSDKROOT
      ENV OCL_ROOT
@@ -992,7 +1004,7 @@ index 3be945ba1b..4086ebe2f2 100644
    PATH_SUFFIXES
      include
      OpenCL/common/inc
-@@ -170,8 +168,6 @@
+@@ -216,8 +214,6 @@ else()
        PATHS
          ENV AMDAPPSDKROOT
          ENV CUDA_PATH
@@ -1001,7 +1013,7 @@ index 3be945ba1b..4086ebe2f2 100644
        PATH_SUFFIXES
          lib/x86
          lib)
-@@ -181,8 +177,6 @@
+@@ -227,8 +223,6 @@ else()
        PATHS
          ENV AMDAPPSDKROOT
          ENV CUDA_PATH
@@ -1011,10 +1023,10 @@ index 3be945ba1b..4086ebe2f2 100644
          lib/x86_64
          lib/x64
 diff --git a/Modules/FindOpenGL.cmake b/Modules/FindOpenGL.cmake
-index a842756fcf..a02a66eb60 100644
+index 101dbad77e..4bcb5fe6bd 100644
 --- a/Modules/FindOpenGL.cmake
 +++ b/Modules/FindOpenGL.cmake
-@@ -271,12 +271,7 @@
+@@ -390,12 +390,7 @@ else()
      set(_OPENGL_INCLUDE_PATH
        /boot/develop/headers/os/opengl)
    elseif (CMAKE_SYSTEM_NAME STREQUAL "Linux")
@@ -1028,7 +1040,7 @@ index a842756fcf..a02a66eb60 100644
    endif()
  
    # The first line below is to make sure that the proper headers
-@@ -287,9 +282,6 @@
+@@ -406,9 +401,6 @@ else()
    # Make sure the NVIDIA directory comes BEFORE the others.
    #  - Atanas Georgiev <atanas@cs.columbia.edu>
    find_path(OPENGL_INCLUDE_DIR GL/gl.h
@@ -1038,7 +1050,7 @@ index a842756fcf..a02a66eb60 100644
      ${_OPENGL_INCLUDE_PATH}
    )
    find_path(OPENGL_GLX_INCLUDE_DIR GL/glx.h ${_OPENGL_INCLUDE_PATH})
-@@ -297,9 +289,6 @@
+@@ -416,9 +408,6 @@ else()
    find_path(OPENGL_GLES2_INCLUDE_DIR GLES2/gl2.h ${_OPENGL_INCLUDE_PATH})
    find_path(OPENGL_GLES3_INCLUDE_DIR GLES3/gl3.h ${_OPENGL_INCLUDE_PATH})
    find_path(OPENGL_xmesa_INCLUDE_DIR GL/xmesa.h
@@ -1048,7 +1060,7 @@ index a842756fcf..a02a66eb60 100644
    )
  
    find_path(OPENGL_GLU_INCLUDE_DIR GL/glu.h ${_OPENGL_INCLUDE_PATH})
-@@ -347,9 +336,6 @@
+@@ -466,9 +455,6 @@ else()
    find_library(OPENGL_glu_LIBRARY
      NAMES GLU MesaGLU
      PATHS ${OPENGL_gl_LIBRARY}
@@ -1058,7 +1070,7 @@ index a842756fcf..a02a66eb60 100644
    )
  
    list(APPEND _OpenGL_CACHE_VARS
-@@ -401,10 +387,7 @@
+@@ -520,10 +506,7 @@ else()
      # Search for the legacy GL library.
      find_library(OPENGL_gl_LIBRARY
        NAMES GL MesaGL
@@ -1070,7 +1082,7 @@ index a842756fcf..a02a66eb60 100644
        PATH_SUFFIXES libglvnd
        )
      list(APPEND _OpenGL_CACHE_VARS OPENGL_gl_LIBRARY)
-@@ -513,9 +496,6 @@
+@@ -636,9 +619,6 @@ else()
    find_library(OPENGL_glu_LIBRARY
      NAMES GLU MesaGLU
      PATHS ${OPENGL_gl_LIBRARY}
@@ -1081,10 +1093,10 @@ index a842756fcf..a02a66eb60 100644
  endif ()
  
 diff --git a/Modules/FindPHP4.cmake b/Modules/FindPHP4.cmake
-index edef791cb8..5515f44710 100644
+index 46509fed52..c2ccc2fee1 100644
 --- a/Modules/FindPHP4.cmake
 +++ b/Modules/FindPHP4.cmake
-@@ -36,15 +36,9 @@
+@@ -48,15 +48,9 @@ Finding PHP:
  #]=======================================================================]
  
  set(PHP4_POSSIBLE_INCLUDE_PATHS
@@ -1127,10 +1139,10 @@ index fbe1aade72..34562e7807 100644
  
  endif ()
 diff --git a/Modules/FindPhysFS.cmake b/Modules/FindPhysFS.cmake
-index 1894498d9d..03c6e61853 100644
+index 6031d17bf9..2685d2017f 100644
 --- a/Modules/FindPhysFS.cmake
 +++ b/Modules/FindPhysFS.cmake
-@@ -52,10 +52,6 @@
+@@ -68,10 +68,6 @@ find_path(PHYSFS_INCLUDE_DIR physfs.h
    HINTS
      ENV PHYSFSDIR
    PATH_SUFFIXES include/physfs include
@@ -1141,7 +1153,7 @@ index 1894498d9d..03c6e61853 100644
  )
  
  find_library(PHYSFS_LIBRARY
-@@ -63,10 +59,6 @@
+@@ -79,10 +75,6 @@ find_library(PHYSFS_LIBRARY
    HINTS
      ENV PHYSFSDIR
    PATH_SUFFIXES lib
@@ -1153,10 +1165,10 @@ index 1894498d9d..03c6e61853 100644
  
  include(FindPackageHandleStandardArgs)
 diff --git a/Modules/FindPkgConfig.cmake b/Modules/FindPkgConfig.cmake
-index b230eb5ef5..bf7b204406 100644
+index 924284a46e..75692d033e 100644
 --- a/Modules/FindPkgConfig.cmake
 +++ b/Modules/FindPkgConfig.cmake
-@@ -391,7 +391,7 @@
+@@ -845,7 +845,7 @@ macro(_pkg_set_path_internal)
      if(NOT DEFINED CMAKE_SYSTEM_NAME
          OR (CMAKE_SYSTEM_NAME MATCHES "^(Linux|GNU)$"
              AND NOT CMAKE_CROSSCOMPILING))
@@ -1166,10 +1178,10 @@ index b230eb5ef5..bf7b204406 100644
            list(APPEND _lib_dirs "lib/${CMAKE_LIBRARY_ARCHITECTURE}/pkgconfig")
          endif()
 diff --git a/Modules/FindProducer.cmake b/Modules/FindProducer.cmake
-index 1d034bc207..d176655f46 100644
+index 7fbd837344..a09978f7aa 100644
 --- a/Modules/FindProducer.cmake
 +++ b/Modules/FindProducer.cmake
-@@ -100,9 +100,6 @@
+@@ -116,9 +116,6 @@ find_path(PRODUCER_INCLUDE_DIR Producer/CameraGroup
      ENV OSGDIR
    PATH_SUFFIXES include
    PATHS
@@ -1179,7 +1191,7 @@ index 1d034bc207..d176655f46 100644
      [HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\Session\ Manager\\Environment;OpenThreads_ROOT]
      [HKEY_LOCAL_MACHINE\\SYSTEM\\CurrentControlSet\\Control\\Session\ Manager\\Environment;OSG_ROOT]
  )
-@@ -114,8 +111,6 @@
+@@ -130,8 +127,6 @@ find_library(PRODUCER_LIBRARY
      ENV OSG_DIR
      ENV OSGDIR
    PATH_SUFFIXES lib
@@ -1189,10 +1201,10 @@ index 1d034bc207..d176655f46 100644
  
  include(FindPackageHandleStandardArgs)
 diff --git a/Modules/FindPython/Support.cmake b/Modules/FindPython/Support.cmake
-index a9441646d1..28ba743f60 100644
+index de9fba3a76..96b70fdd72 100644
 --- a/Modules/FindPython/Support.cmake
 +++ b/Modules/FindPython/Support.cmake
-@@ -162,9 +162,6 @@
+@@ -162,9 +162,6 @@ macro (_PYTHON_FIND_FRAMEWORKS)
      file(TO_CMAKE_PATH "$ENV{CMAKE_FRAMEWORK_PATH}" _pff_CMAKE_FRAMEWORK_PATH)
      set (_pff_frameworks ${CMAKE_FRAMEWORK_PATH}
                           ${_pff_CMAKE_FRAMEWORK_PATH}
@@ -1203,10 +1215,10 @@ index a9441646d1..28ba743f60 100644
      list (REMOVE_DUPLICATES _pff_frameworks)
      foreach (_pff_implementation IN LISTS _${_PYTHON_PREFIX}_FIND_IMPLEMENTATIONS)
 diff --git a/Modules/FindQt.cmake b/Modules/FindQt.cmake
-index 98cd1e2abf..90ad88365d 100644
+index 9fc83e6279..6a140bac21 100644
 --- a/Modules/FindQt.cmake
 +++ b/Modules/FindQt.cmake
-@@ -63,44 +63,6 @@
+@@ -68,44 +68,6 @@ if(_findqt_testing)
    return()
  endif()
  
@@ -1251,7 +1263,7 @@ index 98cd1e2abf..90ad88365d 100644
  if (Qt_FIND_VERSION)
    if (Qt_FIND_VERSION MATCHES "^([34])(\\.[0-9]+.*)?$")
      set(DESIRED_QT_VERSION ${CMAKE_MATCH_1})
-@@ -135,9 +97,6 @@
+@@ -140,9 +102,6 @@ find_file( QT4_QGLOBAL_H_FILE qglobal.h
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Versions\\4.0.0;InstallDir]/include/Qt"
    ${qt_headers}/Qt
    $ENV{QTDIR}/include/Qt
@@ -1261,7 +1273,7 @@ index 98cd1e2abf..90ad88365d 100644
    C:/Progra~1/qt/include/Qt
    PATH_SUFFIXES qt/include/Qt include/Qt)
  
-@@ -152,9 +111,6 @@
+@@ -157,9 +116,6 @@ find_file( QT3_QGLOBAL_H_FILE qglobal.h
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.1.0;InstallDir]/include/Qt"
    C:/Qt/3.3.3Educational/include
    $ENV{QTDIR}/include
@@ -1272,10 +1284,10 @@ index 98cd1e2abf..90ad88365d 100644
    PATH_SUFFIXES qt/include include/qt3)
  
 diff --git a/Modules/FindQt3.cmake b/Modules/FindQt3.cmake
-index 2c62a5f17f..772a8d88f6 100644
+index f72261ea0e..7617702faa 100644
 --- a/Modules/FindQt3.cmake
 +++ b/Modules/FindQt3.cmake
-@@ -101,10 +101,6 @@
+@@ -125,10 +125,6 @@ if(Qt4_FOUND)
  endif()
  
  
@@ -1286,7 +1298,7 @@ index 2c62a5f17f..772a8d88f6 100644
  find_path(QT_INCLUDE_DIR
    NAMES qt.h
    PATHS
-@@ -112,10 +108,7 @@
+@@ -136,10 +132,7 @@ find_path(QT_INCLUDE_DIR
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.2.0;InstallDir]/include/Qt"
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.1.0;InstallDir]/include/Qt"
    $ENV{QTDIR}/include
@@ -1297,15 +1309,15 @@ index 2c62a5f17f..772a8d88f6 100644
    PATH_SUFFIXES lib/qt/include lib/qt3/include include/qt include/qt3 qt/include qt3/include
    )
  
-@@ -137,7 +130,6 @@
-   set(QT_VERSION_STRING "${qt_version_str}")
+@@ -162,7 +155,6 @@ if(QT_INCLUDE_DIR)
+   set(QT_VERSION_STRING "${Qt3_VERSION}")
  endif()
  
 -file(GLOB GLOB_PATHS_LIB /usr/lib/qt-3*/lib/)
  if (QT_MT_REQUIRED)
    find_library(QT_QT_LIBRARY
      NAMES
-@@ -148,8 +140,6 @@
+@@ -173,8 +165,6 @@ if (QT_MT_REQUIRED)
        "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.2.0;InstallDir]"
        "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.1.0;InstallDir]"
        ENV QTDIR
@@ -1314,7 +1326,7 @@ index 2c62a5f17f..772a8d88f6 100644
        C:/Progra~1/qt
      PATH_SUFFIXES
        lib lib/qt lib/qt3 qt qt3 qt/lib qt3/lib
-@@ -166,8 +156,6 @@
+@@ -191,8 +181,6 @@ else ()
        "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.2.0;InstallDir]"
        "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.1.0;InstallDir]"
        ENV QTDIR
@@ -1323,7 +1335,7 @@ index 2c62a5f17f..772a8d88f6 100644
        C:/Progra~1/qt/lib
      PATH_SUFFIXES
        lib lib/qt lib/qt3 qt qt3 qt/lib qt3/lib
-@@ -182,8 +170,6 @@
+@@ -207,8 +195,6 @@ find_library(QT_QASSISTANTCLIENT_LIBRARY
      "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.2.0;InstallDir]"
      "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.1.0;InstallDir]"
      ENV QTDIR
@@ -1332,7 +1344,7 @@ index 2c62a5f17f..772a8d88f6 100644
      C:/Progra~1/qt
    PATH_SUFFIXES
      lib lib/qt lib/qt3 qt qt3 qt/lib qt3/lib
-@@ -198,8 +184,6 @@
+@@ -223,8 +209,6 @@ find_program(QT_MOC_EXECUTABLE
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.2.1;InstallDir]/include/Qt"
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.2.0;InstallDir]/include/Qt"
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.1.0;InstallDir]/include/Qt"
@@ -1341,7 +1353,7 @@ index 2c62a5f17f..772a8d88f6 100644
      C:/Progra~1/qt
    PATH_SUFFIXES
      bin lib/qt lib/qt3 qt qt3 qt/bin qt3/bin lib/qt/bin lib/qt3/bin
-@@ -218,8 +202,6 @@
+@@ -243,8 +227,6 @@ find_program(QT_UIC_EXECUTABLE
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.2.1;InstallDir]/include/Qt"
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.2.0;InstallDir]/include/Qt"
    "[HKEY_CURRENT_USER\\Software\\Trolltech\\Qt3Versions\\3.1.0;InstallDir]/include/Qt"
@@ -1351,7 +1363,7 @@ index 2c62a5f17f..772a8d88f6 100644
    PATH_SUFFIXES
      bin lib/qt lib/qt3 qt qt3 qt/bin qt3/bin lib/qt/bin lib/qt3/bin
 diff --git a/Modules/FindRuby.cmake b/Modules/FindRuby.cmake
-index 863f70a7f2..17e3ac606a 100644
+index 6f865da129..831ca2251b 100644
 --- a/Modules/FindRuby.cmake
 +++ b/Modules/FindRuby.cmake
 @@ -366,11 +366,6 @@ if (NOT Ruby_EXECUTABLE AND Ruby_FIND_VIRTUALENV MATCHES "^(FIRST|ONLY)$")
@@ -1367,10 +1379,10 @@ index 863f70a7f2..17e3ac606a 100644
  if (NOT Ruby_EXECUTABLE AND NOT Ruby_FIND_VIRTUALENV STREQUAL "ONLY")
    _RUBY_CHECK_SYSTEM()
 diff --git a/Modules/FindSDL.cmake b/Modules/FindSDL.cmake
-index a720dcc3df..73e222a27c 100644
+index 5bd34bb642..7e53285860 100644
 --- a/Modules/FindSDL.cmake
 +++ b/Modules/FindSDL.cmake
-@@ -214,8 +214,6 @@
+@@ -220,8 +220,6 @@ if(NOT SDL_BUILDING_LIBRARY)
        HINTS
          ENV SDLDIR
        PATH_SUFFIXES lib ${VC_LIB_PATH_SUFFIX}
@@ -1380,10 +1392,10 @@ index a720dcc3df..73e222a27c 100644
    endif()
  endif()
 diff --git a/Modules/FindSDL_sound.cmake b/Modules/FindSDL_sound.cmake
-index 954303f3d3..26a5781e2a 100644
+index 19fc2cd081..457a139414 100644
 --- a/Modules/FindSDL_sound.cmake
 +++ b/Modules/FindSDL_sound.cmake
-@@ -292,7 +292,6 @@
+@@ -317,7 +317,6 @@ if(SDL_FOUND AND SDL_SOUND_INCLUDE_DIR AND SDL_SOUND_LIBRARY)
            ENV MIKMODDIR
            ENV SDLSOUNDDIR
            ENV SDLDIR
@@ -1391,7 +1403,7 @@ index 954303f3d3..26a5781e2a 100644
          PATH_SUFFIXES
            lib
        )
-@@ -309,7 +308,6 @@
+@@ -334,7 +333,6 @@ if(SDL_FOUND AND SDL_SOUND_INCLUDE_DIR AND SDL_SOUND_LIBRARY)
            ENV MODPLUGDIR
            ENV SDLSOUNDDIR
            ENV SDLDIR
@@ -1399,7 +1411,7 @@ index 954303f3d3..26a5781e2a 100644
          PATH_SUFFIXES
            lib
        )
-@@ -328,7 +326,6 @@
+@@ -353,7 +351,6 @@ if(SDL_FOUND AND SDL_SOUND_INCLUDE_DIR AND SDL_SOUND_LIBRARY)
            ENV OGGDIR
            ENV SDLSOUNDDIR
            ENV SDLDIR
@@ -1407,7 +1419,7 @@ index 954303f3d3..26a5781e2a 100644
          PATH_SUFFIXES
            lib
          )
-@@ -343,7 +340,6 @@
+@@ -368,7 +365,6 @@ if(SDL_FOUND AND SDL_SOUND_INCLUDE_DIR AND SDL_SOUND_LIBRARY)
            ENV VORBISDIR
            ENV SDLSOUNDDIR
            ENV SDLDIR
@@ -1415,7 +1427,7 @@ index 954303f3d3..26a5781e2a 100644
          PATH_SUFFIXES
            lib
           )
-@@ -361,7 +357,6 @@
+@@ -386,7 +382,6 @@ if(SDL_FOUND AND SDL_SOUND_INCLUDE_DIR AND SDL_SOUND_LIBRARY)
            ENV SMPEGDIR
            ENV SDLSOUNDDIR
            ENV SDLDIR
@@ -1423,7 +1435,7 @@ index 954303f3d3..26a5781e2a 100644
          PATH_SUFFIXES
            lib
          )
-@@ -379,7 +374,6 @@
+@@ -404,7 +399,6 @@ if(SDL_FOUND AND SDL_SOUND_INCLUDE_DIR AND SDL_SOUND_LIBRARY)
            ENV FLACDIR
            ENV SDLSOUNDDIR
            ENV SDLDIR
@@ -1431,7 +1443,7 @@ index 954303f3d3..26a5781e2a 100644
          PATH_SUFFIXES
            lib
          )
-@@ -400,7 +394,6 @@
+@@ -425,7 +419,6 @@ if(SDL_FOUND AND SDL_SOUND_INCLUDE_DIR AND SDL_SOUND_LIBRARY)
            ENV SPEEXDIR
            ENV SDLSOUNDDIR
            ENV SDLDIR
@@ -1439,7 +1451,7 @@ index 954303f3d3..26a5781e2a 100644
          PATH_SUFFIXES
            lib
          )
-@@ -419,7 +412,6 @@
+@@ -444,7 +437,6 @@ if(SDL_FOUND AND SDL_SOUND_INCLUDE_DIR AND SDL_SOUND_LIBRARY)
              ENV SPEEXDIR
              ENV SDLSOUNDDIR
              ENV SDLDIR
@@ -1448,10 +1460,10 @@ index 954303f3d3..26a5781e2a 100644
            )
          if(OGG_LIBRARY)
 diff --git a/Modules/FindX11.cmake b/Modules/FindX11.cmake
-index b2f23bd1dd..9a94529589 100644
+index 93aa9329ea..20973713fb 100644
 --- a/Modules/FindX11.cmake
 +++ b/Modules/FindX11.cmake
-@@ -138,22 +138,9 @@
+@@ -151,22 +151,9 @@ if (UNIX)
    set(CMAKE_REQUIRED_QUIET_SAVE ${CMAKE_REQUIRED_QUIET})
    set(CMAKE_REQUIRED_QUIET ${X11_FIND_QUIETLY})
    set(X11_INC_SEARCH_PATH
@@ -1475,10 +1487,10 @@ index b2f23bd1dd..9a94529589 100644
  
    find_path(X11_X11_INCLUDE_PATH X11/X.h                             ${X11_INC_SEARCH_PATH})
 diff --git a/Modules/GNUInstallDirs.cmake b/Modules/GNUInstallDirs.cmake
-index ff9c11a9d7..706b34b087 100644
+index d626688c5f..8f87b5c129 100644
 --- a/Modules/GNUInstallDirs.cmake
 +++ b/Modules/GNUInstallDirs.cmake
-@@ -336,17 +336,6 @@
+@@ -363,17 +363,6 @@ function(_GNUInstallDirs_get_system_type_for_install out_var)
        set(${out_var} "conda")
      endif()
    endif()
@@ -1497,10 +1509,10 @@ index ff9c11a9d7..706b34b087 100644
  endfunction()
  
 diff --git a/Modules/GetPrerequisites.cmake b/Modules/GetPrerequisites.cmake
-index f1f5db7b7b..9b4bdddb36 100644
+index 952e66c0d1..553810fd8c 100644
 --- a/Modules/GetPrerequisites.cmake
 +++ b/Modules/GetPrerequisites.cmake
-@@ -458,11 +458,9 @@
+@@ -506,11 +506,9 @@ function(gp_resolve_item context item exepath dirs resolved_item_var)
    if(NOT resolved)
      set(ri "ri-NOTFOUND")
      find_file(ri "${item}" ${exepath} ${dirs} NO_DEFAULT_PATH)
@@ -1512,7 +1524,7 @@ index f1f5db7b7b..9b4bdddb36 100644
  
      if(ri)
        #message(STATUS "info: 'find_file' in exepath/dirs (${ri})")
-@@ -472,23 +470,6 @@
+@@ -520,23 +518,6 @@ function(gp_resolve_item context item exepath dirs resolved_item_var)
      endif()
    endif()
  
@@ -1537,10 +1549,10 @@ index f1f5db7b7b..9b4bdddb36 100644
    # (Converting simple file names into full path names if found.)
    #
 diff --git a/Modules/Internal/CMakeCUDAFindToolkit.cmake b/Modules/Internal/CMakeCUDAFindToolkit.cmake
-index 8fd408994f..61894813a2 100644
+index ff67ef0755..586e28d8aa 100644
 --- a/Modules/Internal/CMakeCUDAFindToolkit.cmake
 +++ b/Modules/Internal/CMakeCUDAFindToolkit.cmake
-@@ -50,18 +50,8 @@
+@@ -50,18 +50,8 @@ macro(cmake_cuda_find_toolkit lang lang_var_)
      # if CUDAToolkit_ROOT is not specified, it is assumed that the symlinked
      # directory is the desired location.
      if(NOT _CUDA_NVCC_EXECUTABLE)
@@ -1560,7 +1572,7 @@ index 8fd408994f..61894813a2 100644
        # Iterate the glob results and create a descending list.
        set(versions)
        foreach(p ${possible_paths})
-@@ -77,14 +67,6 @@
+@@ -77,14 +67,6 @@ macro(cmake_cuda_find_toolkit lang lang_var_)
  
        # With a descending list of versions, populate possible paths to search.
        set(search_paths)
@@ -1575,7 +1587,7 @@ index 8fd408994f..61894813a2 100644
  
        # Now search for nvcc again using the platform default search paths.
        find_program(_CUDA_NVCC_EXECUTABLE
-@@ -140,23 +122,13 @@
+@@ -141,23 +123,13 @@ macro(cmake_cuda_find_toolkit lang lang_var_)
      set(${lang_var_}LIBRARY_ROOT "${_CUDA_COMPILER_LIBRARY_ROOT_FROM_NVVMIR_LIBRARY_DIR}")
    elseif(EXISTS "${${lang_var_}TOOLKIT_ROOT}/nvvm/libdevice")
      set(${lang_var_}LIBRARY_ROOT "${${lang_var_}TOOLKIT_ROOT}")
@@ -1601,10 +1613,10 @@ index 8fd408994f..61894813a2 100644
    # For regular nvcc we the toolkit version is the same as the compiler version and we can parse it from the vendor test output.
    # For Clang we need to invoke nvcc to get version output.
 diff --git a/Modules/Internal/CPack/CPackRPM.cmake b/Modules/Internal/CPack/CPackRPM.cmake
-index b733cfe964..90709f48e8 100644
+index 84665506d9..2b07f479f0 100644
 --- a/Modules/Internal/CPack/CPackRPM.cmake
 +++ b/Modules/Internal/CPack/CPackRPM.cmake
-@@ -640,7 +640,7 @@
+@@ -648,7 +648,7 @@ function(cpack_rpm_debugsymbol_check INSTALL_FILES WORKING_DIR)
    endif()
  
    # With debugedit we prepare source files list
@@ -1617,7 +1629,7 @@ diff --git a/Modules/Platform/CYGWIN.cmake b/Modules/Platform/CYGWIN.cmake
 index cf5e732833..1bbbfeca54 100644
 --- a/Modules/Platform/CYGWIN.cmake
 +++ b/Modules/Platform/CYGWIN.cmake
-@@ -15,13 +15,3 @@
+@@ -15,13 +15,3 @@ set(CMAKE_FIND_LIBRARY_SUFFIXES ".dll.a" ".a")
  set(CMAKE_SHARED_LIBRARY_NAME_WITH_VERSION 1)
  
  include(Platform/UnixPaths)
@@ -1632,7 +1644,7 @@ index cf5e732833..1bbbfeca54 100644
 -  /usr/lib/w32api
 -  )
 diff --git a/Modules/Platform/Darwin-Initialize.cmake b/Modules/Platform/Darwin-Initialize.cmake
-index 7c4f123a1d..4cfd53de9f 100644
+index f5491ef048..1c44eb7fa0 100644
 --- a/Modules/Platform/Darwin-Initialize.cmake
 +++ b/Modules/Platform/Darwin-Initialize.cmake
 @@ -1,19 +1,7 @@
@@ -1654,9 +1666,9 @@ index 7c4f123a1d..4cfd53de9f 100644
 -endif()
 +set(OSX_DEVELOPER_ROOT "")
  
- if(NOT CMAKE_CROSSCOMPILING)
-   execute_process(COMMAND @sw_vers@ -productVersion
-@@ -277,13 +277,6 @@ if(NOT CMAKE_OSX_SYSROOT)
+ # Save CMAKE_OSX_ARCHITECTURES from the environment.
+ set(CMAKE_OSX_ARCHITECTURES "$ENV{CMAKE_OSX_ARCHITECTURES}" CACHE STRING
+@@ -277,13 +265,6 @@ if(NOT CMAKE_OSX_SYSROOT)
      RESULT_VARIABLE _result
    )
    unset(_sdk_macosx)
@@ -1671,10 +1683,10 @@ index 7c4f123a1d..4cfd53de9f 100644
  
  #----------------------------------------------------------------------------
 diff --git a/Modules/Platform/Darwin.cmake b/Modules/Platform/Darwin.cmake
-index 42c6b35424..f2985f3765 100644
+index bd4673248c..9cdbbb964a 100644
 --- a/Modules/Platform/Darwin.cmake
 +++ b/Modules/Platform/Darwin.cmake
-@@ -166,7 +166,6 @@
+@@ -156,7 +156,6 @@ endif()
  
  # set up the default search directories for frameworks
  set(CMAKE_SYSTEM_FRAMEWORK_PATH
@@ -1682,7 +1694,7 @@ index 42c6b35424..f2985f3765 100644
    )
  if(_CMAKE_OSX_SYSROOT_PATH)
    list(APPEND CMAKE_SYSTEM_FRAMEWORK_PATH
-@@ -201,10 +200,6 @@
+@@ -191,10 +190,6 @@ if (OSX_DEVELOPER_ROOT AND EXISTS "${OSX_DEVELOPER_ROOT}/Library/Frameworks")
    list(APPEND CMAKE_SYSTEM_FRAMEWORK_PATH
      ${OSX_DEVELOPER_ROOT}/Library/Frameworks)
  endif()
@@ -1693,7 +1705,7 @@ index 42c6b35424..f2985f3765 100644
  
  # Warn about known system misconfiguration case.
  if(CMAKE_OSX_SYSROOT)
-@@ -230,10 +225,6 @@
+@@ -220,10 +215,6 @@ endif()
  # set up the default search directories for application bundles
  set(_apps_paths)
  foreach(_path
@@ -1704,7 +1716,7 @@ index 42c6b35424..f2985f3765 100644
    )
    get_filename_component(_apps "${_path}" ABSOLUTE)
    if(EXISTS "${_apps}")
-@@ -249,28 +240,6 @@
+@@ -239,28 +230,6 @@ unset(_apps_paths)
  
  include(Platform/UnixPaths)
  
@@ -1733,7 +1745,7 @@ index 42c6b35424..f2985f3765 100644
  if(_CMAKE_OSX_SYSROOT_PATH)
    if(EXISTS ${_CMAKE_OSX_SYSROOT_PATH}/usr/include)
      list(INSERT CMAKE_SYSTEM_PREFIX_PATH 0 ${_CMAKE_OSX_SYSROOT_PATH}/usr)
-@@ -285,7 +254,3 @@
+@@ -275,7 +244,3 @@ if(_CMAKE_OSX_SYSROOT_PATH)
      endforeach()
    endif()
  endif()
@@ -1745,7 +1757,7 @@ diff --git a/Modules/Platform/GNU.cmake b/Modules/Platform/GNU.cmake
 index 6a25b00b81..2430bdb7e4 100644
 --- a/Modules/Platform/GNU.cmake
 +++ b/Modules/Platform/GNU.cmake
-@@ -48,13 +48,8 @@
+@@ -48,13 +48,8 @@ else()
    # checking the platform every time.  This option is advanced enough
    # that only package maintainers should need to adjust it.  They are
    # capable of providing a setting on the command line.
@@ -1765,7 +1777,7 @@ diff --git a/Modules/Platform/Linux.cmake b/Modules/Platform/Linux.cmake
 index 5b61dd6b61..d324b903ed 100644
 --- a/Modules/Platform/Linux.cmake
 +++ b/Modules/Platform/Linux.cmake
-@@ -45,25 +45,8 @@
+@@ -45,25 +45,8 @@ else()
    # checking the platform every time.  This option is advanced enough
    # that only package maintainers should need to adjust it.  They are
    # capable of providing a setting on the command line.
@@ -1794,10 +1806,10 @@ index 5b61dd6b61..d324b903ed 100644
 -  endif()
 -endif()
 diff --git a/Modules/Platform/OpenBSD.cmake b/Modules/Platform/OpenBSD.cmake
-index 97e2a6a83e..02c607618c 100644
+index 71bb99eb2f..01a1d04ffa 100644
 --- a/Modules/Platform/OpenBSD.cmake
 +++ b/Modules/Platform/OpenBSD.cmake
-@@ -31,13 +31,9 @@
+@@ -34,13 +34,9 @@ set(CMAKE_INSTALL_SO_NO_EXE 1)
  
  if($ENV{LOCALBASE})
    set(OPENBSD_LOCALBASE $ENV{LOCALBASE})
@@ -1815,7 +1827,7 @@ diff --git a/Modules/Platform/SunOS.cmake b/Modules/Platform/SunOS.cmake
 index e01e892283..d044d81c88 100644
 --- a/Modules/Platform/SunOS.cmake
 +++ b/Modules/Platform/SunOS.cmake
-@@ -19,11 +19,6 @@
+@@ -19,11 +19,6 @@ endif()
  
  include(Platform/UnixPaths)
  
@@ -1828,7 +1840,7 @@ index e01e892283..d044d81c88 100644
  # in the -L path.
  set(CMAKE_LINK_DEPENDENT_LIBRARY_DIRS 1)
 diff --git a/Modules/Platform/UnixPaths.cmake b/Modules/Platform/UnixPaths.cmake
-index bdf4155232..588064821d 100644
+index ba9974c316..f8f00b487a 100644
 --- a/Modules/Platform/UnixPaths.cmake
 +++ b/Modules/Platform/UnixPaths.cmake
 @@ -35,10 +35,6 @@ unset(_cmake_running_in_build_tree)
@@ -1842,7 +1854,7 @@ index bdf4155232..588064821d 100644
  if(_CMAKE_INSTALL_DIR)
    list(APPEND CMAKE_SYSTEM_PREFIX_PATH
      # CMake install location
-@@ -49,28 +46,6 @@
+@@ -59,28 +55,6 @@ if (NOT CMAKE_FIND_NO_INSTALL_PREFIX)
  endif()
  _cmake_record_install_prefix()
  
@@ -1872,10 +1884,10 @@ index bdf4155232..588064821d 100644
  if(DEFINED ENV{NIX_CC}
    AND IS_DIRECTORY "$ENV{NIX_CC}"
 diff --git a/Modules/Platform/WindowsPaths.cmake b/Modules/Platform/WindowsPaths.cmake
-index c56dfaf9ac..4e0b250c1a 100644
+index 0f19b95e85..09143ef09f 100644
 --- a/Modules/Platform/WindowsPaths.cmake
 +++ b/Modules/Platform/WindowsPaths.cmake
-@@ -69,11 +69,6 @@
+@@ -79,11 +79,6 @@ if (NOT CMAKE_FIND_NO_INSTALL_PREFIX)
  endif()
  _cmake_record_install_prefix()
  
@@ -1888,11 +1900,11 @@ index c56dfaf9ac..4e0b250c1a 100644
    )
  
 diff --git a/Modules/ProcessorCount.cmake b/Modules/ProcessorCount.cmake
-index ffb8fcd8d2..6b8fcf87dc 100644
+index 7c3112b817..8464875df2 100644
 --- a/Modules/ProcessorCount.cmake
 +++ b/Modules/ProcessorCount.cmake
-@@ -128,7 +128,7 @@
-   if(NOT count)
+@@ -131,7 +131,7 @@ function(ProcessorCount var)
+   if(NOT (_count_ok EQUAL 0 AND count GREATER 0))
      # HPUX (systems with machinfo):
      find_program(ProcessorCount_cmd_machinfo machinfo
 -      PATHS /usr/contrib/bin)
@@ -1900,8 +1912,8 @@ index ffb8fcd8d2..6b8fcf87dc 100644
      mark_as_advanced(ProcessorCount_cmd_machinfo)
      if(ProcessorCount_cmd_machinfo)
        execute_process(COMMAND ${ProcessorCount_cmd_machinfo}
-@@ -160,7 +160,7 @@
-   if(NOT count)
+@@ -166,7 +166,7 @@ function(ProcessorCount var)
+   if(NOT count GREATER 0)
      # AIX (systems with lsconf):
      find_program(ProcessorCount_cmd_lsconf lsconf
 -      PATHS /usr/sbin)
@@ -1909,9 +1921,9 @@ index ffb8fcd8d2..6b8fcf87dc 100644
      mark_as_advanced(ProcessorCount_cmd_lsconf)
      if(ProcessorCount_cmd_lsconf)
        execute_process(COMMAND ${ProcessorCount_cmd_lsconf}
-@@ -190,7 +190,7 @@
+@@ -202,7 +202,7 @@ function(ProcessorCount var)
  
-   if(NOT count)
+   if(NOT count GREATER 0)
      # Sun (systems where psrinfo tool is available)
 -    find_program(ProcessorCount_cmd_psrinfo psrinfo PATHS /usr/sbin /sbin)
 +    find_program(ProcessorCount_cmd_psrinfo psrinfo)
@@ -1919,10 +1931,10 @@ index ffb8fcd8d2..6b8fcf87dc 100644
      if (ProcessorCount_cmd_psrinfo)
        execute_process(COMMAND ${ProcessorCount_cmd_psrinfo} -p -v
 diff --git a/Modules/UseJava.cmake b/Modules/UseJava.cmake
-index b977d955ca..5ff835298d 100644
+index 4192169e0e..b4ca13e363 100644
 --- a/Modules/UseJava.cmake
 +++ b/Modules/UseJava.cmake
-@@ -1125,8 +1125,6 @@
+@@ -1182,8 +1182,6 @@ function (find_jar VARIABLE)
      set(_jar_files)
      set(_jar_versions)
      set(_jar_paths
@@ -1932,10 +1944,10 @@ index b977d955ca..5ff835298d 100644
      set(_jar_doc "NOTSET")
  
 diff --git a/Utilities/cmcurl/CMakeLists.txt b/Utilities/cmcurl/CMakeLists.txt
-index 2c6a6e6a19..3a43da619a 100644
+index 5b9cdcb217..ab9a0454fb 100644
 --- a/Utilities/cmcurl/CMakeLists.txt
 +++ b/Utilities/cmcurl/CMakeLists.txt
-@@ -1566,43 +1566,6 @@ if(_curl_ca_bundle_supported)
+@@ -1649,43 +1649,6 @@ if(_curl_ca_bundle_supported)
    endif()
    mark_as_advanced(CURL_CA_PATH_SET)
  
@@ -1980,7 +1992,7 @@ index 2c6a6e6a19..3a43da619a 100644
    if(BUILD_CURL_EXE AND NOT CURL_CA_EMBED STREQUAL "")
      if(EXISTS "${CURL_CA_EMBED}")
 diff --git a/Utilities/cmlibarchive/CMakeLists.txt b/Utilities/cmlibarchive/CMakeLists.txt
-index e6ab5de99b..158a407c3e 100644
+index d094dc3753..78cfe39a6b 100644
 --- a/Utilities/cmlibarchive/CMakeLists.txt
 +++ b/Utilities/cmlibarchive/CMakeLists.txt
 @@ -44,11 +44,6 @@ ENDIF(NOT "${CMAKE_BUILD_TYPE_UPPER}"
