From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/30] grpc: enable MinGW
Date: Thu, 08 Jan 2026 16:06:56 +0000
Message-ID: <478115.patch.31af71be046f@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/31af71be046fa886378a6df3deec762702c23305
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Apply MSYS2 patch for shared library exports
- Disable codegen/plugins when cross-compiling (target tools can't run on build host)
- Skip tests on cross builds
- Needed for Qt6 qtgrpc on MinGW
Refs: MSYS2 mingw-w64-grpc.
---
 .../003-fix-build-shared-libs-on-mingw.patch  | 179 ++++++++++++++++++
 ...grpc-plugin-support-when-codegen-off.patch |  21 ++
 pkgs/by-name/gr/grpc/package.nix              |  20 ++
 3 files changed, 220 insertions(+)
 create mode 100644 pkgs/by-name/gr/grpc/003-fix-build-shared-libs-on-mingw.patch
 create mode 100644 pkgs/by-name/gr/grpc/disable-grpc-plugin-support-when-codegen-off.patch

diff --git a/pkgs/by-name/gr/grpc/003-fix-build-shared-libs-on-mingw.patch b/pkgs/by-name/gr/grpc/003-fix-build-shared-libs-on-mingw.patch
new file mode 100644
index 000000000000..e77d0bc3097f
--- /dev/null
+++ b/pkgs/by-name/gr/grpc/003-fix-build-shared-libs-on-mingw.patch
@@ -0,0 +1,179 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -2141,20 +2141,22 @@
+   SOVERSION ${gRPC_CORE_SOVERSION}
+ )
+ 
+-if(WIN32 AND MSVC)
+-  set_target_properties(gpr PROPERTIES COMPILE_PDB_NAME "gpr"
+-    COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
+-  )
++if(WIN32)
+   if(BUILD_SHARED_LIBS)
+     target_compile_definitions(gpr
+     PRIVATE
+       "GPR_DLL_EXPORTS"
+     )
+   endif()
+-  if(gRPC_INSTALL)
+-    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/gpr.pdb
+-      DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
+-    )
++  if(MSVC)
++    set_target_properties(gpr PROPERTIES COMPILE_PDB_NAME "gpr"
++      COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
++    )
++    if(gRPC_INSTALL)
++      install(FILES ${CMAKE_CURRENT_BINARY_DIR}/gpr.pdb
++        DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
++      )
++    endif()
+   endif()
+ endif()
+ 
+@@ -3083,10 +3085,7 @@
+   SOVERSION ${gRPC_CORE_SOVERSION}
+ )
+ 
+-if(WIN32 AND MSVC)
+-  set_target_properties(grpc PROPERTIES COMPILE_PDB_NAME "grpc"
+-    COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
+-  )
++if(WIN32)
+   if(BUILD_SHARED_LIBS)
+     target_compile_definitions(grpc
+     PRIVATE
+@@ -3094,10 +3093,15 @@
+       "GPR_DLL_IMPORTS"
+     )
+   endif()
+-  if(gRPC_INSTALL)
+-    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/grpc.pdb
+-      DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
+-    )
++  if(MSVC)
++    set_target_properties(grpc PROPERTIES COMPILE_PDB_NAME "grpc"
++      COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
++    )
++    if(gRPC_INSTALL)
++      install(FILES ${CMAKE_CURRENT_BINARY_DIR}/grpc.pdb
++        DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
++      )
++    endif()
+   endif()
+ endif()
+ 
+@@ -3779,10 +3783,7 @@
+   SOVERSION ${gRPC_CORE_SOVERSION}
+ )
+ 
+-if(WIN32 AND MSVC)
+-  set_target_properties(grpc_unsecure PROPERTIES COMPILE_PDB_NAME "grpc_unsecure"
+-    COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
+-  )
++if(WIN32)
+   if(BUILD_SHARED_LIBS)
+     target_compile_definitions(grpc_unsecure
+     PRIVATE
+@@ -3790,10 +3791,15 @@
+       "GPR_DLL_IMPORTS"
+     )
+   endif()
+-  if(gRPC_INSTALL)
+-    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/grpc_unsecure.pdb
+-      DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
+-    )
++  if(MSVC)
++    set_target_properties(grpc_unsecure PROPERTIES COMPILE_PDB_NAME "grpc_unsecure"
++      COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
++    )
++    if(gRPC_INSTALL)
++      install(FILES ${CMAKE_CURRENT_BINARY_DIR}/grpc_unsecure.pdb
++        DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
++      )
++    endif()
+   endif()
+ endif()
+ 
+@@ -3810,6 +3816,7 @@
+     ${_gRPC_XXHASH_INCLUDE_DIR}
+     ${_gRPC_ZLIB_INCLUDE_DIR}
+ )
++find_package(OpenSSL REQUIRED)
+ target_link_libraries(grpc_unsecure
+   ${_gRPC_ALLTARGETS_LIBRARIES}
+   upb_mini_descriptor_lib
+@@ -3834,6 +3841,8 @@
+   ${_gRPC_CARES_LIBRARIES}
+   gpr
+   ${_gRPC_ADDRESS_SORTING_LIBRARIES}
++  grpc
++  OpenSSL::SSL
+ )
+ if(_gRPC_PLATFORM_IOS OR _gRPC_PLATFORM_MAC)
+   target_link_libraries(grpc_unsecure "-framework CoreFoundation")
+ endif()
+
+@@ -4644,10 +4653,7 @@
+   SOVERSION ${gRPC_CPP_SOVERSION}
+ )
+ 
+-if(WIN32 AND MSVC)
+-  set_target_properties(grpc++ PROPERTIES COMPILE_PDB_NAME "grpc++"
+-    COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
+-  )
++if(WIN32)
+   if(BUILD_SHARED_LIBS)
+     target_compile_definitions(grpc++
+     PRIVATE
+@@ -4656,10 +4662,15 @@
+       "GRPC_DLL_IMPORTS"
+     )
+   endif()
+-  if(gRPC_INSTALL)
+-    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/grpc++.pdb
+-      DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
+-    )
++  if(MSVC)
++    set_target_properties(grpc++ PROPERTIES COMPILE_PDB_NAME "grpc++"
++      COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
++    )
++    if(gRPC_INSTALL)
++      install(FILES ${CMAKE_CURRENT_BINARY_DIR}/grpc++.pdb
++        DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
++      )
++    endif()
+   endif()
+ endif()
+ 
+@@ -5390,10 +5401,7 @@
+   SOVERSION ${gRPC_CPP_SOVERSION}
+ )
+ 
+-if(WIN32 AND MSVC)
+-  set_target_properties(grpc++_unsecure PROPERTIES COMPILE_PDB_NAME "grpc++_unsecure"
+-    COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
+-  )
++if(WIN32)
+   if(BUILD_SHARED_LIBS)
+     target_compile_definitions(grpc++_unsecure
+     PRIVATE
+@@ -5402,10 +5410,15 @@
+       "GRPC_DLL_IMPORTS"
+     )
+   endif()
+-  if(gRPC_INSTALL)
+-    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/grpc++_unsecure.pdb
+-      DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
+-    )
++  if(MSVC)
++    set_target_properties(grpc++_unsecure PROPERTIES COMPILE_PDB_NAME "grpc++_unsecure"
++      COMPILE_PDB_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
++    )
++    if(gRPC_INSTALL)
++      install(FILES ${CMAKE_CURRENT_BINARY_DIR}/grpc++_unsecure.pdb
++        DESTINATION ${gRPC_INSTALL_LIBDIR} OPTIONAL
++      )
++    endif()
+   endif()
+ endif()
diff --git a/pkgs/by-name/gr/grpc/disable-grpc-plugin-support-when-codegen-off.patch b/pkgs/by-name/gr/grpc/disable-grpc-plugin-support-when-codegen-off.patch
new file mode 100644
index 000000000000..329d12c7f325
--- /dev/null
+++ b/pkgs/by-name/gr/grpc/disable-grpc-plugin-support-when-codegen-off.patch
@@ -0,0 +1,21 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -6329,6 +6329,8 @@
+ endif()
+ 
+ 
++if(gRPC_BUILD_CODEGEN)
++
+ add_library(grpc_plugin_support
+   src/compiler/cpp_generator.cc
+   src/compiler/csharp_generator.cc
+@@ -6426,6 +6428,8 @@
+   )
+ endif()
+ 
++endif()
++
+ 
+ # grpcpp_channelz doesn't build with protobuf-lite
+ # See https://github.com/grpc/grpc/issues/19473
+
diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index 2763b6a619f6..5da14710b965 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -50,6 +50,12 @@ stdenv.mkDerivation rec {
       hash = "sha256-Lm0GQsz/UjBbXXEE14lT0dcRzVmCKycrlrdBJj+KLu8=";
     })
   ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    ./003-fix-build-shared-libs-on-mingw.patch
+  ]
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    ./disable-grpc-plugin-support-when-codegen-off.patch
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # fix build of 1.63.0 and newer on darwin: https://github.com/grpc/grpc/issues/36654
     ./dynamic-lookup-darwin.patch
@@ -81,7 +87,16 @@ stdenv.mkDerivation rec {
     "-DgRPC_ABSL_PROVIDER=package"
     "-DBUILD_SHARED_LIBS=ON"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # MinGW needs explicit symbol exports when producing DLLs. MSYS2 uses
+    # `-Wl,--export-all-symbols`; CMake’s built-in knob is equivalent.
+    "-DCMAKE_WINDOWS_EXPORT_ALL_SYMBOLS=ON"
+    "-DCMAKE_DLL_NAME_WITH_SOVERSION=ON"
+  ]
   ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    # When cross-compiling, grpc's codegen/plugin binaries are build-machine tools.
+    # Building them for the target can fail to link against protoc compiler internals.
+    "-DgRPC_BUILD_CODEGEN=OFF"
     "-D_gRPC_PROTOBUF_PROTOC_EXECUTABLE=${buildPackages.protobuf}/bin/protoc"
     "-D_gRPC_CPP_PLUGIN=${buildPackages.grpc}/bin/grpc_cpp_plugin"
   ]
@@ -105,6 +120,11 @@ stdenv.mkDerivation rec {
   # basel BUILD file on case-insensitive filesystems.
   preConfigure = ''
     rm -vf BUILD
+  ''
+  + lib.optionalString stdenv.hostPlatform.isMinGW ''
+    # MinGW: ensure DLLs export symbols so dependent targets can link against
+    # their import libraries. (MSYS2 uses the same flag.)
+    export NIX_LDFLAGS+=" --export-all-symbols"
   '';
 
   # When natively compiling, grpc_cpp_plugin is executed from the build directory,
