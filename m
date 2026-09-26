From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] febio: 4.8 -> 4.13
Date: Sat, 26 Sep 2026 08:09:19 +0000
Message-ID: <567082.patch.f83c2fe93480@nixpkgs.nixlore.dev>
In-Reply-To: <567082@nixpkgs.nixlore.dev>
References: <567082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567082/commits/f83c2fe934805a41b0bb8b52ca49b03921ae65c8
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/febio/fix-cmake.patch        |  62 +--------
 pkgs/by-name/fe/febio/missing-includes.patch | 139 +++++++++++++++++++
 pkgs/by-name/fe/febio/package.nix            |  17 +--
 3 files changed, 148 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/fe/febio/missing-includes.patch

diff --git a/pkgs/by-name/fe/febio/fix-cmake.patch b/pkgs/by-name/fe/febio/fix-cmake.patch
index f3c0ddbd9409..95f4585faaa6 100644
--- a/pkgs/by-name/fe/febio/fix-cmake.patch
+++ b/pkgs/by-name/fe/febio/fix-cmake.patch
@@ -1,16 +1,8 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index c1bc953edf..f6aaf92fb5 100644
+index 2f05dc1..67ebb68 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -2,6 +2,7 @@
- set(CMAKE_CXX_STANDARD 14)
- set(CMAKE_CXX_STANDARD_REQUIRED ON)
- mark_as_advanced(FORCE CMAKE_INSTALL_PREFIX)
-+include(GNUInstallDirs)
- 
- project(FEBio)
- set(FEBIO_LIBS FEBioFluid FEBioLib FEBioMech FEBioMix FEBioOpt FECore NumCore FEAMR FEBioRVE FEImgLib)
-@@ -51,7 +52,7 @@
+@@ -49,7 +49,7 @@ function(findLib libName libDir libOut)
          find_library(TEMP NAMES ${libName}.lib ${ARGV3}.lib ${ARGV4}.lib ${ARGV5}.lib ${ARGV6}.lib
              PATHS ${${libDir}} NO_DEFAULT_PATH)
      else()
@@ -19,53 +11,3 @@ index c1bc953edf..f6aaf92fb5 100644
              PATHS ${${libDir}} NO_DEFAULT_PATH)
      endif()
      
-@@ -154,7 +155,7 @@
- ##### Find Source Files #####
- 
- macro(findHdrSrc name)
--	file(GLOB HDR_${name} "${name}/*.h")
-+	file(GLOB HDR_${name} "${name}/*.h" "${name}/*.hpp")
- 	file(GLOB SRC_${name} "${name}/*.cpp")
- endmacro()
- 
-@@ -171,8 +172,9 @@
- 
- macro(addLib name TYPE)
-     string(TOLOWER ${name} lname)
--	add_library(${lname} ${TYPE} ${HDR_${name}} ${SRC_${name}})
-+	add_library(${lname} ${TYPE} ${SRC_${name}})
- 	set_property(TARGET ${lname} PROPERTY AUTOGEN_BUILD_DIR ${CMAKE_BINARY_DIR}/CMakeFiles/AutoGen/${name}_autogen)
-+    target_sources(${lname} PUBLIC FILE_SET HEADERS TYPE HEADERS FILES ${HDR_${name}})
-     
-     if(NOT WIN32)
-         set_property(TARGET ${lname} PROPERTY POSITION_INDEPENDENT_CODE ON)
-@@ -181,6 +183,8 @@
-     if(APPLE)
-         target_link_libraries(${lname} PRIVATE "-undefined dynamic_lookup")
-     endif()
-+
-+    install(TARGETS ${lname} FILE_SET HEADERS)
- endmacro()
- 
- foreach(name IN LISTS FEBIO_LIBS)
-@@ -194,6 +198,7 @@
- ##### Set up executable compilation #####
- file(GLOB SOURCES "FEBio/*.cpp")
- add_executable (febio4 ${SOURCES})
-+install(TARGETS febio4)
- 
- if(WIN32)
-     target_compile_options(febio4 PRIVATE /openmp)
-@@ -269,7 +274,6 @@
- mark_as_advanced(EXTRA_INC)
- 
- ##### Setup includes, defnitions, and linking options #####
--include_directories(${PROJECT_SOURCE_DIR})
- 
- # Link LEVMAR
- if(USE_LEVMAR)
-@@ -438,3 +442,4 @@
-     file(WRITE ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/febio.xml "${filedata}")
- endif()
- 
-+install(FILES ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/febio.xml TYPE BIN)
diff --git a/pkgs/by-name/fe/febio/missing-includes.patch b/pkgs/by-name/fe/febio/missing-includes.patch
new file mode 100644
index 000000000000..3442e77e3f83
--- /dev/null
+++ b/pkgs/by-name/fe/febio/missing-includes.patch
@@ -0,0 +1,139 @@
+diff --git a/FEBioLib/getapppath.cpp b/FEBioLib/getapppath.cpp
+index 50b5d11..6a7d63a 100644
+--- a/FEBioLib/getapppath.cpp
++++ b/FEBioLib/getapppath.cpp
+@@ -28,6 +28,7 @@ SOFTWARE.*/
+ 
+ #include "stdafx.h"
+ #include "febio.h"
++#include <cstdint>
+ 
+ #ifdef WIN32
+ #include "windows.h"
+diff --git a/FECore/DomainDataRecord.cpp b/FECore/DomainDataRecord.cpp
+index 07e4a6f..ece21e8 100644
+--- a/FECore/DomainDataRecord.cpp
++++ b/FECore/DomainDataRecord.cpp
+@@ -28,6 +28,7 @@ SOFTWARE.*/
+ #include "FECoreKernel.h"
+ #include "FEModel.h"
+ #include "FEDomain.h"
++#include <algorithm>
+ 
+ //-----------------------------------------------------------------------------
+ void FEDomainDataRecord::SetData(const char* szexpr)
+diff --git a/FECore/XMLReader.cpp b/FECore/XMLReader.cpp
+index d3c292f..f1d619d 100644
+--- a/FECore/XMLReader.cpp
++++ b/FECore/XMLReader.cpp
+@@ -28,6 +28,7 @@ SOFTWARE.*/
+ #include <stdarg.h>
+ #include <fstream>
+ #include <sstream>
++#include <cstdint>
+ using namespace std;
+ 
+ //=============================================================================
+diff --git a/FECore/XMLReader.h b/FECore/XMLReader.h
+index a5db885..c08199f 100644
+--- a/FECore/XMLReader.h
++++ b/FECore/XMLReader.h
+@@ -33,6 +33,7 @@ SOFTWARE.*/
+ #include <stdexcept>
+ #include <assert.h>
+ #include "fecore_api.h"
++#include <cstdint>
+ 
+ //-------------------------------------------------------------------------
+ // forward declaration
+diff --git a/febcode/compiler.cpp b/febcode/compiler.cpp
+index a11c28a..a88b7d4 100644
+--- a/febcode/compiler.cpp
++++ b/febcode/compiler.cpp
+@@ -2,6 +2,8 @@
+ #include "scanner.h"
+ #include "parser.h"
+ #include "resolver.h"
++#include <algorithm>
++#include <cstdint>
+ 
+ using namespace febcode;
+ 
+diff --git a/febcode/modifier.cpp b/febcode/modifier.cpp
+index fd1e59e..0ec2a06 100644
+--- a/febcode/modifier.cpp
++++ b/febcode/modifier.cpp
+@@ -1,4 +1,5 @@
+ #include "modifier.h"
++#include <algorithm>
+ using namespace febcode;
+ 
+ ExprPtr Modifier::Call(const std::string& name, const std::vector<ExprPtr>& args) 
+diff --git a/febcode/program.h b/febcode/program.h
+index 2da791b..dba0467 100644
+--- a/febcode/program.h
++++ b/febcode/program.h
+@@ -1,6 +1,7 @@
+ #pragma once
+ #include "types.h"
+ #include "ast.h"
++#include <cstdint>
+ 
+ namespace febcode {
+ 
+diff --git a/febcode/simplifier.cpp b/febcode/simplifier.cpp
+index e58dc1a..8cd87ec 100644
+--- a/febcode/simplifier.cpp
++++ b/febcode/simplifier.cpp
+@@ -1,4 +1,5 @@
+ #include "simplifier.h"
++#include <algorithm>
+ using namespace febcode;
+ 
+ Simplifier::Simplifier(Program& prg) : Modifier(prg) 
+diff --git a/febcode/types.cpp b/febcode/types.cpp
+index 0ecdd04..4d89f36 100644
+--- a/febcode/types.cpp
++++ b/febcode/types.cpp
+@@ -1,4 +1,5 @@
+ #include "types.h"
++#include <algorithm>
+ using namespace febcode;
+ 
+ 
+diff --git a/febcode/types.h b/febcode/types.h
+index b564cf9..63e4650 100644
+--- a/febcode/types.h
++++ b/febcode/types.h
+@@ -7,6 +7,7 @@
+ #include <cstring>
+ #include <cmath>
+ #include <assert.h>
++#include <cstdint>
+ 
+ namespace febcode
+ {
+diff --git a/febcode/vm.cpp b/febcode/vm.cpp
+index f122fdb..82f29de 100644
+--- a/febcode/vm.cpp
++++ b/febcode/vm.cpp
+@@ -1,6 +1,7 @@
+ #include "vm.h"
+ #include <iostream>
+ #include <iomanip>
++#include <cstdint>
+ 
+ using namespace febcode;
+ 
+diff --git a/febcode/vm.h b/febcode/vm.h
+index 74a812e..b5eddd5 100644
+--- a/febcode/vm.h
++++ b/febcode/vm.h
+@@ -6,6 +6,7 @@
+ #include <cstring>
+ #include "compiler.h"
+ #include <assert.h>
++#include <cstdint>
+ 
+ namespace febcode
+ {
diff --git a/pkgs/by-name/fe/febio/package.nix b/pkgs/by-name/fe/febio/package.nix
index 96acb051ab6c..8e7ef57739ba 100644
--- a/pkgs/by-name/fe/febio/package.nix
+++ b/pkgs/by-name/fe/febio/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   replaceVars,
   cmake,
   ninja,
@@ -13,27 +12,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "FEBio";
-  version = "4.8";
+  version = "4.13";
 
   src = fetchFromGitHub {
     owner = "febiosoftware";
     repo = "FEBio";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x2QYnMMiGd2x2jvBMLBK7zdJv3yzYHkJ6a+0xes6OOk=";
+    hash = "sha256-yre9GWWHGKSI0SaXtJ0d+dxqmtMfpBA6vm+b6XmAssg=";
   };
 
   patches = [
-    # Fix library searching and installation
+    # Let findLib() also pick up shared libraries, not just static ones,
+    # so that MKL is found.
     (replaceVars ./fix-cmake.patch {
       so = stdenv.hostPlatform.extensions.sharedLibrary;
     })
 
-    # Fixed missing header include for strcpy
-    # https://github.com/febiosoftware/FEBio/pull/92
-    (fetchpatch2 {
-      url = "https://github.com/febiosoftware/FEBio/commit/ad9e80e2aa8737828855458a703822f578db2fd3.patch?full_index=1";
-      hash = "sha256-/uLnJB/oAwLQnsZtJnUlaAEpyZVLG6o2riRwwMCH8rI=";
-    })
+    # Add <cstdint> and <algorithm> includes that recent libstdc++ versions no
+    # longer pull in transitively.
+    ./missing-includes.patch
   ];
 
   cmakeFlags = lib.optionals mklSupport [
