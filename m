From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hdf5-fortran: remove references to gcc-wrapper from runtime enclosure
Date: Thu, 10 Dec 2026 12:01:17 +0000
Message-ID: <600310.patch.c735ea18e01e@nixpkgs.nixlore.dev>
In-Reply-To: <600310@nixpkgs.nixlore.dev>
References: <600310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600310/commits/c735ea18e01ef17ea86bdac86bedbc67705db50a
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5/package.nix              |  1 +
 pkgs/by-name/hd/hdf5/reproducible-build.patch | 38 ++++++++++++++-----
 2 files changed, 30 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
index 1f42733f6a43..28fdaee5a486 100644
--- a/pkgs/by-name/hd/hdf5/package.nix
+++ b/pkgs/by-name/hd/hdf5/package.nix
@@ -203,6 +203,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     moveToOutput "bin/h5cc" "''${!outputDev}"
     moveToOutput "bin/h5c++" "''${!outputDev}"
+    moveToOutput "bin/h5fc" "''${!outputDev}"
   '';
 
   meta = {
diff --git a/pkgs/by-name/hd/hdf5/reproducible-build.patch b/pkgs/by-name/hd/hdf5/reproducible-build.patch
index 4fef32d5f67c..bf925d3704fe 100644
--- a/pkgs/by-name/hd/hdf5/reproducible-build.patch
+++ b/pkgs/by-name/hd/hdf5/reproducible-build.patch
@@ -1,5 +1,5 @@
 diff --git a/src/H5build_settings.cmake.c.in b/src/H5build_settings.cmake.c.in
-index 69f36b5..fcb0946 100644
+index 69f36b533c1..0bab5ee1979 100644
 --- a/src/H5build_settings.cmake.c.in
 +++ b/src/H5build_settings.cmake.c.in
 @@ -23,7 +23,7 @@ const char H5build_settings[]=
@@ -29,8 +29,19 @@ index 69f36b5..fcb0946 100644
      "                       CPPFLAGS: @CPPFLAGS@\n"
      "                    H5_CPPFLAGS: @H5_CPPFLAGS@\n"
      "                    AM_CPPFLAGS: @AM_CPPFLAGS@\n"
-@@ -72,7 +72,7 @@ const char H5build_settings[]=
-     "               Module Directory: @H5_FORTRAN_MODULE_DIR@\n"
+@@ -63,16 +63,16 @@ const char H5build_settings[]=
+     "\n"
+     "\n"
+     "                        Fortran: @HDF5_BUILD_FORTRAN@\n"
+-    "               Fortran Compiler: @H5_FORTRAN_COMPILER@\n"
++    "               Fortran Compiler: \n"
+     "                  Fortran Flags: @CMAKE_Fortran_FLAGS@ @HDF5_BUILD_MODE_Fortran_FLAGS@\n"
+     "               H5 Fortran Flags: @HDF5_CMAKE_Fortran_FLAGS@\n"
+     "               AM Fortran Flags: @AM_FCFLAGS@\n"
+     "         Shared Fortran Library: @H5_FORTRAN_SHARED_LIB@\n"
+     "         Static Fortran Library: @H5_FORTRAN_STATIC_LIB@\n"
+-    "               Module Directory: @H5_FORTRAN_MODULE_DIR@\n"
++    "               Module Directory: \n"
      "\n"
      "                            C++: @HDF5_BUILD_CPP_LIB@\n"
 -    "                   C++ Compiler: @H5_CPP_COMPILER@\n"
@@ -39,7 +50,7 @@ index 69f36b5..fcb0946 100644
      "                   H5 C++ Flags: @HDF5_CMAKE_CXX_FLAGS@\n"
      "                   AM C++ Flags: @AM_CXXFLAGS@\n"
 diff --git a/src/libhdf5.settings.in b/src/libhdf5.settings.in
-index 60aabcc..5dcad7c 100644
+index 60aabcca8fb..3c0ee1549cd 100644
 --- a/src/libhdf5.settings.in
 +++ b/src/libhdf5.settings.in
 @@ -6,7 +6,7 @@ General Information:
@@ -47,7 +58,7 @@ index 60aabcc..5dcad7c 100644
                    Configured on: @CONFIG_DATE@
                    Configured by: @CMAKE_GENERATOR@
 -                    Host system: @CMAKE_HOST_SYSTEM@
-+                    Host system: 
++                    Host system:
                Uname information: @CMAKE_SYSTEM_NAME@
                         Byte sex: @BYTESEX@
               Installation point: @CMAKE_INSTALL_PREFIX@
@@ -56,25 +67,34 @@ index 60aabcc..5dcad7c 100644
                       AM_LDFLAGS: @AM_LDFLAGS@
                  Extra libraries: @LINK_LIBS_SETTINGS@
 -                       Archiver: @CMAKE_AR@
-+                       Archiver: 
++                       Archiver:
                         AR_FLAGS:
 -                         Ranlib: @CMAKE_RANLIB@
-+                         Ranlib: 
++                         Ranlib:
  
  Languages:
  ----------
                                C: YES
 -                     C Compiler: @CMAKE_C_COMPILER@ @CMAKE_C_COMPILER_VERSION@
-+                     C Compiler: 
++                     C Compiler:
                         CPPFLAGS: @CPPFLAGS@
                      H5_CPPFLAGS: @H5_CPPFLAGS@
                      AM_CPPFLAGS: @AM_CPPFLAGS@
+@@ -45,7 +45,7 @@ Languages:
+                Static C Library: @H5_ENABLE_STATIC_LIB@
+ 
+                         Fortran: @HDF5_BUILD_FORTRAN@
+-               Fortran Compiler: @H5_FORTRAN_COMPILER@
++               Fortran Compiler:
+                   Fortran Flags: @CMAKE_Fortran_FLAGS@ @HDF5_BUILD_MODE_Fortran_FLAGS@
+                H5 Fortran Flags: @HDF5_CMAKE_Fortran_FLAGS@
+                AM Fortran Flags: @AM_FCFLAGS@
 @@ -54,7 +54,7 @@ Languages:
                 Module Directory: @H5_FORTRAN_MODULE_DIR@
  
                              C++: @HDF5_BUILD_CPP_LIB@
 -                   C++ Compiler: @H5_CPP_COMPILER@
-+                   C++ Compiler: 
++                   C++ Compiler:
                        C++ Flags: @CMAKE_CXX_FLAGS@ @HDF5_BUILD_MODE_CXX_FLAGS@
                     H5 C++ Flags: @HDF5_CMAKE_CXX_FLAGS@
                     AM C++ Flags: @AM_CXXFLAGS@
