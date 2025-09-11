From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] cmake: undo `fixCmakeFiles` changes in release engineering files
Date: Thu, 11 Sep 2025 19:52:12 +0000
Message-ID: <442167.patch.0940b4cfda7b@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/0940b4cfda7b14f260fbee3f5f6aaa531b545018
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don’t run CMake’s CI or its release scripts.
---
 .../cm/cmake/remove-impure-search-paths.patch | 257 ------------------
 1 file changed, 257 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
index 1c3a26bfb318..915847e7de05 100644
--- a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
+++ b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
@@ -1,232 +1,3 @@
-diff --git a/.gitlab/ci/configure_debian12_aarch64_ninja.cmake b/.gitlab/ci/configure_debian12_aarch64_ninja.cmake
-index b53382280b..2e2c9ad365 100644
---- a/.gitlab/ci/configure_debian12_aarch64_ninja.cmake
-+++ b/.gitlab/ci/configure_debian12_aarch64_ninja.cmake
-@@ -39,21 +39,21 @@
- set(CMake_TEST_FindGTest "ON" CACHE BOOL "")
- set(CMake_TEST_FindGTK2 "ON" CACHE BOOL "")
- set(CMake_TEST_FindHDF5 "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_MPICH_C_COMPILER "/usr/bin/h5pcc.mpich" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_MPICH_C_COMPILER "/var/empty/bin/h5pcc.mpich" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_MPICH_C_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_MPICH_CXX_COMPILER "/usr/bin/h5c++.mpich" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_MPICH_CXX_COMPILER "/var/empty/bin/h5c++.mpich" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_MPICH_CXX_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_MPICH_Fortran_COMPILER "/usr/bin/h5pfc.mpich" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_MPICH_Fortran_COMPILER "/var/empty/bin/h5pfc.mpich" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_MPICH_Fortran_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_OpenMPI_C_COMPILER "/usr/bin/h5pcc.openmpi" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_OpenMPI_C_COMPILER "/var/empty/bin/h5pcc.openmpi" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_OpenMPI_C_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_OpenMPI_CXX_COMPILER "/usr/bin/h5c++.openmpi" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_OpenMPI_CXX_COMPILER "/var/empty/bin/h5c++.openmpi" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_OpenMPI_CXX_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_OpenMPI_Fortran_COMPILER "/usr/bin/h5pfc.openmpi" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_OpenMPI_Fortran_COMPILER "/var/empty/bin/h5pfc.openmpi" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_OpenMPI_Fortran_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_Serial_C_COMPILER "/usr/bin/h5cc" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_Serial_CXX_COMPILER "/usr/bin/h5c++" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_Serial_Fortran_COMPILER "/usr/bin/h5fc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_C_COMPILER "/var/empty/bin/h5cc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_CXX_COMPILER "/var/empty/bin/h5c++" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_Fortran_COMPILER "/var/empty/bin/h5fc" CACHE FILEPATH "")
- set(CMake_TEST_FindIconv "ON" CACHE BOOL "")
- set(CMake_TEST_FindICU "ON" CACHE BOOL "")
- set(CMake_TEST_FindImageMagick "ON" CACHE BOOL "")
-@@ -105,7 +105,7 @@
- set(CMake_TEST_IPO_WORKS_C "ON" CACHE BOOL "")
- set(CMake_TEST_IPO_WORKS_CXX "ON" CACHE BOOL "")
- set(CMake_TEST_IPO_WORKS_Fortran "ON" CACHE BOOL "")
--set(CMake_TEST_JQ "/usr/bin/jq" CACHE PATH "")
-+set(CMake_TEST_JQ "/var/empty/bin/jq" CACHE PATH "")
- set(CMake_TEST_Qt5 "ON" CACHE BOOL "")
- set(CMake_TEST_TLS_VERIFY_URL "https://gitlab.kitware.com" CACHE STRING "")
- set(CMake_TEST_TLS_VERIFY_URL_BAD "https://badtls-expired.kitware.com" CACHE STRING "")
-diff --git a/.gitlab/ci/configure_debian12_iwyu.cmake b/.gitlab/ci/configure_debian12_iwyu.cmake
-index 37ccbf455d..75ab1cf578 100644
---- a/.gitlab/ci/configure_debian12_iwyu.cmake
-+++ b/.gitlab/ci/configure_debian12_iwyu.cmake
-@@ -2,6 +2,6 @@
- set(CMake_IWYU_OPTIONS "-DCMAKE_IWYU_FORWARD_STD_HASH" CACHE STRING "")
- # Uncomment to diagnose IWYU problems as needed.
- #set(CMake_IWYU_VERBOSE ON CACHE BOOL "")
--set(IWYU_COMMAND "/usr/bin/include-what-you-use-15" CACHE FILEPATH "")
-+set(IWYU_COMMAND "/var/empty/bin/include-what-you-use-15" CACHE FILEPATH "")
- 
- include("${CMAKE_CURRENT_LIST_DIR}/configure_common.cmake")
-diff --git a/.gitlab/ci/configure_debian12_makefiles_clang.cmake b/.gitlab/ci/configure_debian12_makefiles_clang.cmake
-index 9bd6275145..dbf6439341 100644
---- a/.gitlab/ci/configure_debian12_makefiles_clang.cmake
-+++ b/.gitlab/ci/configure_debian12_makefiles_clang.cmake
-@@ -2,7 +2,7 @@
- set(CMake_TEST_CXX_STANDARDS "98;11;14;17;20;23" CACHE STRING "")
- 
- if (NOT "$ENV{CMAKE_CI_NIGHTLY}" STREQUAL "")
--  set(CMake_TEST_IAR_TOOLCHAINS "/opt/iarsystems" CACHE PATH "")
-+  set(CMake_TEST_IAR_TOOLCHAINS "/var/empty/iarsystems" CACHE PATH "")
-   set(CMake_TEST_TICLANG_TOOLCHAINS "$ENV{CI_PROJECT_DIR}/.gitlab/ticlang" CACHE PATH "")
- endif()
- 
-diff --git a/.gitlab/ci/configure_debian12_ninja_clang.cmake b/.gitlab/ci/configure_debian12_ninja_clang.cmake
-index 1a8e192da3..29625f113a 100644
---- a/.gitlab/ci/configure_debian12_ninja_clang.cmake
-+++ b/.gitlab/ci/configure_debian12_ninja_clang.cmake
-@@ -1,5 +1,5 @@
- if (NOT "$ENV{CMAKE_CI_NIGHTLY}" STREQUAL "")
--  set(CMake_TEST_IAR_TOOLCHAINS "/opt/iarsystems" CACHE PATH "")
-+  set(CMake_TEST_IAR_TOOLCHAINS "/var/empty/iarsystems" CACHE PATH "")
-   set(CMake_TEST_TICLANG_TOOLCHAINS "$ENV{CI_PROJECT_DIR}/.gitlab/ticlang" CACHE PATH "")
- endif()
- 
-diff --git a/.gitlab/ci/configure_debian12_ninja_common.cmake b/.gitlab/ci/configure_debian12_ninja_common.cmake
-index 3022725255..4150d5b8e2 100644
---- a/.gitlab/ci/configure_debian12_ninja_common.cmake
-+++ b/.gitlab/ci/configure_debian12_ninja_common.cmake
-@@ -35,21 +35,21 @@
- set(CMake_TEST_FindGTest "ON" CACHE BOOL "")
- set(CMake_TEST_FindGTK2 "ON" CACHE BOOL "")
- set(CMake_TEST_FindHDF5 "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_MPICH_C_COMPILER "/usr/bin/h5pcc.mpich" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_MPICH_C_COMPILER "/var/empty/bin/h5pcc.mpich" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_MPICH_C_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_MPICH_CXX_COMPILER "/usr/bin/h5c++.mpich" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_MPICH_CXX_COMPILER "/var/empty/bin/h5c++.mpich" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_MPICH_CXX_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_MPICH_Fortran_COMPILER "/usr/bin/h5pfc.mpich" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_MPICH_Fortran_COMPILER "/var/empty/bin/h5pfc.mpich" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_MPICH_Fortran_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_OpenMPI_C_COMPILER "/usr/bin/h5pcc.openmpi" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_OpenMPI_C_COMPILER "/var/empty/bin/h5pcc.openmpi" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_OpenMPI_C_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_OpenMPI_CXX_COMPILER "/usr/bin/h5c++.openmpi" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_OpenMPI_CXX_COMPILER "/var/empty/bin/h5c++.openmpi" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_OpenMPI_CXX_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_OpenMPI_Fortran_COMPILER "/usr/bin/h5pfc.openmpi" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_OpenMPI_Fortran_COMPILER "/var/empty/bin/h5pfc.openmpi" CACHE FILEPATH "")
- set(CMake_TEST_FindHDF5_OpenMPI_Fortran_COMPILER_EXPLICIT "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_Serial_C_COMPILER "/usr/bin/h5cc" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_Serial_CXX_COMPILER "/usr/bin/h5c++" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_Serial_Fortran_COMPILER "/usr/bin/h5fc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_C_COMPILER "/var/empty/bin/h5cc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_CXX_COMPILER "/var/empty/bin/h5c++" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_Fortran_COMPILER "/var/empty/bin/h5fc" CACHE FILEPATH "")
- set(CMake_TEST_FindIconv "ON" CACHE BOOL "")
- set(CMake_TEST_FindICU "ON" CACHE BOOL "")
- set(CMake_TEST_FindImageMagick "ON" CACHE BOOL "")
-@@ -105,7 +105,7 @@
- set(CMake_TEST_IPO_WORKS_C "ON" CACHE BOOL "")
- set(CMake_TEST_IPO_WORKS_CXX "ON" CACHE BOOL "")
- set(CMake_TEST_IPO_WORKS_Fortran "ON" CACHE BOOL "")
--set(CMake_TEST_JQ "/usr/bin/jq" CACHE PATH "")
-+set(CMake_TEST_JQ "/var/empty/bin/jq" CACHE PATH "")
- set(CMake_TEST_Qt5 "ON" CACHE BOOL "")
- set(CMake_TEST_TLS_VERIFY_URL "https://gitlab.kitware.com" CACHE STRING "")
- set(CMake_TEST_TLS_VERIFY_URL_BAD "https://badtls-expired.kitware.com" CACHE STRING "")
-diff --git a/.gitlab/ci/configure_debian12_ninja_multi_symlinked.cmake b/.gitlab/ci/configure_debian12_ninja_multi_symlinked.cmake
-index 646dac8c5f..c4bad3c255 100644
---- a/.gitlab/ci/configure_debian12_ninja_multi_symlinked.cmake
-+++ b/.gitlab/ci/configure_debian12_ninja_multi_symlinked.cmake
-@@ -1,5 +1,5 @@
- if (NOT "$ENV{CMAKE_CI_NIGHTLY}" STREQUAL "")
--  set(CMake_TEST_IAR_TOOLCHAINS "/opt/iarsystems" CACHE PATH "")
-+  set(CMake_TEST_IAR_TOOLCHAINS "/var/empty/iarsystems" CACHE PATH "")
- endif()
- 
- include("${CMAKE_CURRENT_LIST_DIR}/configure_symlinked_common.cmake")
-diff --git a/.gitlab/ci/configure_fedora42_common.cmake b/.gitlab/ci/configure_fedora42_common.cmake
-index dee78abfe7..1e773e0816 100644
---- a/.gitlab/ci/configure_fedora42_common.cmake
-+++ b/.gitlab/ci/configure_fedora42_common.cmake
-@@ -1,6 +1,6 @@
- set(BUILD_CursesDialog ON CACHE BOOL "")
- set(BUILD_QtDialog ON CACHE BOOL "")
--set(CMake_TEST_JQ "/usr/bin/jq" CACHE PATH "")
-+set(CMake_TEST_JQ "/var/empty/bin/jq" CACHE PATH "")
- set(CMake_TEST_JSON_SCHEMA ON CACHE BOOL "")
- 
- include("${CMAKE_CURRENT_LIST_DIR}/configure_common.cmake")
-diff --git a/.gitlab/ci/configure_fedora42_common_clang.cmake b/.gitlab/ci/configure_fedora42_common_clang.cmake
-index a4ae3f3f30..ff96c80c9d 100644
---- a/.gitlab/ci/configure_fedora42_common_clang.cmake
-+++ b/.gitlab/ci/configure_fedora42_common_clang.cmake
-@@ -1,4 +1,4 @@
--set(CMAKE_Fortran_COMPILER "/usr/bin/flang-new" CACHE FILEPATH "")
-+set(CMAKE_Fortran_COMPILER "/var/empty/bin/flang-new" CACHE FILEPATH "")
- set(CMAKE_Fortran_COMPILER_ID "LLVMFlang" CACHE STRING "")
- set(CMAKE_Fortran_COMPILER_SUPPORTS_F90 "1" CACHE BOOL "")
- 
-diff --git a/.gitlab/ci/configure_fedora42_common_lfortran.cmake b/.gitlab/ci/configure_fedora42_common_lfortran.cmake
-index 48469e2378..f8d8130a96 100644
---- a/.gitlab/ci/configure_fedora42_common_lfortran.cmake
-+++ b/.gitlab/ci/configure_fedora42_common_lfortran.cmake
-@@ -1,4 +1,4 @@
--set(CMAKE_Fortran_COMPILER "/usr/bin/lfortran" CACHE FILEPATH "")
-+set(CMAKE_Fortran_COMPILER "/var/empty/bin/lfortran" CACHE FILEPATH "")
- set(CMAKE_Fortran_COMPILER_ID "LFortran" CACHE STRING "")
- set(CMAKE_Fortran_COMPILER_SUPPORTS_F90 "1" CACHE BOOL "")
- 
-diff --git a/.gitlab/ci/configure_fedora42_makefiles.cmake b/.gitlab/ci/configure_fedora42_makefiles.cmake
-index e84dcbd646..926501865a 100644
---- a/.gitlab/ci/configure_fedora42_makefiles.cmake
-+++ b/.gitlab/ci/configure_fedora42_makefiles.cmake
-@@ -35,17 +35,17 @@
- set(CMake_TEST_FindGTest "ON" CACHE BOOL "")
- set(CMake_TEST_FindGTK2 "ON" CACHE BOOL "")
- set(CMake_TEST_FindHDF5 "ON" CACHE BOOL "")
--set(CMake_TEST_FindHDF5_MPICH_C_COMPILER "/usr/lib64/mpich/bin/h5pcc" CACHE FILEPATH "")
--# set(CMake_TEST_FindHDF5_MPICH_CXX_COMPILER "/usr/lib64/mpich/bin/h5pc++" CACHE FILEPATH "") # h5pc++ does not exist
--set(CMake_TEST_FindHDF5_MPICH_ENVMOD "PATH=path_list_prepend:/usr/lib64/mpich/bin;LD_LIBRARY_PATH=path_list_prepend:/usr/lib64/mpich/lib" CACHE STRING "")
--set(CMake_TEST_FindHDF5_MPICH_Fortran_COMPILER "/usr/lib64/mpich/bin/h5pfc" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_OpenMPI_C_COMPILER "/usr/lib64/openmpi/bin/h5pcc" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_OpenMPI_ENVMOD "PATH=path_list_prepend:/usr/lib64/openmpi/bin;LD_LIBRARY_PATH=path_list_prepend:/usr/lib64/openmpi/lib" CACHE STRING "")
--# set(CMake_TEST_FindHDF5_OpenMPI_CXX_COMPILER "/usr/lib64/openmpi/bin/h5pc++" CACHE FILEPATH "") # h5pc++ does not exist
--set(CMake_TEST_FindHDF5_OpenMPI_Fortran_COMPILER "/usr/lib64/openmpi/bin/h5pfc" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_Serial_C_COMPILER "/usr/bin/h5cc" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_Serial_CXX_COMPILER "/usr/bin/h5c++" CACHE FILEPATH "")
--set(CMake_TEST_FindHDF5_Serial_Fortran_COMPILER "/usr/bin/h5fc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_MPICH_C_COMPILER "/var/empty/lib64/mpich/bin/h5pcc" CACHE FILEPATH "")
-+# set(CMake_TEST_FindHDF5_MPICH_CXX_COMPILER "/var/empty/lib64/mpich/bin/h5pc++" CACHE FILEPATH "") # h5pc++ does not exist
-+set(CMake_TEST_FindHDF5_MPICH_ENVMOD "PATH=path_list_prepend:/var/empty/lib64/mpich/bin;LD_LIBRARY_PATH=path_list_prepend:/var/empty/lib64/mpich/lib" CACHE STRING "")
-+set(CMake_TEST_FindHDF5_MPICH_Fortran_COMPILER "/var/empty/lib64/mpich/bin/h5pfc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_OpenMPI_C_COMPILER "/var/empty/lib64/openmpi/bin/h5pcc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_OpenMPI_ENVMOD "PATH=path_list_prepend:/var/empty/lib64/openmpi/bin;LD_LIBRARY_PATH=path_list_prepend:/var/empty/lib64/openmpi/lib" CACHE STRING "")
-+# set(CMake_TEST_FindHDF5_OpenMPI_CXX_COMPILER "/var/empty/lib64/openmpi/bin/h5pc++" CACHE FILEPATH "") # h5pc++ does not exist
-+set(CMake_TEST_FindHDF5_OpenMPI_Fortran_COMPILER "/var/empty/lib64/openmpi/bin/h5pfc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_C_COMPILER "/var/empty/bin/h5cc" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_CXX_COMPILER "/var/empty/bin/h5c++" CACHE FILEPATH "")
-+set(CMake_TEST_FindHDF5_Serial_Fortran_COMPILER "/var/empty/bin/h5fc" CACHE FILEPATH "")
- set(CMake_TEST_FindIconv "ON" CACHE BOOL "")
- set(CMake_TEST_FindICU "ON" CACHE BOOL "")
- set(CMake_TEST_FindImageMagick "ON" CACHE BOOL "")
-@@ -64,7 +64,7 @@
- set(CMake_TEST_FindMPI_C "ON" CACHE BOOL "")
- set(CMake_TEST_FindMPI_CXX "ON" CACHE BOOL "")
- set(CMake_TEST_FindMPI_Fortran "ON" CACHE BOOL "")
--set(CMake_TEST_FindMPI_ENVMOD "PATH=path_list_prepend:/usr/lib64/mpich/bin;LD_LIBRARY_PATH=path_list_prepend:/usr/lib64/mpich/lib;FI_PROVIDER=set:tcp" CACHE STRING "")
-+set(CMake_TEST_FindMPI_ENVMOD "PATH=path_list_prepend:/var/empty/lib64/mpich/bin;LD_LIBRARY_PATH=path_list_prepend:/var/empty/lib64/mpich/lib;FI_PROVIDER=set:tcp" CACHE STRING "")
- set(CMake_TEST_FindMPI "ON" CACHE BOOL "")
- set(CMake_TEST_FindODBC "ON" CACHE BOOL "")
- set(CMake_TEST_FindOpenACC "ON" CACHE BOOL "")
-diff --git a/.gitlab/ci/ctest_standalone.cmake b/.gitlab/ci/ctest_standalone.cmake
-index a55ab6cc29..43eba478dd 100644
---- a/.gitlab/ci/ctest_standalone.cmake
-+++ b/.gitlab/ci/ctest_standalone.cmake
-@@ -26,7 +26,7 @@
- if("$ENV{CMAKE_CI_BOOTSTRAP}")
-   set(CTEST_CONFIGURE_COMMAND "\"${CTEST_SOURCE_DIRECTORY}/bootstrap\" --parallel=${nproc}")
- elseif("$ENV{CMAKE_CONFIGURATION}" MATCHES "extdeps")
--  set(CTEST_CONFIGURE_COMMAND "/opt/extdeps/bin/cmake -C \"${initial_cache}\" -G \"${CTEST_CMAKE_GENERATOR}\" \"${CTEST_SOURCE_DIRECTORY}\"")
-+  set(CTEST_CONFIGURE_COMMAND "/var/empty/extdeps/bin/cmake -C \"${initial_cache}\" -G \"${CTEST_CMAKE_GENERATOR}\" \"${CTEST_SOURCE_DIRECTORY}\"")
- endif()
- 
- # Configure the project.
-diff --git a/.gitlab/ci/env_fedora42_makefiles.cmake b/.gitlab/ci/env_fedora42_makefiles.cmake
-index 722c10ea16..a6b18b7e84 100644
---- a/.gitlab/ci/env_fedora42_makefiles.cmake
-+++ b/.gitlab/ci/env_fedora42_makefiles.cmake
-@@ -1,1 +1,1 @@
--set(ENV{MY_RUBY_HOME} "/usr/local/rvm/rubies/ruby-3.3.8")
-+set(ENV{MY_RUBY_HOME} "/var/empty/local/rvm/rubies/ruby-3.3.8")
 diff --git a/Auxiliary/bash-completion/CMakeLists.txt b/Auxiliary/bash-completion/CMakeLists.txt
 index 93b6ffd0e3..71d4dc9bb3 100644
 --- a/Auxiliary/bash-completion/CMakeLists.txt
@@ -3276,34 +3047,6 @@ index 7f9e7f00d7..c6c026eb89 100644
    set(fixup_exe "\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/bin/cmake-gui${CMAKE_EXECUTABLE_SUFFIX}")
    if(APPLE)
      set(fixup_exe "\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/MacOS/CMake")
-diff --git a/Utilities/Release/sunos/sparc64/toolchain.cmake b/Utilities/Release/sunos/sparc64/toolchain.cmake
-index 94471fe01c..32ef5a3c0b 100644
---- a/Utilities/Release/sunos/sparc64/toolchain.cmake
-+++ b/Utilities/Release/sunos/sparc64/toolchain.cmake
-@@ -1,6 +1,6 @@
- set(CMAKE_SYSTEM_NAME SunOS)
- set(CMAKE_SYSTEM_VERSION 5.10)
- set(CMAKE_SYSTEM_PROCESSOR sparc64)
--set(CMAKE_SYSROOT /opt/cross/sysroot/sparc64-sun-solaris2.10)
--set(CMAKE_C_COMPILER /opt/cross/bin/sparc64-sun-solaris2.10-gcc)
--set(CMAKE_CXX_COMPILER /opt/cross/bin/sparc64-sun-solaris2.10-g++)
-+set(CMAKE_SYSROOT /var/empty/cross/sysroot/sparc64-sun-solaris2.10)
-+set(CMAKE_C_COMPILER /var/empty/cross/bin/sparc64-sun-solaris2.10-gcc)
-+set(CMAKE_CXX_COMPILER /var/empty/cross/bin/sparc64-sun-solaris2.10-g++)
-diff --git a/Utilities/Release/sunos/x86_64/toolchain.cmake b/Utilities/Release/sunos/x86_64/toolchain.cmake
-index 0954291099..8f18f0457d 100644
---- a/Utilities/Release/sunos/x86_64/toolchain.cmake
-+++ b/Utilities/Release/sunos/x86_64/toolchain.cmake
-@@ -1,6 +1,6 @@
- set(CMAKE_SYSTEM_NAME SunOS)
- set(CMAKE_SYSTEM_VERSION 5.10)
- set(CMAKE_SYSTEM_PROCESSOR x86_64)
--set(CMAKE_SYSROOT /opt/cross/sysroot/x86_64-pc-solaris2.10)
--set(CMAKE_C_COMPILER /opt/cross/bin/x86_64-pc-solaris2.10-gcc)
--set(CMAKE_CXX_COMPILER /opt/cross/bin/x86_64-pc-solaris2.10-g++)
-+set(CMAKE_SYSROOT /var/empty/cross/sysroot/x86_64-pc-solaris2.10)
-+set(CMAKE_C_COMPILER /var/empty/cross/bin/x86_64-pc-solaris2.10-gcc)
-+set(CMAKE_CXX_COMPILER /var/empty/cross/bin/x86_64-pc-solaris2.10-g++)
 diff --git a/Utilities/cmcurl/CMakeLists.txt b/Utilities/cmcurl/CMakeLists.txt
 index 8ff651fd90..9f1e183d2e 100644
 --- a/Utilities/cmcurl/CMakeLists.txt
