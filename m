From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] or-tools: move pybind11-protobuf package into or-tools
Date: Wed, 05 Nov 2025 10:54:19 +0000
Message-ID: <458786.patch.003d9f75c478@nixpkgs.nixlore.dev>
In-Reply-To: <458786@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786/commits/003d9f75c47842ea5c669cb219235d3fd5718eb2
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or-tools is the only consumer of this library, and
1910563bb3c0a76aae035d578a8c094c5646baa7 is already one instance of the
toplevel build being broken.

Absorb pybind11-protobuf into or-tools, and manage the pinning there. It
will also make it much easier to do the upcoming or-tools bump, which
will also change these version bounds.

pybind11-protobuf is not actually packaged in the version that or-tools
asks for, but trying to use that version showed it wants abseil from
2023, which has been removed from nixpkgs.
---
 .../add-install-target-for-cmake-builds.patch | 78 +++++++++++++++++++
 pkgs/by-name/or/or-tools/package.nix          | 10 ++-
 .../by-name/or/or-tools/pybind11-protobuf.nix | 60 ++++++++++++++
 .../add-install-target-for-cmake-builds.patch | 78 -------------------
 .../pybind11-protobuf/default.nix             | 60 --------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 7 files changed, 146 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/by-name/or/or-tools/add-install-target-for-cmake-builds.patch
 create mode 100644 pkgs/by-name/or/or-tools/pybind11-protobuf.nix
 delete mode 100644 pkgs/development/python-modules/pybind11-protobuf/add-install-target-for-cmake-builds.patch
 delete mode 100644 pkgs/development/python-modules/pybind11-protobuf/default.nix

diff --git a/pkgs/by-name/or/or-tools/add-install-target-for-cmake-builds.patch b/pkgs/by-name/or/or-tools/add-install-target-for-cmake-builds.patch
new file mode 100644
index 000000000000..62e8e13af539
--- /dev/null
+++ b/pkgs/by-name/or/or-tools/add-install-target-for-cmake-builds.patch
@@ -0,0 +1,78 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4ec0f64..48b619a 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -39,3 +39,54 @@ add_subdirectory(cmake/dependencies dependencies)
+ set(TOP_LEVEL_DIR ${CMAKE_CURRENT_LIST_DIR})
+ include_directories(${TOP_LEVEL_DIR} ${pybind11_INCLUDE_DIRS})
+ add_subdirectory(pybind11_protobuf)
++
++# ============================================================================
++
++# pybind11_protobuf CMake Config module
++include(CMakePackageConfigHelpers)
++configure_package_config_file(
++  ${CMAKE_CURRENT_SOURCE_DIR}/cmake/Config.cmake.in
++  "${CMAKE_CURRENT_BINARY_DIR}/pybind11_protobuf-config.cmake"
++  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/pybind11_protobuf
++  NO_CHECK_REQUIRED_COMPONENTS_MACRO)
++install(FILES "${CMAKE_CURRENT_BINARY_DIR}/pybind11_protobuf-config.cmake"
++        DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/pybind11_protobuf)
++
++# ============================================================================
++
++add_library(pybind11_protobuf::native ALIAS pybind11_native_proto_caster)
++
++install(
++  TARGETS pybind11_native_proto_caster
++  EXPORT pybind11_protobuf_native_targets
++  DESTINATION ${CMAKE_INSTALL_LIBDIR}
++  INCLUDES
++  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/pybind11_protobuf)
++install(
++  FILES pybind11_protobuf/native_proto_caster.h
++        pybind11_protobuf/check_unknown_fields.h
++        pybind11_protobuf/enum_type_caster.h
++        pybind11_protobuf/proto_caster_impl.h
++        pybind11_protobuf/proto_cast_util.h
++  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/pybind11_protobuf)
++install(
++  EXPORT pybind11_protobuf_native_targets
++  FILE pybind11_protobuf_native-targets.cmake
++  NAMESPACE pybind11_protobuf::
++  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/pybind11_protobuf)
++
++add_library(pybind11_protobuf::wrapped ALIAS pybind11_wrapped_proto_caster)
++
++install(
++  TARGETS pybind11_wrapped_proto_caster
++  EXPORT pybind11_protobuf_wrapped_targets
++  DESTINATION ${CMAKE_INSTALL_LIBDIR}
++  INCLUDES
++  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/pybind11_protobuf)
++install(FILES pybind11_protobuf/wrapped_proto_caster.h
++        DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/pybind11_protobuf)
++install(
++  EXPORT pybind11_protobuf_wrapped_targets
++  FILE pybind11_protobuf_wrapped-targets.cmake
++  NAMESPACE pybind11_protobuf::
++  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/pybind11_protobuf)
+diff --git a/cmake/Config.cmake.in b/cmake/Config.cmake.in
+new file mode 100644
+index 0000000..00dae69
+--- /dev/null
++++ b/cmake/Config.cmake.in
+@@ -0,0 +1,13 @@
++@PACKAGE_INIT@
++
++set(_pybind11_protobuf_supported_components native wrapped)
++
++foreach(_comp ${pybind11_protobuf_FIND_COMPONENTS})
++  if(NOT _comp IN_LIST _pybind11_protobuf_supported_components)
++    set(pybind11_protobuf_FOUND False)
++    set(pybind11_protobuf_NOT_FOUND_MESSAGE "Unsupported component: ${_comp}")
++  endif()
++endforeach()
++foreach(_comp ${_pybind11_protobuf_supported_components})
++  include("${CMAKE_CURRENT_LIST_DIR}/pybind11_protobuf_${_comp}-targets.cmake")
++endforeach()
diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index c8e9ba327ff1..da905c1f4a5d 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -1,4 +1,8 @@
 {
+  stdenv,
+  lib,
+  callPackage,
+
   abseil-cpp_202407,
   bzip2,
   cbc,
@@ -11,12 +15,10 @@
   gbenchmark,
   glpk,
   highs,
-  lib,
   pkg-config,
   protobuf_29,
   python3,
   re2,
-  stdenv,
   swig,
   unzip,
   zlib,
@@ -33,7 +35,9 @@ let
   abseil-cpp = abseil-cpp_202407;
   protobuf = protobuf_29.override { inherit abseil-cpp; };
   python-protobuf = python3.pkgs.protobuf5.override { inherit protobuf; };
-  pybind11-protobuf = python3.pkgs.pybind11-protobuf.override { protobuf_29 = protobuf; };
+  pybind11-protobuf = callPackage ./pybind11-protobuf.nix {
+    inherit (python3.pkgs) buildPythonPackage pybind11;
+  };
 
   # local revert of 58daf511687f191829238fc7f571e08dc9dedf56,
   # working around https://github.com/google/or-tools/issues/4911
diff --git a/pkgs/by-name/or/or-tools/pybind11-protobuf.nix b/pkgs/by-name/or/or-tools/pybind11-protobuf.nix
new file mode 100644
index 000000000000..b6074d995f32
--- /dev/null
+++ b/pkgs/by-name/or/or-tools/pybind11-protobuf.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cmake,
+  abseil-cpp_202407,
+  protobuf_29,
+  pybind11,
+  zlib,
+}:
+
+buildPythonPackage {
+  pname = "pybind11-protobuf";
+  version = "0-unstable-2025-02-10";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11_protobuf";
+    rev = "f02a2b7653bc50eb5119d125842a3870db95d251";
+    hash = "sha256-jlZcxQKYYYvTOGhk+0Sgtek4oKy6R1wDGiBOf2t+KiU=";
+  };
+
+  patches = [
+    # Rebase of the OpenSUSE patch: https://build.opensuse.org/projects/openSUSE:Factory/packages/pybind11_protobuf/files/0006-Add-install-target-for-CMake-builds.patch?expand=1
+    # on top of: https://github.com/pybind/pybind11_protobuf/pull/188/commits/5f0ac3d8c10cbb8b3b81063467c71085cd39624f
+    ./add-install-target-for-cmake-builds.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    abseil-cpp_202407
+    protobuf_29
+    pybind11
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_ABSEIL" true)
+    (lib.cmakeBool "USE_SYSTEM_PROTOBUF" true)
+    (lib.cmakeBool "USE_SYSTEM_PYBIND" true)
+
+    # The find_package calls are local to the dependencies subdirectory
+    (lib.cmakeBool "CMAKE_FIND_PACKAGE_TARGETS_GLOBAL" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Without it, Cmake prefers using Find-module which is mysteriously broken
+    # But the generated Config works
+    (lib.cmakeBool "CMAKE_FIND_PACKAGE_PREFER_CONFIG" true)
+  ];
+
+  meta = {
+    description = "Pybind11 bindings for Google's Protocol Buffers";
+    homepage = "https://github.com/pybind/pybind11_protobuf";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+}
diff --git a/pkgs/development/python-modules/pybind11-protobuf/add-install-target-for-cmake-builds.patch b/pkgs/development/python-modules/pybind11-protobuf/add-install-target-for-cmake-builds.patch
deleted file mode 100644
index 62e8e13af539..000000000000
--- a/pkgs/development/python-modules/pybind11-protobuf/add-install-target-for-cmake-builds.patch
+++ /dev/null
@@ -1,78 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 4ec0f64..48b619a 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -39,3 +39,54 @@ add_subdirectory(cmake/dependencies dependencies)
- set(TOP_LEVEL_DIR ${CMAKE_CURRENT_LIST_DIR})
- include_directories(${TOP_LEVEL_DIR} ${pybind11_INCLUDE_DIRS})
- add_subdirectory(pybind11_protobuf)
-+
-+# ============================================================================
-+
-+# pybind11_protobuf CMake Config module
-+include(CMakePackageConfigHelpers)
-+configure_package_config_file(
-+  ${CMAKE_CURRENT_SOURCE_DIR}/cmake/Config.cmake.in
-+  "${CMAKE_CURRENT_BINARY_DIR}/pybind11_protobuf-config.cmake"
-+  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/pybind11_protobuf
-+  NO_CHECK_REQUIRED_COMPONENTS_MACRO)
-+install(FILES "${CMAKE_CURRENT_BINARY_DIR}/pybind11_protobuf-config.cmake"
-+        DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/pybind11_protobuf)
-+
-+# ============================================================================
-+
-+add_library(pybind11_protobuf::native ALIAS pybind11_native_proto_caster)
-+
-+install(
-+  TARGETS pybind11_native_proto_caster
-+  EXPORT pybind11_protobuf_native_targets
-+  DESTINATION ${CMAKE_INSTALL_LIBDIR}
-+  INCLUDES
-+  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/pybind11_protobuf)
-+install(
-+  FILES pybind11_protobuf/native_proto_caster.h
-+        pybind11_protobuf/check_unknown_fields.h
-+        pybind11_protobuf/enum_type_caster.h
-+        pybind11_protobuf/proto_caster_impl.h
-+        pybind11_protobuf/proto_cast_util.h
-+  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/pybind11_protobuf)
-+install(
-+  EXPORT pybind11_protobuf_native_targets
-+  FILE pybind11_protobuf_native-targets.cmake
-+  NAMESPACE pybind11_protobuf::
-+  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/pybind11_protobuf)
-+
-+add_library(pybind11_protobuf::wrapped ALIAS pybind11_wrapped_proto_caster)
-+
-+install(
-+  TARGETS pybind11_wrapped_proto_caster
-+  EXPORT pybind11_protobuf_wrapped_targets
-+  DESTINATION ${CMAKE_INSTALL_LIBDIR}
-+  INCLUDES
-+  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/pybind11_protobuf)
-+install(FILES pybind11_protobuf/wrapped_proto_caster.h
-+        DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/pybind11_protobuf)
-+install(
-+  EXPORT pybind11_protobuf_wrapped_targets
-+  FILE pybind11_protobuf_wrapped-targets.cmake
-+  NAMESPACE pybind11_protobuf::
-+  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/pybind11_protobuf)
-diff --git a/cmake/Config.cmake.in b/cmake/Config.cmake.in
-new file mode 100644
-index 0000000..00dae69
---- /dev/null
-+++ b/cmake/Config.cmake.in
-@@ -0,0 +1,13 @@
-+@PACKAGE_INIT@
-+
-+set(_pybind11_protobuf_supported_components native wrapped)
-+
-+foreach(_comp ${pybind11_protobuf_FIND_COMPONENTS})
-+  if(NOT _comp IN_LIST _pybind11_protobuf_supported_components)
-+    set(pybind11_protobuf_FOUND False)
-+    set(pybind11_protobuf_NOT_FOUND_MESSAGE "Unsupported component: ${_comp}")
-+  endif()
-+endforeach()
-+foreach(_comp ${_pybind11_protobuf_supported_components})
-+  include("${CMAKE_CURRENT_LIST_DIR}/pybind11_protobuf_${_comp}-targets.cmake")
-+endforeach()
diff --git a/pkgs/development/python-modules/pybind11-protobuf/default.nix b/pkgs/development/python-modules/pybind11-protobuf/default.nix
deleted file mode 100644
index eb7c0aa0b072..000000000000
--- a/pkgs/development/python-modules/pybind11-protobuf/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  cmake,
-  abseil-cpp_202407, # downgrade, same reason as toplevel protobuf_29
-  protobuf_29,
-  pybind11,
-  zlib,
-}:
-
-buildPythonPackage {
-  pname = "pybind11-protobuf";
-  version = "0-unstable-2025-02-10";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "pybind";
-    repo = "pybind11_protobuf";
-    rev = "f02a2b7653bc50eb5119d125842a3870db95d251";
-    hash = "sha256-jlZcxQKYYYvTOGhk+0Sgtek4oKy6R1wDGiBOf2t+KiU=";
-  };
-
-  patches = [
-    # Rebase of the OpenSUSE patch: https://build.opensuse.org/projects/openSUSE:Factory/packages/pybind11_protobuf/files/0006-Add-install-target-for-CMake-builds.patch?expand=1
-    # on top of: https://github.com/pybind/pybind11_protobuf/pull/188/commits/5f0ac3d8c10cbb8b3b81063467c71085cd39624f
-    ./add-install-target-for-cmake-builds.patch
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    abseil-cpp_202407
-    protobuf_29
-    pybind11
-    zlib
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "USE_SYSTEM_ABSEIL" true)
-    (lib.cmakeBool "USE_SYSTEM_PROTOBUF" true)
-    (lib.cmakeBool "USE_SYSTEM_PYBIND" true)
-
-    # The find_package calls are local to the dependencies subdirectory
-    (lib.cmakeBool "CMAKE_FIND_PACKAGE_TARGETS_GLOBAL" true)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Without it, Cmake prefers using Find-module which is mysteriously broken
-    # But the generated Config works
-    (lib.cmakeBool "CMAKE_FIND_PACKAGE_PREFER_CONFIG" true)
-  ];
-
-  meta = {
-    description = "Pybind11 bindings for Google's Protocol Buffers";
-    homepage = "https://github.com/pybind/pybind11_protobuf";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ wegank ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7cf00fbaa665..860ccf50c2db 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -310,6 +310,7 @@ mapAliases {
   py-eth-sig-utils = throw "py-eth-sig-utils has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-04
   py-scrypt = scrypt; # added 2025-08-07
   py_stringmatching = throw "'py_stringmatching' has been renamed to/replaced by 'py-stringmatching'"; # Converted to throw 2025-10-29
+  pybind11-protobuf = throw "'pybind11-protobuf' was only used by or-tools, and with some overrides, so vendored in there until it's used in other places."; # Converted to throw 2025-11-06
   pycategories = throw "'pycategories' has been removed as it was broken and unmaintained"; # added 2025-11-08
   PyChromecast = throw "'PyChromecast' has been renamed to/replaced by 'pychromecast'"; # Converted to throw 2025-10-29
   pydns = throw "'pydns' has been renamed to/replaced by 'py3dns'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99e66e842b76..be47cdf5a250 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12766,8 +12766,6 @@ self: super: with self; {
 
   pybind11-abseil = callPackage ../development/python-modules/pybind11-abseil { };
 
-  pybind11-protobuf = callPackage ../development/python-modules/pybind11-protobuf { };
-
   pybind11-stubgen = callPackage ../development/python-modules/pybind11-stubgen { };
 
   pybindgen = callPackage ../development/python-modules/pybindgen { };
