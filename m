From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_18: drop
Date: Fri, 20 Nov 2026 19:21:49 +0000
Message-ID: <590970.patch.ed9e90f57ce9@nixpkgs.nixlore.dev>
In-Reply-To: <590970@nixpkgs.nixlore.dev>
References: <590970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590970/commits/ed9e90f57ce99ffb811c3d3f464f83cb0b9295db
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llvm/18/clang/gnu-install-dirs.patch      |  71 --
 .../compilers/llvm/18/clang/purity.patch      |  25 -
 .../compiler-rt/X86-support-extension.patch   |  21 -
 .../compiler-rt/armv6-scudo-libatomic.patch   |  65 --
 .../llvm/18/compiler-rt/normalize-var.patch   |  16 -
 .../llvm/18/lld/gnu-install-dirs.patch        |  15 -
 .../18/lld/initialize-symbol-fields.patch     | 102 --
 .../backport-ParseTrieEntries-fixes.patch     | 124 ---
 .../llvm/18/lldb/gnu-install-dirs.patch       |  68 --
 ...n-__linkedit-entries-to-pointer-size.patch | 946 ------------------
 .../llvm/backport-darwin-triple-parsing.patch |  34 -
 .../backport-minimal-arm64e_x1-support.patch  | 205 ----
 ...correct-std-template-specializations.patch | 231 -----
 .../llvm/18/llvm/gnu-install-dirs-polly.patch |  13 -
 .../llvm/18/llvm/gnu-install-dirs.patch       | 137 ---
 ...-script-runner-set-dyld-library-path.patch |  12 -
 .../llvm-lit-cfg-add-libs-to-dylib-path.patch |  80 --
 ...extapi-separate-arch-name-enum-label.patch | 123 ---
 ...polly-lit-cfg-add-libs-to-dylib-path.patch |  24 -
 .../18/mlir/mlir-add-include-cstdint.patch    |  28 -
 .../mlir/mlir-tablegen-imported-target.patch  |  49 -
 .../llvm/18/openmp/fix-find-tool.patch        |  17 -
 .../llvm/18/openmp/run-lit-directly.patch     |   0
 .../compilers/llvm/19/clang/purity.patch      |  25 +
 .../compiler-rt/X86-support-extension.patch   |  21 +
 .../llvm/19/compiler-rt/normalize-var.patch   |  16 +
 .../llvm/19/lld/gnu-install-dirs.patch        |  15 +
 .../backport-ParseTrieEntries-fixes.patch     | 124 +++
 .../llvm/19/lldb/gnu-install-dirs.patch       |  68 ++
 ...n-__linkedit-entries-to-pointer-size.patch | 946 ++++++++++++++++++
 .../llvm/backport-darwin-triple-parsing.patch |  34 +
 ...correct-std-template-specializations.patch | 231 +++++
 .../llvm/19/llvm/gnu-install-dirs-polly.patch |  13 +
 .../llvm/19/llvm/gnu-install-dirs.patch       | 137 +++
 ...-script-runner-set-dyld-library-path.patch |  12 +
 .../llvm-lit-cfg-add-libs-to-dylib-path.patch |  80 ++
 ...extapi-separate-arch-name-enum-label.patch | 123 +++
 ...polly-lit-cfg-add-libs-to-dylib-path.patch |  24 +
 .../llvm/19/openmp/run-lit-directly.patch     |   0
 .../compilers/llvm/common/clang/default.nix   |  22 +-
 .../compilers/llvm/common/common-let.nix      |  13 +-
 .../llvm/common/compiler-rt/default.nix       |  55 +-
 .../compilers/llvm/common/default.nix         |   5 +-
 .../compilers/llvm/common/lld/default.nix     |  16 +-
 .../compilers/llvm/common/lldb/default.nix    |   7 +-
 .../lldb/lldb-add-include-cstdint.patch       |  16 -
 .../compilers/llvm/common/llvm/default.nix    | 280 +++---
 .../llvm/llvm-add-include-cstdint.patch       |  27 -
 .../compilers/llvm/common/openmp/default.nix  |   7 +-
 .../compilers/llvm/common/patches.nix         |  64 +-
 pkgs/development/compilers/llvm/default.nix   |   1 -
 pkgs/top-level/aliases.nix                    |   7 +-
 pkgs/top-level/all-packages.nix               |   7 -
 53 files changed, 2038 insertions(+), 2764 deletions(-)
 delete mode 100644 pkgs/development/compilers/llvm/18/clang/gnu-install-dirs.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/clang/purity.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/compiler-rt/X86-support-extension.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/compiler-rt/armv6-scudo-libatomic.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/compiler-rt/normalize-var.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/lld/gnu-install-dirs.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/lld/initialize-symbol-fields.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/lldb/backport-ParseTrieEntries-fixes.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/lldb/gnu-install-dirs.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/align-__linkedit-entries-to-pointer-size.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/backport-darwin-triple-parsing.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/backport-minimal-arm64e_x1-support.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/get-rid-of-incorrect-std-template-specializations.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs-polly.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/lit-shell-script-runner-set-dyld-library-path.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/llvm-textapi-separate-arch-name-enum-label.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/llvm/polly-lit-cfg-add-libs-to-dylib-path.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/mlir/mlir-add-include-cstdint.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/mlir/mlir-tablegen-imported-target.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/openmp/fix-find-tool.patch
 delete mode 100644 pkgs/development/compilers/llvm/18/openmp/run-lit-directly.patch
 create mode 100644 pkgs/development/compilers/llvm/19/clang/purity.patch
 create mode 100644 pkgs/development/compilers/llvm/19/compiler-rt/X86-support-extension.patch
 create mode 100644 pkgs/development/compilers/llvm/19/compiler-rt/normalize-var.patch
 create mode 100644 pkgs/development/compilers/llvm/19/lld/gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/llvm/19/lldb/backport-ParseTrieEntries-fixes.patch
 create mode 100644 pkgs/development/compilers/llvm/19/lldb/gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/align-__linkedit-entries-to-pointer-size.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/backport-darwin-triple-parsing.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/get-rid-of-incorrect-std-template-specializations.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/gnu-install-dirs-polly.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/lit-shell-script-runner-set-dyld-library-path.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/llvm-textapi-separate-arch-name-enum-label.patch
 create mode 100644 pkgs/development/compilers/llvm/19/llvm/polly-lit-cfg-add-libs-to-dylib-path.patch
 create mode 100644 pkgs/development/compilers/llvm/19/openmp/run-lit-directly.patch
 delete mode 100644 pkgs/development/compilers/llvm/common/lldb/lldb-add-include-cstdint.patch
 delete mode 100644 pkgs/development/compilers/llvm/common/llvm/llvm-add-include-cstdint.patch

diff --git a/pkgs/development/compilers/llvm/18/clang/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/clang/gnu-install-dirs.patch
deleted file mode 100644
index 9517df973ad0..000000000000
--- a/pkgs/development/compilers/llvm/18/clang/gnu-install-dirs.patch
+++ /dev/null
@@ -1,71 +0,0 @@
-diff --git a/cmake/modules/AddClang.cmake b/cmake/modules/AddClang.cmake
-index 75b0080f6715..c895b884cd27 100644
---- a/cmake/modules/AddClang.cmake
-+++ b/cmake/modules/AddClang.cmake
-@@ -119,8 +119,8 @@ macro(add_clang_library name)
-         install(TARGETS ${lib}
-           COMPONENT ${lib}
-           ${export_to_clangtargets}
--          LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX}
--          ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX}
-+          LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
-+          ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
-           RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
- 
-         if (NOT LLVM_ENABLE_IDE)
-diff --git a/lib/Headers/CMakeLists.txt b/lib/Headers/CMakeLists.txt
-index f2b0c5cddcbb..52f37fc368ce 100644
---- a/lib/Headers/CMakeLists.txt
-+++ b/lib/Headers/CMakeLists.txt
-@@ -473,6 +473,7 @@ add_header_target("windows-resource-headers" ${windows_only_files})
- add_header_target("utility-resource-headers" ${utility_files})
- 
- get_clang_resource_dir(header_install_dir SUBDIR include)
-+set(header_install_dir ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}/clang/${CLANG_VERSION_MAJOR}/include)
- 
- #############################################################
- # Install rules for the catch-all clang-resource-headers target
-diff --git a/tools/libclang/CMakeLists.txt b/tools/libclang/CMakeLists.txt
-index 4f23065a2472..6a0f55991e24 100644
---- a/tools/libclang/CMakeLists.txt
-+++ b/tools/libclang/CMakeLists.txt
-@@ -234,7 +234,7 @@ foreach(PythonVersion ${CLANG_PYTHON_BINDINGS_VERSIONS})
-           COMPONENT
-             libclang-python-bindings
-           DESTINATION
--            "lib${LLVM_LIBDIR_SUFFIX}/python${PythonVersion}/site-packages")
-+            "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}/python${PythonVersion}/site-packages")
- endforeach()
- if(NOT LLVM_ENABLE_IDE)
-   add_custom_target(libclang-python-bindings)
-diff --git a/tools/scan-build-py/CMakeLists.txt b/tools/scan-build-py/CMakeLists.txt
-index 3aca22c0b0a8..3115353e3fe3 100644
---- a/tools/scan-build-py/CMakeLists.txt
-+++ b/tools/scan-build-py/CMakeLists.txt
-@@ -88,7 +88,7 @@ foreach(lib ${LibScanbuild})
-                      DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/lib/libscanbuild/${lib})
-   list(APPEND Depends ${CMAKE_BINARY_DIR}/lib/libscanbuild/${lib})
-   install(FILES lib/libscanbuild/${lib}
--          DESTINATION lib${CLANG_LIBDIR_SUFFIX}/libscanbuild
-+          DESTINATION "${CMAKE_INSTALL_LIBDIR}/libscanbuild"
-           COMPONENT scan-build-py)
- endforeach()
- 
-@@ -106,7 +106,7 @@ foreach(resource ${LibScanbuildResources})
-                      DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/lib/libscanbuild/resources/${resource})
-   list(APPEND Depends ${CMAKE_BINARY_DIR}/lib/libscanbuild/resources/${resource})
-   install(FILES lib/libscanbuild/resources/${resource}
--          DESTINATION lib${CLANG_LIBDIR_SUFFIX}/libscanbuild/resources
-+          DESTINATION "${CMAKE_INSTALL_LIBDIR}/libscanbuild/resources"
-           COMPONENT scan-build-py)
- endforeach()
- 
-@@ -122,7 +122,7 @@ foreach(lib ${LibEar})
-                      DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/lib/libear/${lib})
-   list(APPEND Depends ${CMAKE_BINARY_DIR}/lib/libear/${lib})
-   install(FILES lib/libear/${lib}
--          DESTINATION lib${CLANG_LIBDIR_SUFFIX}/libear
-+          DESTINATION "${CMAKE_INSTALL_LIBDIR}/libear"
-           COMPONENT scan-build-py)
- endforeach()
- 
diff --git a/pkgs/development/compilers/llvm/18/clang/purity.patch b/pkgs/development/compilers/llvm/18/clang/purity.patch
deleted file mode 100644
index 5ce14a3479a0..000000000000
--- a/pkgs/development/compilers/llvm/18/clang/purity.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 4add81bba40dcec62c4ea4481be8e35ac53e89d8 Mon Sep 17 00:00:00 2001
-From: Will Dietz <w@wdtz.org>
-Date: Thu, 18 May 2017 11:56:12 -0500
-Subject: [PATCH] "purity" patch for 5.0
-
----
- lib/Driver/ToolChains/Gnu.cpp | 3 ---
- 1 file changed, 3 deletions(-)
-
-diff --git a/lib/Driver/ToolChains/Gnu.cpp b/lib/Driver/ToolChains/Gnu.cpp
-index fe3c0191bb..c6a482bece 100644
---- a/lib/Driver/ToolChains/Gnu.cpp
-+++ b/lib/Driver/ToolChains/Gnu.cpp
-@@ -446,9 +446,6 @@ void tools::gnutools::Linker::ConstructJob(Compilation &C, const JobAction &JA,
-                            ToolChain.isPIEDefault(Args));
-       if (IsPIE)
-         CmdArgs.push_back("-pie");
--      CmdArgs.push_back("-dynamic-linker");
--      CmdArgs.push_back(Args.MakeArgString(Twine(D.DyldPrefix) +
--                                           ToolChain.getDynamicLinker(Args)));
-     }
-   }
- 
--- 
-2.11.0
diff --git a/pkgs/development/compilers/llvm/18/compiler-rt/X86-support-extension.patch b/pkgs/development/compilers/llvm/18/compiler-rt/X86-support-extension.patch
deleted file mode 100644
index 07013e5a6825..000000000000
--- a/pkgs/development/compilers/llvm/18/compiler-rt/X86-support-extension.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/lib/builtins/CMakeLists.txt b/lib/builtins/CMakeLists.txt
-index 3a66dd9c3fb..7efc85d9f9f 100644
---- a/lib/builtins/CMakeLists.txt
-+++ b/lib/builtins/CMakeLists.txt
-@@ -348,4 +348,8 @@ if (NOT MSVC)
- 
-+  set(i486_SOURCES ${i386_SOURCES})
-+  set(i586_SOURCES ${i386_SOURCES})
-+  set(i686_SOURCES ${i386_SOURCES})
-+
-   if (WIN32)
-     set(i386_SOURCES
-       ${i386_SOURCES}
-@@ -723,6 +723,7 @@ else ()
-   endif()
- 
-   foreach (arch ${BUILTIN_SUPPORTED_ARCH})
-+      message("arch: ${arch}")
-     if (CAN_TARGET_${arch})
-       # For ARM archs, exclude any VFP builtins if VFP is not supported
-       if (${arch} MATCHES "^(arm|armhf|armv7|armv7s|armv7k|armv7m|armv7em)$")
diff --git a/pkgs/development/compilers/llvm/18/compiler-rt/armv6-scudo-libatomic.patch b/pkgs/development/compilers/llvm/18/compiler-rt/armv6-scudo-libatomic.patch
deleted file mode 100644
index c4da700fea63..000000000000
--- a/pkgs/development/compilers/llvm/18/compiler-rt/armv6-scudo-libatomic.patch
+++ /dev/null
@@ -1,65 +0,0 @@
-From a56bb19a9dc303a50ef12d83cd24c2395bf81076 Mon Sep 17 00:00:00 2001
-From: Ben Wolsieffer <benwolsieffer@gmail.com>
-Date: Wed, 7 Dec 2022 21:25:46 -0500
-Subject: [PATCH] [scudo][standalone] Use CheckAtomic to decide to link to
- libatomic
-
-Standalone scudo uses the atomic operation builtin functions, which require
-linking to libatomic on some platforms. Currently, this is done in an ad-hoc
-manner. MIPS platforms always link to libatomic, and the tests are always linked
-to it as well. libatomic is required on base ARMv6 (but not ARMv6K), but it is
-currently not linked, causing the build to fail.
-
-This patch replaces this ad-hoc logic with the CheckAtomic CMake module already
-used in other parts of LLVM. The CheckAtomic module checks whether std::atomic
-requires libatomic, which is not strictly the same as checking the atomic
-builtins, but should have the same results as far as I know. If this is
-problematic, a custom version of CheckAtomic could be used to specifically test
-the builtins.
----
- compiler-rt/lib/scudo/standalone/CMakeLists.txt       | 7 +++++++
- compiler-rt/lib/scudo/standalone/tests/CMakeLists.txt | 4 +---
- 2 files changed, 8 insertions(+), 3 deletions(-)
-
-diff --git a/lib/scudo/standalone/CMakeLists.txt b/lib/scudo/standalone/CMakeLists.txt
-index ae5c354768c8..eb27374ca520 100644
---- a/lib/scudo/standalone/CMakeLists.txt
-+++ b/lib/scudo/standalone/CMakeLists.txt
-@@ -1,5 +1,8 @@
- add_compiler_rt_component(scudo_standalone)
- 
-+include(DetermineGCCCompatible)
-+include(CheckAtomic)
-+
- include_directories(../.. include)
- 
- set(SCUDO_CFLAGS)
-@@ -34,6 +37,10 @@ list(APPEND SCUDO_LINK_FLAGS -Wl,-z,defs,-z,now,-z,relro)
- 
- list(APPEND SCUDO_LINK_FLAGS -ffunction-sections -fdata-sections -Wl,--gc-sections)
- 
-+if(HAVE_CXX_ATOMICS_WITH_LIB OR HAVE_CXX_ATOMICS64_WITH_LIB)
-+  list(APPEND SCUDO_LINK_FLAGS -latomic)
-+endif()
-+
- # We don't use the C++ standard library, so avoid including it by mistake.
- append_list_if(COMPILER_RT_HAS_NOSTDLIBXX_FLAG -nostdlib++ SCUDO_LINK_FLAGS)
- append_list_if(CXX_SUPPORTS_UNWINDLIB_NONE_FLAG --unwindlib=none SCUDO_LINK_FLAGS)
-diff --git a/lib/scudo/standalone/tests/CMakeLists.txt b/lib/scudo/standalone/tests/CMakeLists.txt
-index 8200cd2588b3..73b3e9403c35 100644
---- a/lib/scudo/standalone/tests/CMakeLists.txt
-+++ b/lib/scudo/standalone/tests/CMakeLists.txt
-@@ -39,9 +39,7 @@ set(SCUDO_UNITTEST_LINK_FLAGS
-   ${COMPILER_RT_UNWINDER_LINK_LIBS}
-   ${SANITIZER_TEST_CXX_LIBRARIES})
- list(APPEND SCUDO_UNITTEST_LINK_FLAGS -pthread -no-pie)
--# Linking against libatomic is required with some compilers
--check_library_exists(atomic __atomic_load_8 "" COMPILER_RT_HAS_LIBATOMIC)
--if (COMPILER_RT_HAS_LIBATOMIC)
-+if (HAVE_CXX_ATOMICS_WITH_LIB OR HAVE_CXX_ATOMICS64_WITH_LIB)
-   list(APPEND SCUDO_UNITTEST_LINK_FLAGS -latomic)
- endif()
- 
--- 
-2.38.1
-
diff --git a/pkgs/development/compilers/llvm/18/compiler-rt/normalize-var.patch b/pkgs/development/compilers/llvm/18/compiler-rt/normalize-var.patch
deleted file mode 100644
index 2b25fd4a0744..000000000000
--- a/pkgs/development/compilers/llvm/18/compiler-rt/normalize-var.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/cmake/Modules/CompilerRTUtils.cmake b/cmake/Modules/CompilerRTUtils.cmake
-index 4c85551d7766..297d7a47c54b 100644
---- a/cmake/Modules/CompilerRTUtils.cmake
-+++ b/cmake/Modules/CompilerRTUtils.cmake
-@@ -328,8 +328,9 @@ macro(load_llvm_config)
-     endif()
-   endif()
- 
--  set(LLVM_LIBRARY_OUTPUT_INTDIR
--    ${LLVM_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX})
-+  get_filename_component(LLVM_LIBRARY_OUTPUT_INTDIR
-+    ${LLVM_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX}
-+    REALPATH)
- 
-   set(LLVM_MAIN_SRC_DIR "${LLVM_MAIN_SRC_DIR_DEFAULT}" CACHE PATH "Path to LLVM source tree")
-   message(STATUS "LLVM_MAIN_SRC_DIR: \"${LLVM_MAIN_SRC_DIR}\"")
diff --git a/pkgs/development/compilers/llvm/18/lld/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/lld/gnu-install-dirs.patch
deleted file mode 100644
index 6c73a240ab6d..000000000000
--- a/pkgs/development/compilers/llvm/18/lld/gnu-install-dirs.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/cmake/modules/AddLLD.cmake b/cmake/modules/AddLLD.cmake
-index d3924f7243d4..42a7cd62281c 100644
---- a/cmake/modules/AddLLD.cmake
-+++ b/cmake/modules/AddLLD.cmake
-@@ -18,8 +18,8 @@ macro(add_lld_library name)
-     install(TARGETS ${name}
-       COMPONENT ${name}
-       ${export_to_lldtargets}
--      LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX}
--      ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX}
-+      LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
-+      ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
-       RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
- 
-     if (${ARG_SHARED} AND NOT CMAKE_CONFIGURATION_TYPES)
diff --git a/pkgs/development/compilers/llvm/18/lld/initialize-symbol-fields.patch b/pkgs/development/compilers/llvm/18/lld/initialize-symbol-fields.patch
deleted file mode 100644
index af4593d3dfd7..000000000000
--- a/pkgs/development/compilers/llvm/18/lld/initialize-symbol-fields.patch
+++ /dev/null
@@ -1,102 +0,0 @@
-From 4d5dffb59420df29cc3b419a7fc90834aed7f7a9 Mon Sep 17 00:00:00 2001
-From: Fangrui Song <i@maskray.me>
-Date: Sat, 16 May 2026 21:38:18 +0000
-Subject: [PATCH] [ELF] Initialize Symbol fields in the constructor instead of
- via memset (#198129)
-
-`initSectionsAndLocalSyms` and `makeDefined` memset the storage to zero
-and then placement-new a Symbol-derived object into it. Placement new
-begins a new object's lifetime. The standard does not seem to guarantee
-the memset bytes carry into members the constructor leaves
-uninitialized.
-
-lld built by GCC 16 can make Valgrind report reads of Symbol::flags
-(via getSymSectionIndex during finalizeSections) as uses of
-uninitialized values (ClangBuiltLinux/linux#2162).
-
-This patch reinstates the per-field initialization that commit
-778742760534 ("[ELF] Avoid redundant assignment to Symbol fields. NFC")
-had replaced with a bulk memset.
-
-(cherry picked from commit 905a88b923433eb8cd83677ea55bee82eb9ba498)
-
-Squashed with 070e505ce21d ("[LLD][ELF] Add missing initialization of
-Symbol `used` member.") and rebased onto 18.1.8, which has a different
-set of Symbol bitfields.
----
---- a/ELF/InputFiles.cpp
-+++ b/ELF/InputFiles.cpp
-@@ -1134,7 +1134,6 @@
-   if (!firstGlobal)
-     return;
-   SymbolUnion *locals = makeThreadLocalN<SymbolUnion>(firstGlobal);
--  memset(locals, 0, sizeof(SymbolUnion) * firstGlobal);
- 
-   ArrayRef<Elf_Sym> eSyms = this->getELFSyms<ELFT>();
-   for (size_t i = 0, end = firstGlobal; i != end; ++i) {
-@@ -1165,7 +1164,6 @@
-     else
-       new (symbols[i]) Defined(this, name, STB_LOCAL, eSym.st_other, type,
-                                eSym.st_value, eSym.st_size, sec);
--    symbols[i]->partition = 1;
-     symbols[i]->isUsedInRegularObj = true;
-   }
- }
---- a/ELF/Symbols.h
-+++ b/ELF/Symbols.h
-@@ -112,7 +112,7 @@
-   uint8_t symbolKind;
- 
-   // The partition whose dynamic symbol table contains this symbol's definition.
--  uint8_t partition;
-+  uint8_t partition = 1;
- 
-   // True if this symbol is preemptible at load time.
-   uint8_t isPreemptible : 1;
-@@ -254,8 +254,13 @@
-   Symbol(Kind k, InputFile *file, StringRef name, uint8_t binding,
-          uint8_t stOther, uint8_t type)
-       : file(file), nameData(name.data()), nameSize(name.size()), type(type),
--        binding(binding), stOther(stOther), symbolKind(k), exportDynamic(false),
--        archSpecificBit(false) {}
-+        binding(binding), stOther(stOther), symbolKind(k), isPreemptible(false),
-+        isUsedInRegularObj(false), used(false), exportDynamic(false),
-+        inDynamicList(false), referenced(false), referencedAfterWrap(false),
-+        traced(false), hasVersionSuffix(false), isInIplt(false),
-+        gotInIgot(false), folded(false), archSpecificBit(false),
-+        scriptDefined(false), dsoDefined(false), dsoProtected(false),
-+        versionScriptAssigned(false), thunkAccessed(false) {}
- 
-   void overwrite(Symbol &sym, Kind k) const {
-     if (sym.traced)
-@@ -307,18 +312,18 @@
- 
-   // Temporary flags used to communicate which symbol entries need PLT and GOT
-   // entries during postScanRelocations();
--  std::atomic<uint16_t> flags;
-+  std::atomic<uint16_t> flags = 0;
- 
-   // A symAux index used to access GOT/PLT entry indexes. This is allocated in
-   // postScanRelocations().
--  uint32_t auxIdx;
--  uint32_t dynsymIndex;
-+  uint32_t auxIdx = 0;
-+  uint32_t dynsymIndex = 0;
- 
-   // If `file` is SharedFile (for SharedSymbol or copy-relocated Defined), this
-   // represents the Verdef index within the input DSO, which will be converted
-   // to a Verneed index in the output. Otherwise, this represents the Verdef
-   // index (VER_NDX_LOCAL, VER_NDX_GLOBAL, or a named version).
--  uint16_t versionId;
-+  uint16_t versionId = 0;
-   uint8_t versionScriptAssigned : 1;
- 
-   // True if targeted by a range extension thunk.
-@@ -550,7 +555,6 @@
- 
- template <typename... T> Defined *makeDefined(T &&...args) {
-   auto *sym = getSpecificAllocSingleton<SymbolUnion>().Allocate();
--  memset(sym, 0, sizeof(Symbol));
-   auto &s = *new (reinterpret_cast<Defined *>(sym)) Defined(std::forward<T>(args)...);
-   return &s;
- }
diff --git a/pkgs/development/compilers/llvm/18/lldb/backport-ParseTrieEntries-fixes.patch b/pkgs/development/compilers/llvm/18/lldb/backport-ParseTrieEntries-fixes.patch
deleted file mode 100644
index f165c7e9ebbe..000000000000
--- a/pkgs/development/compilers/llvm/18/lldb/backport-ParseTrieEntries-fixes.patch
+++ /dev/null
@@ -1,124 +0,0 @@
-diff --git a/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp b/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
-index 2c7005449f..e0c426afa0 100644
---- a/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
-+++ b/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
-@@ -137,6 +137,14 @@
- using namespace lldb_private;
- using namespace llvm::MachO;
- 
-+/// Upper bound on the length of a symbol name assembled from export-trie edge
-+/// labels.  A corrupt trie can encode an edge label whose terminator is far
-+/// away in the trie data, so a single label is many megabytes long; appending
-+/// it to the running name would otherwise request an unbounded allocation.  No
-+/// legitimate symbol name comes close to this size.  Also 1 MiB is the
-+/// symbol length limit in ld.
-+static constexpr size_t kMaxTrieSymbolNameLength = 1 << 20; // 1 MiB
-+
- LLDB_PLUGIN_DEFINE(ObjectFileMachO)
- 
- static void PrintRegisterValue(RegisterContext *reg_ctx, const char *name,
-@@ -2050,15 +2058,21 @@
-   }
- };
- 
--static bool ParseTrieEntries(DataExtractor &data, lldb::offset_t offset,
--                             const bool is_arm, addr_t text_seg_base_addr,
--                             std::vector<llvm::StringRef> &nameSlices,
--                             std::set<lldb::addr_t> &resolver_addresses,
--                             std::vector<TrieEntryWithOffset> &reexports,
--                             std::vector<TrieEntryWithOffset> &ext_symbols) {
-+static bool ParseTrieEntriesImpl(DataExtractor &data, lldb::offset_t offset,
-+                          const bool is_arm, addr_t text_seg_base_addr,
-+                          std::string &prefix,
-+                          std::set<lldb::addr_t> &resolver_addresses,
-+                          std::vector<TrieEntryWithOffset> &reexports,
-+                          std::vector<TrieEntryWithOffset> &ext_symbols,
-+                          std::set<lldb::offset_t> &visited_nodes) {
-   if (!data.ValidOffset(offset))
-     return true;
- 
-+  // Every node in a well-formed trie is reached by exactly one path, so a node
-+  // offset seen twice means the trie is corrupt.
-+  if (!visited_nodes.insert(offset).second)
-+    return false;
-+
-   // Terminal node -- end of a branch, possibly add this to
-   // the symbol table or resolver table.
-   const uint64_t terminalSize = data.GetULEB128(&offset);
-@@ -2098,14 +2112,9 @@
-       add_this_entry = true;
-     }
-     if (add_this_entry) {
--      std::string name;
--      if (!nameSlices.empty()) {
--        for (auto name_slice : nameSlices)
--          name.append(name_slice.data(), name_slice.size());
--      }
--      if (name.size() > 1) {
-+      if (prefix.size() > 1) {
-         // Skip the leading '_'
--        e.entry.name.SetCStringWithLength(name.c_str() + 1, name.size() - 1);
-+        e.entry.name.SetString(llvm::StringRef(prefix).drop_front());
-       }
-       if (import_name) {
-         // Skip the leading '_'
-@@ -2126,23 +2135,36 @@
-   const uint8_t childrenCount = data.GetU8(&children_offset);
-   for (uint8_t i = 0; i < childrenCount; ++i) {
-     const char *cstr = data.GetCStr(&children_offset);
--    if (cstr)
--      nameSlices.push_back(llvm::StringRef(cstr));
--    else
-+    if (!cstr)
-       return false; // Corrupt data
-+    if (prefix.size() + llvm::StringRef(cstr).size() > kMaxTrieSymbolNameLength)
-+      return false; // Corrupt data: implausibly long symbol name.
-+    const size_t prevSize = prefix.size();
-+    prefix.append(cstr);
-     lldb::offset_t childNodeOffset = data.GetULEB128(&children_offset);
--    if (childNodeOffset) {
--      if (!ParseTrieEntries(data, childNodeOffset, is_arm, text_seg_base_addr,
--                            nameSlices, resolver_addresses, reexports,
--                            ext_symbols)) {
--        return false;
--      }
--    }
--    nameSlices.pop_back();
-+    // A child offset of 0 points back at the root; like any other repeated
-+    // offset it is a cycle, which ParseTrieEntriesImpl rejects as corrupt.
-+    if (!ParseTrieEntriesImpl(data, childNodeOffset, is_arm, text_seg_base_addr,
-+                              prefix, resolver_addresses, reexports,
-+                              ext_symbols, visited_nodes))
-+      return false;
-+    prefix.resize(prevSize);
-   }
-   return true;
- }
- 
-+static bool ParseTrieEntries(
-+    DataExtractor &data, const bool is_arm, lldb::addr_t text_seg_base_addr,
-+    std::set<lldb::addr_t> &resolver_addresses,
-+    std::vector<TrieEntryWithOffset> &reexports,
-+    std::vector<TrieEntryWithOffset> &ext_symbols) {
-+  lldb::offset_t offset = 0;
-+  std::set<lldb::offset_t> visited_nodes;
-+  std::string prefix;
-+  return ParseTrieEntriesImpl(data, offset, is_arm, text_seg_base_addr, prefix,
-+                              resolver_addresses, reexports, ext_symbols,
-+                              visited_nodes);
-+}
- static SymbolType GetSymbolType(const char *&symbol_name,
-                                 bool &demangled_is_synthesized,
-                                 const SectionSP &text_section_sp,
-@@ -2666,9 +2688,8 @@
-     lldb::addr_t text_segment_file_addr = LLDB_INVALID_ADDRESS;
-     if (text_segment_sp)
-       text_segment_file_addr = text_segment_sp->GetFileAddress();
--    std::vector<llvm::StringRef> nameSlices;
--    ParseTrieEntries(dyld_trie_data, 0, is_arm, text_segment_file_addr,
--                     nameSlices, resolver_addresses, reexport_trie_entries,
-+    ParseTrieEntries(dyld_trie_data, is_arm, text_segment_file_addr,
-+                     resolver_addresses, reexport_trie_entries,
-                      external_sym_trie_entries);
-   }
- 
diff --git a/pkgs/development/compilers/llvm/18/lldb/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/lldb/gnu-install-dirs.patch
deleted file mode 100644
index ec550764be81..000000000000
--- a/pkgs/development/compilers/llvm/18/lldb/gnu-install-dirs.patch
+++ /dev/null
@@ -1,68 +0,0 @@
-diff --git a/bindings/lua/CMakeLists.txt b/bindings/lua/CMakeLists.txt
-index 1a739a980..59f8fc3a0 100644
---- a/bindings/lua/CMakeLists.txt
-+++ b/bindings/lua/CMakeLists.txt
-@@ -56,7 +56,7 @@ function(finish_swig_lua swig_target lldb_lua_bindings_dir lldb_lua_target_dir)
-   if(LLDB_BUILD_FRAMEWORK)
-     set(LLDB_LUA_INSTALL_PATH ${LLDB_FRAMEWORK_INSTALL_DIR}/LLDB.framework/Resources/Python)
-   else()
--    set(LLDB_LUA_INSTALL_PATH ${LLDB_LUA_RELATIVE_PATH})
-+    set(LLDB_LUA_INSTALL_PATH ${CMAKE_INSTALL_LIBDIR}/../${LLDB_LUA_RELATIVE_PATH})
-   endif()
-   install(DIRECTORY ${lldb_lua_target_dir}/
-           DESTINATION ${LLDB_LUA_INSTALL_PATH}
-diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
-index c631faf52ac3..1d92d069960b 100644
---- a/bindings/python/CMakeLists.txt
-+++ b/bindings/python/CMakeLists.txt
-@@ -160,7 +160,7 @@ function(finish_swig_python swig_target lldb_python_bindings_dir lldb_python_tar
-   if(LLDB_BUILD_FRAMEWORK)
-     set(LLDB_PYTHON_INSTALL_PATH ${LLDB_FRAMEWORK_INSTALL_DIR}/LLDB.framework/Versions/${LLDB_FRAMEWORK_VERSION}/Resources/Python)
-   else()
--    set(LLDB_PYTHON_INSTALL_PATH ${LLDB_PYTHON_RELATIVE_PATH})
-+    set(LLDB_PYTHON_INSTALL_PATH ${CMAKE_INSTALL_LIBDIR}/../${LLDB_PYTHON_RELATIVE_PATH})
-   endif()
-   if (NOT CMAKE_CFG_INTDIR STREQUAL  ".")
-     string(REPLACE ${CMAKE_CFG_INTDIR} "\$\{CMAKE_INSTALL_CONFIG_NAME\}" LLDB_PYTHON_INSTALL_PATH ${LLDB_PYTHON_INSTALL_PATH})
-diff --git a/cmake/modules/AddLLDB.cmake b/cmake/modules/AddLLDB.cmake
-index 3291a7c808e1..b27d27ce6a87 100644
---- a/cmake/modules/AddLLDB.cmake
-+++ b/cmake/modules/AddLLDB.cmake
-@@ -109,7 +109,7 @@ function(add_lldb_library name)
-   endif()
- 
-   if(PARAM_SHARED)
--    set(install_dest lib${LLVM_LIBDIR_SUFFIX})
-+    set(install_dest ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX})
-     if(PARAM_INSTALL_PREFIX)
-       set(install_dest ${PARAM_INSTALL_PREFIX})
-     endif()
-diff --git a/tools/intel-features/CMakeLists.txt b/tools/intel-features/CMakeLists.txt
-index 7d48491ec89a..c04543585588 100644
---- a/tools/intel-features/CMakeLists.txt
-+++ b/tools/intel-features/CMakeLists.txt
-@@ -30,4 +30,4 @@ add_lldb_library(lldbIntelFeatures SHARED
-   )
- 
- install(TARGETS lldbIntelFeatures
--  LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX})
-+  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX})
-diff --git a/source/API/CMakeLists.txt b/source/API/CMakeLists.txt
-index 7d48491ec89a..c04543585588 100644
---- a/source/API/CMakeLists.txt	2024-05-30 18:59:13.449269853 -0700
-+++ b/source/API/CMakeLists.txt	2024-05-30 19:00:33.721858164 -0700
-@@ -115,14 +115,6 @@
-   ${option_install_prefix}
- )
- 
--# lib/pythonX.Y/dist-packages/lldb/_lldb.so is a symlink to lib/liblldb.so,
--# which depends on lib/libLLVM*.so (BUILD_SHARED_LIBS) or lib/libLLVM-10git.so
--# (LLVM_LINK_LLVM_DYLIB). Add an additional rpath $ORIGIN/../../../../lib so
--# that _lldb.so can be loaded from Python.
--if(LLDB_ENABLE_PYTHON AND (BUILD_SHARED_LIBS OR LLVM_LINK_LLVM_DYLIB) AND UNIX AND NOT APPLE)
--  set_property(TARGET liblldb APPEND PROPERTY INSTALL_RPATH "\$ORIGIN/../../../../lib${LLVM_LIBDIR_SUFFIX}")
--endif()
--
- if(Python3_RPATH)
-   set_property(TARGET liblldb APPEND PROPERTY INSTALL_RPATH "${Python3_RPATH}")
-   set_property(TARGET liblldb APPEND PROPERTY BUILD_RPATH   "${Python3_RPATH}")
diff --git a/pkgs/development/compilers/llvm/18/llvm/align-__linkedit-entries-to-pointer-size.patch b/pkgs/development/compilers/llvm/18/llvm/align-__linkedit-entries-to-pointer-size.patch
deleted file mode 100644
index 44455c79ad89..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/align-__linkedit-entries-to-pointer-size.patch
+++ /dev/null
@@ -1,946 +0,0 @@
-diff --git a/lib/ObjCopy/MachO/MachOLayoutBuilder.cpp b/lib/ObjCopy/MachO/MachOLayoutBuilder.cpp
-index a3d4ba3a94..3597af7471 100644
---- a/lib/ObjCopy/MachO/MachOLayoutBuilder.cpp
-+++ b/lib/ObjCopy/MachO/MachOLayoutBuilder.cpp
-@@ -236,24 +236,27 @@
-          "Incorrect tail offset");
-   Offset = std::max(Offset, HeaderSize + O.Header.SizeOfCmds);
- 
-+  const uint64_t LinkEditAlign = Is64Bit ? 8 : 4;
-+  Offset = alignToPowerOf2(Offset, LinkEditAlign);
-+
-   // The exports trie can be in either LC_DYLD_INFO or in
-   // LC_DYLD_EXPORTS_TRIE, but not both.
--  size_t DyldInfoExportsTrieSize = 0;
--  size_t DyldExportsTrieSize = 0;
-+  uint64_t DyldInfoExportsTrieRawSize = 0;
-+  uint64_t DyldExportsTrieRawSize = 0;
-   for (const auto &LC : O.LoadCommands) {
-     switch (LC.MachOLoadCommand.load_command_data.cmd) {
-     case MachO::LC_DYLD_INFO:
-     case MachO::LC_DYLD_INFO_ONLY:
--      DyldInfoExportsTrieSize = O.Exports.Trie.size();
-+      DyldInfoExportsTrieRawSize = O.Exports.Trie.size();
-       break;
-     case MachO::LC_DYLD_EXPORTS_TRIE:
--      DyldExportsTrieSize = O.Exports.Trie.size();
-+      DyldExportsTrieRawSize = O.Exports.Trie.size();
-       break;
-     default:
-       break;
-     }
-   }
--  assert((DyldInfoExportsTrieSize == 0 || DyldExportsTrieSize == 0) &&
-+  assert((DyldInfoExportsTrieRawSize == 0 || DyldExportsTrieRawSize == 0) &&
-          "Export trie in both LCs");
- 
-   uint64_t NListSize = Is64Bit ? sizeof(MachO::nlist_64) : sizeof(MachO::nlist);
-@@ -264,28 +267,43 @@
-   // trie, chained fixups, dyld exports trie, function starts, data-in-code,
-   // symbol table, indirect symbol table, symbol table strings,
-   // dylib codesign drs, and code signature.
--  auto updateOffset = [&Offset](size_t Size) {
-+  auto updateOffset = [&Offset, LinkEditAlign](uint64_t Size) {
-     uint64_t PreviousOffset = Offset;
--    Offset += Size;
--    return PreviousOffset;
-+    // Match ld64 and lld-macho behavior by aligning all LINKEDIT entries to
-+    // pointer size. This is safe because zero padding is valid for all entries.
-+    uint64_t PaddedSize = alignToPowerOf2(Size, LinkEditAlign);
-+    Offset += PaddedSize;
-+    return std::make_pair(PreviousOffset, PaddedSize);
-   };
- 
--  uint64_t StartOfRebaseInfo = updateOffset(O.Rebases.Opcodes.size());
--  uint64_t StartOfBindingInfo = updateOffset(O.Binds.Opcodes.size());
--  uint64_t StartOfWeakBindingInfo = updateOffset(O.WeakBinds.Opcodes.size());
--  uint64_t StartOfLazyBindingInfo = updateOffset(O.LazyBinds.Opcodes.size());
--  uint64_t StartOfExportTrie = updateOffset(DyldInfoExportsTrieSize);
--  uint64_t StartOfChainedFixups = updateOffset(O.ChainedFixups.Data.size());
--  uint64_t StartOfDyldExportsTrie = updateOffset(DyldExportsTrieSize);
--  uint64_t StartOfFunctionStarts = updateOffset(O.FunctionStarts.Data.size());
--  uint64_t StartOfDataInCode = updateOffset(O.DataInCode.Data.size());
--  uint64_t StartOfLinkerOptimizationHint =
-+  auto [StartOfRebaseInfo, RebaseInfoSize] =
-+      updateOffset(O.Rebases.Opcodes.size());
-+  auto [StartOfBindingInfo, BindingInfoSize] =
-+      updateOffset(O.Binds.Opcodes.size());
-+  auto [StartOfWeakBindingInfo, WeakBindingInfoSize] =
-+      updateOffset(O.WeakBinds.Opcodes.size());
-+  auto [StartOfLazyBindingInfo, LazyBindingInfoSize] =
-+      updateOffset(O.LazyBinds.Opcodes.size());
-+  auto [StartOfExportTrie, ExportTrieSize] =
-+      updateOffset(DyldInfoExportsTrieRawSize);
-+  auto [StartOfChainedFixups, ChainedFixupsSize] =
-+      updateOffset(O.ChainedFixups.Data.size());
-+  auto [StartOfDyldExportsTrie, DyldExportsTrieSize] =
-+      updateOffset(DyldExportsTrieRawSize);
-+  auto [StartOfFunctionStarts, FunctionStartsSize] =
-+      updateOffset(O.FunctionStarts.Data.size());
-+  auto [StartOfDataInCode, DataInCodeSize] =
-+      updateOffset(O.DataInCode.Data.size());
-+  auto [StartOfLinkerOptimizationHint, LinkerOptimizationHintSize] =
-       updateOffset(O.LinkerOptimizationHint.Data.size());
--  uint64_t StartOfSymbols = updateOffset(NListSize * O.SymTable.Symbols.size());
-+  uint64_t StartOfSymbols =
-+      updateOffset(NListSize * O.SymTable.Symbols.size()).first;
-   uint64_t StartOfIndirectSymbols =
--      updateOffset(sizeof(uint32_t) * O.IndirectSymTable.Symbols.size());
--  uint64_t StartOfSymbolStrings = updateOffset(StrTableBuilder.getSize());
--  uint64_t StartOfDylibCodeSignDRs = updateOffset(O.DylibCodeSignDRs.Data.size());
-+      updateOffset(sizeof(uint32_t) * O.IndirectSymTable.Symbols.size()).first;
-+  auto [StartOfSymbolStrings, SymbolStringsSize] =
-+      updateOffset(StrTableBuilder.getSize());
-+  auto [StartOfDylibCodeSignDRs, DylibCodeSignDRsSize] =
-+      updateOffset(O.DylibCodeSignDRs.Data.size());
- 
-   uint64_t StartOfCodeSignature = Offset;
-   uint32_t CodeSignatureSize = 0;
-@@ -344,13 +362,13 @@
-       break;
-     case MachO::LC_DYLIB_CODE_SIGN_DRS:
-       MLC.linkedit_data_command_data.dataoff = StartOfDylibCodeSignDRs;
--      MLC.linkedit_data_command_data.datasize = O.DylibCodeSignDRs.Data.size();
-+      MLC.linkedit_data_command_data.datasize = DylibCodeSignDRsSize;
-       break;
-     case MachO::LC_SYMTAB:
-       MLC.symtab_command_data.symoff = StartOfSymbols;
-       MLC.symtab_command_data.nsyms = O.SymTable.Symbols.size();
-       MLC.symtab_command_data.stroff = StartOfSymbolStrings;
--      MLC.symtab_command_data.strsize = StrTableBuilder.getSize();
-+      MLC.symtab_command_data.strsize = SymbolStringsSize;
-       break;
-     case MachO::LC_DYSYMTAB: {
-       if (MLC.dysymtab_command_data.ntoc != 0 ||
-@@ -372,20 +390,19 @@
-     }
-     case MachO::LC_DATA_IN_CODE:
-       MLC.linkedit_data_command_data.dataoff = StartOfDataInCode;
--      MLC.linkedit_data_command_data.datasize = O.DataInCode.Data.size();
-+      MLC.linkedit_data_command_data.datasize = DataInCodeSize;
-       break;
-     case MachO::LC_LINKER_OPTIMIZATION_HINT:
-       MLC.linkedit_data_command_data.dataoff = StartOfLinkerOptimizationHint;
--      MLC.linkedit_data_command_data.datasize =
--          O.LinkerOptimizationHint.Data.size();
-+      MLC.linkedit_data_command_data.datasize = LinkerOptimizationHintSize;
-       break;
-     case MachO::LC_FUNCTION_STARTS:
-       MLC.linkedit_data_command_data.dataoff = StartOfFunctionStarts;
--      MLC.linkedit_data_command_data.datasize = O.FunctionStarts.Data.size();
-+      MLC.linkedit_data_command_data.datasize = FunctionStartsSize;
-       break;
-     case MachO::LC_DYLD_CHAINED_FIXUPS:
-       MLC.linkedit_data_command_data.dataoff = StartOfChainedFixups;
--      MLC.linkedit_data_command_data.datasize = O.ChainedFixups.Data.size();
-+      MLC.linkedit_data_command_data.datasize = ChainedFixupsSize;
-       break;
-     case MachO::LC_DYLD_EXPORTS_TRIE:
-       MLC.linkedit_data_command_data.dataoff = StartOfDyldExportsTrie;
-@@ -395,19 +412,19 @@
-     case MachO::LC_DYLD_INFO_ONLY:
-       MLC.dyld_info_command_data.rebase_off =
-           O.Rebases.Opcodes.empty() ? 0 : StartOfRebaseInfo;
--      MLC.dyld_info_command_data.rebase_size = O.Rebases.Opcodes.size();
-+      MLC.dyld_info_command_data.rebase_size = RebaseInfoSize;
-       MLC.dyld_info_command_data.bind_off =
-           O.Binds.Opcodes.empty() ? 0 : StartOfBindingInfo;
--      MLC.dyld_info_command_data.bind_size = O.Binds.Opcodes.size();
-+      MLC.dyld_info_command_data.bind_size = BindingInfoSize;
-       MLC.dyld_info_command_data.weak_bind_off =
-           O.WeakBinds.Opcodes.empty() ? 0 : StartOfWeakBindingInfo;
--      MLC.dyld_info_command_data.weak_bind_size = O.WeakBinds.Opcodes.size();
-+      MLC.dyld_info_command_data.weak_bind_size = WeakBindingInfoSize;
-       MLC.dyld_info_command_data.lazy_bind_off =
-           O.LazyBinds.Opcodes.empty() ? 0 : StartOfLazyBindingInfo;
--      MLC.dyld_info_command_data.lazy_bind_size = O.LazyBinds.Opcodes.size();
-+      MLC.dyld_info_command_data.lazy_bind_size = LazyBindingInfoSize;
-       MLC.dyld_info_command_data.export_off =
-           O.Exports.Trie.empty() ? 0 : StartOfExportTrie;
--      MLC.dyld_info_command_data.export_size = DyldInfoExportsTrieSize;
-+      MLC.dyld_info_command_data.export_size = ExportTrieSize;
-       break;
-     // Note that LC_ENCRYPTION_INFO.cryptoff despite its name and the comment in
-     // <mach-o/loader.h> is not an offset in the binary file, instead, it is a
-diff --git a/lib/ObjCopy/MachO/MachOWriter.cpp b/lib/ObjCopy/MachO/MachOWriter.cpp
-index f416796496..a4924cd1ed 100644
---- a/lib/ObjCopy/MachO/MachOWriter.cpp
-+++ b/lib/ObjCopy/MachO/MachOWriter.cpp
-@@ -25,6 +25,12 @@
- using namespace llvm::objcopy::macho;
- using namespace llvm::support::endian;
- 
-+#ifndef NDEBUG
-+static uint64_t paddedLinkEditEntrySize(uint64_t Size, bool Is64Bit) {
-+  return alignToPowerOf2(Size, Is64Bit ? 8 : 4);
-+}
-+#endif
-+
- size_t MachOWriter::headerSize() const {
-   return Is64Bit ? sizeof(MachO::mach_header_64) : sizeof(MachO::mach_header);
- }
-@@ -56,29 +62,34 @@
-         O.LoadCommands[*O.DyLdInfoCommandIndex]
-             .MachOLoadCommand.dyld_info_command_data;
-     if (DyLdInfoCommand.rebase_off) {
--      assert((DyLdInfoCommand.rebase_size == O.Rebases.Opcodes.size()) &&
-+      assert((DyLdInfoCommand.rebase_size ==
-+              paddedLinkEditEntrySize(O.Rebases.Opcodes.size(), Is64Bit)) &&
-              "Incorrect rebase opcodes size");
-       Ends.push_back(DyLdInfoCommand.rebase_off + DyLdInfoCommand.rebase_size);
-     }
-     if (DyLdInfoCommand.bind_off) {
--      assert((DyLdInfoCommand.bind_size == O.Binds.Opcodes.size()) &&
-+      assert((DyLdInfoCommand.bind_size ==
-+              paddedLinkEditEntrySize(O.Binds.Opcodes.size(), Is64Bit)) &&
-              "Incorrect bind opcodes size");
-       Ends.push_back(DyLdInfoCommand.bind_off + DyLdInfoCommand.bind_size);
-     }
-     if (DyLdInfoCommand.weak_bind_off) {
--      assert((DyLdInfoCommand.weak_bind_size == O.WeakBinds.Opcodes.size()) &&
-+      assert((DyLdInfoCommand.weak_bind_size ==
-+              paddedLinkEditEntrySize(O.WeakBinds.Opcodes.size(), Is64Bit)) &&
-              "Incorrect weak bind opcodes size");
-       Ends.push_back(DyLdInfoCommand.weak_bind_off +
-                      DyLdInfoCommand.weak_bind_size);
-     }
-     if (DyLdInfoCommand.lazy_bind_off) {
--      assert((DyLdInfoCommand.lazy_bind_size == O.LazyBinds.Opcodes.size()) &&
-+      assert((DyLdInfoCommand.lazy_bind_size ==
-+              paddedLinkEditEntrySize(O.LazyBinds.Opcodes.size(), Is64Bit)) &&
-              "Incorrect lazy bind opcodes size");
-       Ends.push_back(DyLdInfoCommand.lazy_bind_off +
-                      DyLdInfoCommand.lazy_bind_size);
-     }
-     if (DyLdInfoCommand.export_off) {
--      assert((DyLdInfoCommand.export_size == O.Exports.Trie.size()) &&
-+      assert((DyLdInfoCommand.export_size ==
-+              paddedLinkEditEntrySize(O.Exports.Trie.size(), Is64Bit)) &&
-              "Incorrect trie size");
-       Ends.push_back(DyLdInfoCommand.export_off + DyLdInfoCommand.export_size);
-     }
-@@ -321,7 +332,8 @@
-       O.LoadCommands[*O.DyLdInfoCommandIndex]
-           .MachOLoadCommand.dyld_info_command_data;
-   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.rebase_off;
--  assert((DyLdInfoCommand.rebase_size == O.Rebases.Opcodes.size()) &&
-+  assert((DyLdInfoCommand.rebase_size ==
-+          paddedLinkEditEntrySize(O.Rebases.Opcodes.size(), Is64Bit)) &&
-          "Incorrect rebase opcodes size");
-   memcpy(Out, O.Rebases.Opcodes.data(), O.Rebases.Opcodes.size());
- }
-@@ -333,7 +345,8 @@
-       O.LoadCommands[*O.DyLdInfoCommandIndex]
-           .MachOLoadCommand.dyld_info_command_data;
-   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.bind_off;
--  assert((DyLdInfoCommand.bind_size == O.Binds.Opcodes.size()) &&
-+  assert((DyLdInfoCommand.bind_size ==
-+          paddedLinkEditEntrySize(O.Binds.Opcodes.size(), Is64Bit)) &&
-          "Incorrect bind opcodes size");
-   memcpy(Out, O.Binds.Opcodes.data(), O.Binds.Opcodes.size());
- }
-@@ -345,7 +358,8 @@
-       O.LoadCommands[*O.DyLdInfoCommandIndex]
-           .MachOLoadCommand.dyld_info_command_data;
-   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.weak_bind_off;
--  assert((DyLdInfoCommand.weak_bind_size == O.WeakBinds.Opcodes.size()) &&
-+  assert((DyLdInfoCommand.weak_bind_size ==
-+          paddedLinkEditEntrySize(O.WeakBinds.Opcodes.size(), Is64Bit)) &&
-          "Incorrect weak bind opcodes size");
-   memcpy(Out, O.WeakBinds.Opcodes.data(), O.WeakBinds.Opcodes.size());
- }
-@@ -357,7 +371,8 @@
-       O.LoadCommands[*O.DyLdInfoCommandIndex]
-           .MachOLoadCommand.dyld_info_command_data;
-   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.lazy_bind_off;
--  assert((DyLdInfoCommand.lazy_bind_size == O.LazyBinds.Opcodes.size()) &&
-+  assert((DyLdInfoCommand.lazy_bind_size ==
-+          paddedLinkEditEntrySize(O.LazyBinds.Opcodes.size(), Is64Bit)) &&
-          "Incorrect lazy bind opcodes size");
-   memcpy(Out, O.LazyBinds.Opcodes.data(), O.LazyBinds.Opcodes.size());
- }
-@@ -369,7 +384,8 @@
-       O.LoadCommands[*O.DyLdInfoCommandIndex]
-           .MachOLoadCommand.dyld_info_command_data;
-   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.export_off;
--  assert((DyLdInfoCommand.export_size == O.Exports.Trie.size()) &&
-+  assert((DyLdInfoCommand.export_size ==
-+          paddedLinkEditEntrySize(O.Exports.Trie.size(), Is64Bit)) &&
-          "Incorrect export trie size");
-   memcpy(Out, O.Exports.Trie.data(), O.Exports.Trie.size());
- }
-@@ -399,7 +415,8 @@
-   const MachO::linkedit_data_command &LinkEditDataCommand =
-       O.LoadCommands[*LCIndex].MachOLoadCommand.linkedit_data_command_data;
-   char *Out = (char *)Buf->getBufferStart() + LinkEditDataCommand.dataoff;
--  assert((LinkEditDataCommand.datasize == LD.Data.size()) &&
-+  assert((LinkEditDataCommand.datasize ==
-+          paddedLinkEditEntrySize(LD.Data.size(), Is64Bit)) &&
-          "Incorrect data size");
-   memcpy(Out, LD.Data.data(), LD.Data.size());
- }
-@@ -576,7 +593,8 @@
-       O.LoadCommands[*O.ExportsTrieCommandIndex]
-           .MachOLoadCommand.linkedit_data_command_data;
-   char *Out = (char *)Buf->getBufferStart() + ExportsTrieCmd.dataoff;
--  assert((ExportsTrieCmd.datasize == O.Exports.Trie.size()) &&
-+  assert((ExportsTrieCmd.datasize ==
-+          paddedLinkEditEntrySize(O.Exports.Trie.size(), Is64Bit)) &&
-          "Incorrect export trie size");
-   memcpy(Out, O.Exports.Trie.data(), O.Exports.Trie.size());
- }
-diff --git a/lib/ObjectYAML/MachOEmitter.cpp b/lib/ObjectYAML/MachOEmitter.cpp
-index c08b389dae..f24f904ffc 100644
---- a/lib/ObjectYAML/MachOEmitter.cpp
-+++ b/lib/ObjectYAML/MachOEmitter.cpp
-@@ -597,9 +597,12 @@
- }
- 
- void MachOWriter::writeDynamicSymbolTable(raw_ostream &OS) {
--  for (auto Data : Obj.LinkEdit.IndirectSymbols)
--    OS.write(reinterpret_cast<const char *>(&Data),
--             sizeof(yaml::Hex32::BaseType));
-+  for (auto Data : Obj.LinkEdit.IndirectSymbols) {
-+    uint32_t Value = Data;
-+    if (Obj.IsLittleEndian != sys::IsLittleEndianHost)
-+      MachO::swapStruct(Value);
-+    OS.write(reinterpret_cast<const char *>(&Value), sizeof(uint32_t));
-+  }
- }
- 
- void MachOWriter::writeFunctionStarts(raw_ostream &OS) {
-diff --git a/test/ObjectYAML/MachO/endianness.yaml b/test/ObjectYAML/MachO/endianness.yaml
-new file mode 100644
-index 0000000000..a0880e4642
---- /dev/null
-+++ b/test/ObjectYAML/MachO/endianness.yaml
-@@ -0,0 +1,207 @@
-+# RUN: yaml2obj -DENDIAN=false %s | obj2yaml | FileCheck %s
-+# RUN: yaml2obj -DENDIAN=true %s | obj2yaml | FileCheck %s
-+
-+## Check that yaml2obj writes all endian-sensitive Mach-O fields in object
-+## endianness rather than host endianness.
-+
-+# CHECK: FileHeader:
-+# CHECK:   magic:           0xFEEDFACF
-+# CHECK:   cputype:         0x1000012
-+# CHECK:   cpusubtype:      0x34
-+# CHECK:   filetype:        0x1
-+# CHECK:   ncmds:           5
-+# CHECK:   sizeofcmds:      304
-+# CHECK:   flags:           0x1020304
-+
-+# CHECK: LoadCommands:
-+# CHECK:   - cmd:             LC_SEGMENT_64
-+# CHECK:     cmdsize:         152
-+# CHECK:     segname:         __TEXT
-+# CHECK:     vmaddr:          2387509390608836384
-+# CHECK:     vmsize:          256
-+# CHECK:     fileoff:         336
-+# CHECK:     filesize:        4
-+# CHECK:     maxprot:         16909060
-+# CHECK:     initprot:        84281096
-+# CHECK:     nsects:          1
-+# CHECK:     flags:           151653132
-+# CHECK:     Sections:
-+# CHECK:       - sectname:        __text
-+# CHECK:         segname:         __TEXT
-+# CHECK:         addr:            0x2122232425262728
-+# CHECK:         size:            4
-+# CHECK:         offset:          0x150
-+# CHECK:         align:           2
-+# CHECK:         reloff:          0x154
-+# CHECK:         nreloc:          1
-+# CHECK:         flags:           0x80000400
-+# CHECK:         reserved1:       0x1020304
-+# CHECK:         reserved2:       0x5060708
-+# CHECK:         reserved3:       0x90A0B0C
-+# CHECK:         content:         DEADBEEF
-+# CHECK:         relocations:
-+# CHECK:           - address:         0x1020304
-+# CHECK:             symbolnum:       1
-+# CHECK:             pcrel:           false
-+# CHECK:             length:          3
-+# CHECK:             extern:          true
-+# CHECK:             type:            2
-+# CHECK:             scattered:       false
-+# CHECK:             value:           0
-+# CHECK:   - cmd:             LC_SYMTAB
-+# CHECK:     cmdsize:         24
-+# CHECK:     symoff:          356
-+# CHECK:     nsyms:           2
-+# CHECK:     stroff:          396
-+# CHECK:     strsize:         8
-+# CHECK:   - cmd:             LC_DYSYMTAB
-+# CHECK:     cmdsize:         80
-+# CHECK:     ilocalsym:       0
-+# CHECK:     nlocalsym:       1
-+# CHECK:     iextdefsym:      1
-+# CHECK:     nextdefsym:      0
-+# CHECK:     iundefsym:       1
-+# CHECK:     nundefsym:       1
-+# CHECK:     indirectsymoff:  388
-+# CHECK:     nindirectsyms:   2
-+# CHECK:   - cmd:             LC_DATA_IN_CODE
-+# CHECK:     cmdsize:         16
-+# CHECK:     dataoff:         348
-+# CHECK:     datasize:        8
-+# CHECK:   - cmd:             LC_BUILD_VERSION
-+# CHECK:     cmdsize:         32
-+# CHECK:     platform:        16909060
-+# CHECK:     minos:           84281096
-+# CHECK:     sdk:             151653132
-+# CHECK:     ntools:          1
-+# CHECK:     Tools:
-+# CHECK:       - tool:            219025168
-+# CHECK:         version:         286397204
-+
-+# CHECK: LinkEditData:
-+# CHECK:   NameList:
-+# CHECK:     - n_strx:          1
-+# CHECK:       n_type:          0x1
-+# CHECK:       n_sect:          1
-+# CHECK:       n_desc:          4660
-+# CHECK:       n_value:         72623859790382856
-+# CHECK:     - n_strx:          4
-+# CHECK:       n_type:          0x1
-+# CHECK:       n_sect:          0
-+# CHECK:       n_desc:          22136
-+# CHECK:       n_value:         1230066625199609624
-+# CHECK:   StringTable:
-+# CHECK:     - ''
-+# CHECK:     - _a
-+# CHECK:     - _b
-+# CHECK:     - ''
-+# CHECK:   IndirectSymbols: [ 0x1, 0x40000000 ]
-+# CHECK:   DataInCode:
-+# CHECK:     - Offset:          0x1020304
-+# CHECK:       Length:          1286
-+# CHECK:       Kind:            0x708
-+
-+--- !mach-o
-+IsLittleEndian: [[ENDIAN]]
-+FileHeader:
-+  magic:           0xFEEDFACF
-+  cputype:         0x01000012
-+  cpusubtype:      0x00000034
-+  filetype:        0x00000001
-+  ncmds:           5
-+  sizeofcmds:      304
-+  flags:           0x01020304
-+  reserved:        0x05060708
-+LoadCommands:
-+  - cmd:             LC_SEGMENT_64
-+    cmdsize:         152
-+    segname:         __TEXT
-+    vmaddr:          0x2122232425262720
-+    vmsize:          0x0000000000000100
-+    fileoff:         336
-+    filesize:        4
-+    maxprot:         0x01020304
-+    initprot:        0x05060708
-+    nsects:          1
-+    flags:           0x090A0B0C
-+    Sections:
-+      - sectname:        __text
-+        segname:         __TEXT
-+        addr:            0x2122232425262728
-+        size:            4
-+        offset:          336
-+        align:           2
-+        reloff:          340
-+        nreloc:          1
-+        flags:           0x80000400
-+        reserved1:       0x01020304
-+        reserved2:       0x05060708
-+        reserved3:       0x090A0B0C
-+        content:         DEADBEEF
-+        relocations:
-+          - address:         0x01020304
-+            symbolnum:       1
-+            pcrel:           false
-+            length:          3
-+            extern:          true
-+            type:            2
-+            scattered:       false
-+            value:           0
-+  - cmd:             LC_SYMTAB
-+    cmdsize:         24
-+    symoff:          356
-+    nsyms:           2
-+    stroff:          396
-+    strsize:         8
-+  - cmd:             LC_DYSYMTAB
-+    cmdsize:         80
-+    ilocalsym:       0
-+    nlocalsym:       1
-+    iextdefsym:      1
-+    nextdefsym:      0
-+    iundefsym:       1
-+    nundefsym:       1
-+    tocoff:          0
-+    ntoc:            0
-+    modtaboff:       0
-+    nmodtab:         0
-+    extrefsymoff:    0
-+    nextrefsyms:     0
-+    indirectsymoff:  388
-+    nindirectsyms:   2
-+    extreloff:       0
-+    nextrel:         0
-+    locreloff:       0
-+    nlocrel:         0
-+  - cmd:             LC_DATA_IN_CODE
-+    cmdsize:         16
-+    dataoff:         348
-+    datasize:        8
-+  - cmd:             LC_BUILD_VERSION
-+    cmdsize:         32
-+    platform:        0x01020304
-+    minos:           0x05060708
-+    sdk:             0x090A0B0C
-+    ntools:          1
-+    Tools:
-+      - tool:            0x0D0E0F10
-+        version:         0x11121314
-+LinkEditData:
-+  NameList:
-+    - n_strx:          1
-+      n_type:          0x01
-+      n_sect:          1
-+      n_desc:          0x1234
-+      n_value:         0x0102030405060708
-+    - n_strx:          4
-+      n_type:          0x01
-+      n_sect:          0
-+      n_desc:          0x5678
-+      n_value:         0x1112131415161718
-+  StringTable: [ '', _a, _b, '' ]
-+  IndirectSymbols: [ 0x1, 0x40000000 ]
-+  DataInCode:
-+    - Offset:          0x01020304
-+      Length:          0x0506
-+      Kind:            0x0708
-+...
-diff --git a/test/tools/llvm-objcopy/MachO/linkedit-alignment.test b/test/tools/llvm-objcopy/MachO/linkedit-alignment.test
-new file mode 100644
-index 0000000000..86f826968c
---- /dev/null
-+++ b/test/tools/llvm-objcopy/MachO/linkedit-alignment.test
-@@ -0,0 +1,366 @@
-+## This test verifies that all LINKEDIT entry offset and sizes are
-+## aligned to the target word size.
-+
-+# RUN: yaml2obj --docnum=1 %s -o %t.arm64
-+# RUN: llvm-objcopy %t.arm64 %t.arm64.copy
-+# RUN: obj2yaml %t.arm64.copy > %t.arm64.yaml
-+## Print the result twice: first to capture the LINKEDIT offsets and sizes,
-+## then to check that the captured values are aligned.
-+# RUN: cat %t.arm64.yaml %t.arm64.yaml | FileCheck %s --check-prefix=ARM64
-+
-+# ARM64: cmd:             LC_SEGMENT_64
-+# ARM64: segname:         __LINKEDIT
-+# ARM64: fileoff:         [[#ARM64_LINKEDIT_FILEOFF:]]
-+# ARM64: filesize:        [[#ARM64_LINKEDIT_FILESIZE:]]
-+
-+# ARM64: cmd:             LC_DYLD_INFO_ONLY
-+# ARM64: rebase_off:      [[#ARM64_REBASE_OFF:]]
-+# ARM64: rebase_size:     [[#ARM64_REBASE_SIZE:]]
-+# ARM64: bind_off:        [[#ARM64_BIND_OFF:]]
-+# ARM64: bind_size:       [[#ARM64_BIND_SIZE:]]
-+# ARM64: weak_bind_off:   [[#ARM64_WEAK_BIND_OFF:]]
-+# ARM64: weak_bind_size:  [[#ARM64_WEAK_BIND_SIZE:]]
-+# ARM64: lazy_bind_off:   [[#ARM64_LAZY_BIND_OFF:]]
-+# ARM64: lazy_bind_size:  [[#ARM64_LAZY_BIND_SIZE:]]
-+# ARM64: export_off:      [[#ARM64_EXPORT_OFF:]]
-+# ARM64: export_size:     [[#ARM64_EXPORT_SIZE:]]
-+
-+# ARM64: cmd:             LC_SYMTAB
-+# ARM64: symoff:          [[#ARM64_SYMOFF:]]
-+# ARM64: stroff:          [[#ARM64_STROFF:]]
-+# ARM64: strsize:         [[#ARM64_STRSIZE:]]
-+
-+# ARM64: cmd:             LC_DYSYMTAB
-+# ARM64: indirectsymoff:  [[#ARM64_INDIRECTSYMOFF:]]
-+
-+# ARM64: cmd:             LC_FUNCTION_STARTS
-+# ARM64: dataoff:         [[#ARM64_FUNCTION_STARTS_OFF:]]
-+# ARM64: datasize:        [[#ARM64_FUNCTION_STARTS_SIZE:]]
-+
-+# ARM64: cmd:             LC_DATA_IN_CODE
-+# ARM64: dataoff:         [[#ARM64_DATA_IN_CODE_OFF:]]
-+# ARM64: datasize:        [[#ARM64_DATA_IN_CODE_SIZE:]]
-+
-+# ARM64: --- !mach-o
-+
-+# ARM64: cmd:             LC_SEGMENT_64
-+# ARM64: segname:         __LINKEDIT
-+# ARM64: fileoff:         [[#mul(div(ARM64_LINKEDIT_FILEOFF, 8), 8)]]
-+# ARM64: filesize:        [[#mul(div(ARM64_LINKEDIT_FILESIZE, 8), 8)]]
-+
-+# ARM64: cmd:             LC_DYLD_INFO_ONLY
-+# ARM64: rebase_off:      [[#mul(div(ARM64_REBASE_OFF, 8), 8)]]
-+# ARM64: rebase_size:     [[#mul(div(ARM64_REBASE_SIZE, 8), 8)]]
-+# ARM64: bind_off:        [[#mul(div(ARM64_BIND_OFF, 8), 8)]]
-+# ARM64: bind_size:       [[#mul(div(ARM64_BIND_SIZE, 8), 8)]]
-+# ARM64: weak_bind_off:   [[#mul(div(ARM64_WEAK_BIND_OFF, 8), 8)]]
-+# ARM64: weak_bind_size:  [[#mul(div(ARM64_WEAK_BIND_SIZE, 8), 8)]]
-+# ARM64: lazy_bind_off:   [[#mul(div(ARM64_LAZY_BIND_OFF, 8), 8)]]
-+# ARM64: lazy_bind_size:  [[#mul(div(ARM64_LAZY_BIND_SIZE, 8), 8)]]
-+# ARM64: export_off:      [[#mul(div(ARM64_EXPORT_OFF, 8), 8)]]
-+# ARM64: export_size:     [[#mul(div(ARM64_EXPORT_SIZE, 8), 8)]]
-+
-+# ARM64: cmd:             LC_SYMTAB
-+# ARM64: symoff:          [[#mul(div(ARM64_SYMOFF, 8), 8)]]
-+# ARM64: stroff:          [[#mul(div(ARM64_STROFF, 8), 8)]]
-+# ARM64: strsize:         [[#mul(div(ARM64_STRSIZE, 8), 8)]]
-+
-+# ARM64: cmd:             LC_DYSYMTAB
-+# ARM64: indirectsymoff:  [[#mul(div(ARM64_INDIRECTSYMOFF, 8), 8)]]
-+
-+# ARM64: cmd:             LC_FUNCTION_STARTS
-+# ARM64: dataoff:         [[#mul(div(ARM64_FUNCTION_STARTS_OFF, 8), 8)]]
-+# ARM64: datasize:        [[#mul(div(ARM64_FUNCTION_STARTS_SIZE, 8), 8)]]
-+
-+# ARM64: cmd:             LC_DATA_IN_CODE
-+# ARM64: dataoff:         [[#mul(div(ARM64_DATA_IN_CODE_OFF, 8), 8)]]
-+# ARM64: datasize:        [[#mul(div(ARM64_DATA_IN_CODE_SIZE, 8), 8)]]
-+
-+# RUN: yaml2obj --docnum=2 %s -o %t.armv7
-+# RUN: llvm-objcopy %t.armv7 %t.armv7.copy
-+# RUN: obj2yaml %t.armv7.copy > %t.armv7.yaml
-+# RUN: cat %t.armv7.yaml %t.armv7.yaml | FileCheck %s --check-prefix=ARMV7
-+
-+# ARMV7: cmd:             LC_SEGMENT
-+# ARMV7: segname:         __LINKEDIT
-+# ARMV7: fileoff:         [[#ARMV7_LINKEDIT_FILEOFF:]]
-+# ARMV7: filesize:        [[#ARMV7_LINKEDIT_FILESIZE:]]
-+
-+# ARMV7: cmd:             LC_DYLD_INFO_ONLY
-+# ARMV7: rebase_off:      [[#ARMV7_REBASE_OFF:]]
-+# ARMV7: rebase_size:     [[#ARMV7_REBASE_SIZE:]]
-+# ARMV7: bind_off:        [[#ARMV7_BIND_OFF:]]
-+# ARMV7: bind_size:       [[#ARMV7_BIND_SIZE:]]
-+# ARMV7: weak_bind_off:   [[#ARMV7_WEAK_BIND_OFF:]]
-+# ARMV7: weak_bind_size:  [[#ARMV7_WEAK_BIND_SIZE:]]
-+# ARMV7: lazy_bind_off:   [[#ARMV7_LAZY_BIND_OFF:]]
-+# ARMV7: lazy_bind_size:  [[#ARMV7_LAZY_BIND_SIZE:]]
-+# ARMV7: export_off:      [[#ARMV7_EXPORT_OFF:]]
-+# ARMV7: export_size:     [[#ARMV7_EXPORT_SIZE:]]
-+
-+# ARMV7: cmd:             LC_SYMTAB
-+# ARMV7: symoff:          [[#ARMV7_SYMOFF:]]
-+# ARMV7: stroff:          [[#ARMV7_STROFF:]]
-+# ARMV7: strsize:         [[#ARMV7_STRSIZE:]]
-+
-+# ARMV7: cmd:             LC_DYSYMTAB
-+# ARMV7: indirectsymoff:  [[#ARMV7_INDIRECTSYMOFF:]]
-+
-+# ARMV7: cmd:             LC_FUNCTION_STARTS
-+# ARMV7: dataoff:         [[#ARMV7_FUNCTION_STARTS_OFF:]]
-+# ARMV7: datasize:        [[#ARMV7_FUNCTION_STARTS_SIZE:]]
-+
-+# ARMV7: cmd:             LC_DATA_IN_CODE
-+# ARMV7: dataoff:         [[#ARMV7_DATA_IN_CODE_OFF:]]
-+# ARMV7: datasize:        [[#ARMV7_DATA_IN_CODE_SIZE:]]
-+
-+# ARMV7: --- !mach-o
-+
-+# ARMV7: cmd:             LC_SEGMENT
-+# ARMV7: segname:         __LINKEDIT
-+# ARMV7: fileoff:         [[#mul(div(ARMV7_LINKEDIT_FILEOFF, 4), 4)]]
-+# ARMV7: filesize:        [[#mul(div(ARMV7_LINKEDIT_FILESIZE, 4), 4)]]
-+
-+# ARMV7: cmd:             LC_DYLD_INFO_ONLY
-+# ARMV7: rebase_off:      [[#mul(div(ARMV7_REBASE_OFF, 4), 4)]]
-+# ARMV7: rebase_size:     [[#mul(div(ARMV7_REBASE_SIZE, 4), 4)]]
-+# ARMV7: bind_off:        [[#mul(div(ARMV7_BIND_OFF, 4), 4)]]
-+# ARMV7: bind_size:       [[#mul(div(ARMV7_BIND_SIZE, 4), 4)]]
-+# ARMV7: weak_bind_off:   [[#mul(div(ARMV7_WEAK_BIND_OFF, 4), 4)]]
-+# ARMV7: weak_bind_size:  [[#mul(div(ARMV7_WEAK_BIND_SIZE, 4), 4)]]
-+# ARMV7: lazy_bind_off:   [[#mul(div(ARMV7_LAZY_BIND_OFF, 4), 4)]]
-+# ARMV7: lazy_bind_size:  [[#mul(div(ARMV7_LAZY_BIND_SIZE, 4), 4)]]
-+# ARMV7: export_off:      [[#mul(div(ARMV7_EXPORT_OFF, 4), 4)]]
-+# ARMV7: export_size:     [[#mul(div(ARMV7_EXPORT_SIZE, 4), 4)]]
-+
-+# ARMV7: cmd:             LC_SYMTAB
-+# ARMV7: symoff:          [[#mul(div(ARMV7_SYMOFF, 4), 4)]]
-+# ARMV7: stroff:          [[#mul(div(ARMV7_STROFF, 4), 4)]]
-+# ARMV7: strsize:         [[#mul(div(ARMV7_STRSIZE, 4), 4)]]
-+
-+# ARMV7: cmd:             LC_DYSYMTAB
-+# ARMV7: indirectsymoff:  [[#mul(div(ARMV7_INDIRECTSYMOFF, 4), 4)]]
-+
-+# ARMV7: cmd:             LC_FUNCTION_STARTS
-+# ARMV7: dataoff:         [[#mul(div(ARMV7_FUNCTION_STARTS_OFF, 4), 4)]]
-+# ARMV7: datasize:        [[#mul(div(ARMV7_FUNCTION_STARTS_SIZE, 4), 4)]]
-+
-+# ARMV7: cmd:             LC_DATA_IN_CODE
-+# ARMV7: dataoff:         [[#mul(div(ARMV7_DATA_IN_CODE_OFF, 4), 4)]]
-+# ARMV7: datasize:        [[#mul(div(ARMV7_DATA_IN_CODE_SIZE, 4), 4)]]
-+
-+--- !mach-o
-+FileHeader:
-+  magic:           0xFEEDFACF
-+  cputype:         0x0100000C
-+  cpusubtype:      0x00000000
-+  filetype:        0x00000002
-+  ncmds:           6
-+  sizeofcmds:      256
-+  flags:           0x00000085
-+  reserved:        0x00000000
-+LoadCommands:
-+  - cmd:             LC_SEGMENT_64
-+    cmdsize:         72
-+    segname:         __LINKEDIT
-+    vmaddr:          288
-+    vmsize:          256
-+    fileoff:         288
-+    filesize:        256
-+    maxprot:         1
-+    initprot:        1
-+    nsects:          0
-+    flags:           0
-+  - cmd:             LC_DYLD_INFO_ONLY
-+    cmdsize:         48
-+    rebase_off:      288
-+    rebase_size:     1
-+    bind_off:        289
-+    bind_size:       1
-+    weak_bind_off:   290
-+    weak_bind_size:  1
-+    lazy_bind_off:   291
-+    lazy_bind_size:  1
-+    export_off:      0
-+    export_size:     0
-+  - cmd:             LC_SYMTAB
-+    cmdsize:         24
-+    symoff:          304
-+    nsyms:           2
-+    stroff:          340
-+    strsize:         24
-+  - cmd:             LC_DYSYMTAB
-+    cmdsize:         80
-+    ilocalsym:       0
-+    nlocalsym:       0
-+    iextdefsym:      0
-+    nextdefsym:      0
-+    iundefsym:       0
-+    nundefsym:       2
-+    tocoff:          0
-+    ntoc:            0
-+    modtaboff:       0
-+    nmodtab:         0
-+    extrefsymoff:    0
-+    nextrefsyms:     0
-+    indirectsymoff:  336
-+    nindirectsyms:   1
-+    extreloff:       0
-+    nextrel:         0
-+    locreloff:       0
-+    nlocrel:         0
-+  - cmd:             LC_FUNCTION_STARTS
-+    cmdsize:         16
-+    dataoff:         292
-+    datasize:        1
-+  - cmd:             LC_DATA_IN_CODE
-+    cmdsize:         16
-+    dataoff:         293
-+    datasize:        8
-+LinkEditData:
-+  RebaseOpcodes:
-+    - Opcode:          REBASE_OPCODE_DONE
-+      Imm:             0
-+  BindOpcodes:
-+    - Opcode:          BIND_OPCODE_DONE
-+      Imm:             0
-+      Symbol:          ''
-+  WeakBindOpcodes:
-+    - Opcode:          BIND_OPCODE_DONE
-+      Imm:             0
-+      Symbol:          ''
-+  LazyBindOpcodes:
-+    - Opcode:          BIND_OPCODE_DONE
-+      Imm:             0
-+      Symbol:          ''
-+  NameList:
-+    - n_strx:          1
-+      n_type:          0x01
-+      n_sect:          0
-+      n_desc:          0
-+      n_value:         0
-+    - n_strx:          6
-+      n_type:          0x01
-+      n_sect:          0
-+      n_desc:          0
-+      n_value:         0
-+  StringTable:
-+    - ''
-+    - _foo
-+    - _bar
-+    - ''
-+  IndirectSymbols: [ 0x1 ]
-+  FunctionStarts:  [ 0x0 ]
-+  DataInCode:
-+    - Offset:          0x0
-+      Length:          4
-+      Kind:            0x4
-+...
-+
-+--- !mach-o
-+IsLittleEndian:  true
-+FileHeader:
-+  magic:           0xFEEDFACE
-+  cputype:         0x0000000C
-+  cpusubtype:      0x00000009
-+  filetype:        0x00000002
-+  ncmds:           6
-+  sizeofcmds:      240
-+  flags:           0x00000085
-+LoadCommands:
-+  - cmd:             LC_SEGMENT
-+    cmdsize:         56
-+    segname:         __LINKEDIT
-+    vmaddr:          268
-+    vmsize:          128
-+    fileoff:         268
-+    filesize:        128
-+    maxprot:         1
-+    initprot:        1
-+    nsects:          0
-+    flags:           0
-+  - cmd:             LC_DYLD_INFO_ONLY
-+    cmdsize:         48
-+    rebase_off:      268
-+    rebase_size:     1
-+    bind_off:        269
-+    bind_size:       1
-+    weak_bind_off:   270
-+    weak_bind_size:  1
-+    lazy_bind_off:   271
-+    lazy_bind_size:  1
-+    export_off:      0
-+    export_size:     0
-+  - cmd:             LC_SYMTAB
-+    cmdsize:         24
-+    symoff:          284
-+    nsyms:           2
-+    stroff:          312
-+    strsize:         16
-+  - cmd:             LC_DYSYMTAB
-+    cmdsize:         80
-+    ilocalsym:       0
-+    nlocalsym:       0
-+    iextdefsym:      0
-+    nextdefsym:      0
-+    iundefsym:       0
-+    nundefsym:       2
-+    tocoff:          0
-+    ntoc:            0
-+    modtaboff:       0
-+    nmodtab:         0
-+    extrefsymoff:    0
-+    nextrefsyms:     0
-+    indirectsymoff:  308
-+    nindirectsyms:   1
-+    extreloff:       0
-+    nextrel:         0
-+    locreloff:       0
-+    nlocrel:         0
-+  - cmd:             LC_FUNCTION_STARTS
-+    cmdsize:         16
-+    dataoff:         272
-+    datasize:        4
-+  - cmd:             LC_DATA_IN_CODE
-+    cmdsize:         16
-+    dataoff:         276
-+    datasize:        8
-+LinkEditData:
-+  RebaseOpcodes:
-+    - Opcode:          REBASE_OPCODE_DONE
-+      Imm:             0
-+  BindOpcodes:
-+    - Opcode:          BIND_OPCODE_DONE
-+      Imm:             0
-+      Symbol:          ''
-+  WeakBindOpcodes:
-+    - Opcode:          BIND_OPCODE_DONE
-+      Imm:             0
-+      Symbol:          ''
-+  LazyBindOpcodes:
-+    - Opcode:          BIND_OPCODE_DONE
-+      Imm:             0
-+      Symbol:          ''
-+  NameList:
-+    - n_strx:          1
-+      n_type:          0x01
-+      n_sect:          0
-+      n_desc:          0
-+      n_value:         0
-+    - n_strx:          6
-+      n_type:          0x01
-+      n_sect:          0
-+      n_desc:          0
-+      n_value:         0
-+  StringTable:
-+    - ''
-+    - _foo
-+    - _bar
-+    - ''
-+  IndirectSymbols: [ 0x1 ]
-+  FunctionStarts:  [ 0x0 ]
-+  DataInCode:
-+    - Offset:          0x0
-+      Length:          4
-+      Kind:            0x4
-+...
-diff --git a/test/tools/llvm-objcopy/MachO/linkedit-order-1.test b/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
-index 4915f344c1..b7ee56ed47 100644
---- a/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
-+++ b/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
-@@ -51,7 +51,8 @@
- # CHECK: --- !mach-o
- 
- # CHECK: cmd:             LC_SYMTAB
--# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(DYSYMTAB_NINDIRECTSYMS, 4)]]
-+## LINKEDIT entries are aligned to the target word size.
-+# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(div(mul(DYSYMTAB_NINDIRECTSYMS, 4) + 4, 8), 8)]]
- # CHECK: strsize:         [[#SYMTAB_STRSIZE:]]
- 
- # CHECK: cmd:             LC_CODE_SIGNATURE
-diff --git a/test/tools/llvm-objcopy/MachO/linkedit-order-2.test b/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
-index 0c5521ece0..dfbb7277a4 100644
---- a/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
-+++ b/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
-@@ -50,7 +50,8 @@
- # CHECK: --- !mach-o
- 
- # CHECK: cmd:             LC_SYMTAB
--# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(DYSYMTAB_NINDIRECTSYMS, 4)]]
-+## LINKEDIT entries are aligned to the target word size.
-+# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(div(mul(DYSYMTAB_NINDIRECTSYMS, 4) + 4, 8), 8)]]
- # CHECK: strsize:         [[#SYMTAB_STRSIZE:]]
- 
- # CHECK: cmd:             LC_CODE_SIGNATURE
-diff --git a/test/tools/llvm-objcopy/MachO/symbol-table.test b/test/tools/llvm-objcopy/MachO/symbol-table.test
-index 7e0e1421c0..a95c2ac7a3 100644
---- a/test/tools/llvm-objcopy/MachO/symbol-table.test
-+++ b/test/tools/llvm-objcopy/MachO/symbol-table.test
-@@ -301,7 +301,7 @@
-     vmaddr:          4294975488
-     vmsize:          4096
-     fileoff:         8192
--    filesize:        508
-+    filesize:        512
-     maxprot:         1
-     initprot:        1
-     nsects:          0
-@@ -310,7 +310,7 @@
-     cmdsize:         24
-     symoff:          8192
-     nsyms:           18
--    stroff:          8484
-+    stroff:          8488
-     strsize:         216
-   - cmd:             LC_DYSYMTAB
-     cmdsize:         80
diff --git a/pkgs/development/compilers/llvm/18/llvm/backport-darwin-triple-parsing.patch b/pkgs/development/compilers/llvm/18/llvm/backport-darwin-triple-parsing.patch
deleted file mode 100644
index 9426f99512b7..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/backport-darwin-triple-parsing.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Tue, 11 Aug 2026 20:12:42 -0400
-Subject: [PATCH] backport-darwin-triple-parsing
-
----
- lib/TargetParser/Triple.cpp | 10 ++++++++--
- 1 file changed, 8 insertions(+), 2 deletions(-)
-
-diff --git a/lib/TargetParser/Triple.cpp b/lib/TargetParser/Triple.cpp
-index 0bbe8a3cedfd..4143c3eac05d 100644
---- a/lib/TargetParser/Triple.cpp
-+++ b/lib/TargetParser/Triple.cpp
-@@ -1253,9 +1253,15 @@ bool Triple::getMacOSXVersion(VersionTuple &Version) const {
-     }
-     if (Version.getMajor() <= 19) {
-       Version = VersionTuple(10, Version.getMajor() - 4);
--    } else {
--      // darwin20+ corresponds to macOS 11+.
-+    } else if (Version.getMajor() < 25) {
-+      // darwin20-24 corresponds to macOS 11-15.
-       Version = VersionTuple(11 + Version.getMajor() - 20);
-+    } else if ((Version.getMajor() == 25) || (Version.getMajor() == 26)) {
-+      // darwin25-26 corresponds to macOS 26-27.
-+      Version = VersionTuple(Version.getMajor() + 1);
-+    } else {
-+      // Starting with darwin27, it naturally corresponds to the same macOS
-+      // version.
-     }
-     break;
-   case MacOSX:
--- 
-2.54.0
-
diff --git a/pkgs/development/compilers/llvm/18/llvm/backport-minimal-arm64e_x1-support.patch b/pkgs/development/compilers/llvm/18/llvm/backport-minimal-arm64e_x1-support.patch
deleted file mode 100644
index 3547062520c5..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/backport-minimal-arm64e_x1-support.patch
+++ /dev/null
@@ -1,205 +0,0 @@
---- llvm/include/llvm/BinaryFormat/MachO.h
-+++ llvm/include/llvm/BinaryFormat/MachO.h
-@@ -1641,6 +1641,7 @@
-   CPU_SUBTYPE_ARM64_ALL = 0,
-   CPU_SUBTYPE_ARM64_V8 = 1,
-   CPU_SUBTYPE_ARM64E = 2,
-+  CPU_SUBTYPE_ARM64E_X1 = 12,
- };
-
- enum CPUSubTypeARM64_32 { CPU_SUBTYPE_ARM64_32_V8 = 1 };
---- llvm/include/llvm/TargetParser/Triple.h
-+++ llvm/include/llvm/TargetParser/Triple.h
-@@ -147,6 +147,7 @@
-     ARMSubArch_v4t,
-
-     AArch64SubArch_arm64e,
-+    AArch64SubArch_arm64e_x1,
-     AArch64SubArch_arm64ec,
-
-     KalimbaSubArch_v3,
-@@ -1008,6 +1009,11 @@
-            getSubArch() == Triple::AArch64SubArch_arm64e;
-   }
-
-+  bool isArm64e_x1() const {
-+    return getArch() == Triple::aarch64 &&
-+           getSubArch() == Triple::AArch64SubArch_arm64e_x1;
-+  }
-+
-   /// Tests whether the target is X32.
-   bool isX32() const {
-     EnvironmentType Env = getEnvironment();
---- llvm/include/llvm/TextAPI/Architecture.def
-+++ llvm/include/llvm/TextAPI/Architecture.def
-@@ -37,7 +37,7 @@
- ///
- ARCHINFO(arm64, arm64, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64_ALL, 64)
- ARCHINFO(arm64e, arm64e, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64E, 64)
--
-+ARCHINFO(arm64e_x1, arm64e.x1, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64E_X1, 64)
-
- ///
- /// ARM64_32 architectures sorted by cpu sub type id
---- llvm/lib/BinaryFormat/MachO.cpp
-+++ llvm/lib/BinaryFormat/MachO.cpp
-@@ -60,6 +60,8 @@
-     return (MachO::CPUSubTypeARM64)MachO::CPU_SUBTYPE_ARM64_32_V8;
-   if (T.isArm64e())
-     return MachO::CPU_SUBTYPE_ARM64E;
-+  if (T.isArm64e_x1())
-+    return MachO::CPU_SUBTYPE_ARM64E_X1;
-
-   return MachO::CPU_SUBTYPE_ARM64_ALL;
- }
---- llvm/lib/Object/MachOObjectFile.cpp
-+++ llvm/lib/Object/MachOObjectFile.cpp
-@@ -2807,6 +2807,12 @@
-       if (ArchFlag)
-         *ArchFlag = "arm64e";
-       return Triple("arm64e-apple-darwin");
-+    case MachO::CPU_SUBTYPE_ARM64E_X1:
-+      if (McpuDefault)
-+        *McpuDefault = "apple-a20";
-+      if (ArchFlag)
-+        *ArchFlag = "arm64e.x1";
-+      return Triple("arm64e.x1-apple-darwin");
-     default:
-       return Triple();
-     }
---- llvm/lib/TargetParser/Triple.cpp
-+++ llvm/lib/TargetParser/Triple.cpp
-@@ -114,6 +114,8 @@
-       return "arm64ec";
-     if (SubArch == AArch64SubArch_arm64e)
-       return "arm64e";
-+    if (SubArch == AArch64SubArch_arm64e_x1)
-+      return "arm64e.x1";
-     break;
-   default:
-     break;
-@@ -515,6 +517,7 @@
-     .Case("arm64", Triple::aarch64)
-     .Case("arm64_32", Triple::aarch64_32)
-     .Case("arm64e", Triple::aarch64)
-+    .Case("arm64e.x1", Triple::aarch64)
-     .Case("arm64ec", Triple::aarch64)
-     .Case("arm", Triple::arm)
-     .Case("armeb", Triple::armeb)
-@@ -720,6 +723,8 @@
-
-   if (SubArchName == "arm64e")
-     return Triple::AArch64SubArch_arm64e;
-+  if (SubArchName == "arm64e.x1")
-+    return Triple::AArch64SubArch_arm64e_x1;
-
-   if (SubArchName == "arm64ec")
-     return Triple::AArch64SubArch_arm64ec;
---- llvm/test/tools/llvm-readobj/MachO/file-headers-arm64.test
-+++ llvm/test/tools/llvm-readobj/MachO/file-headers-arm64.test
-@@ -13,6 +13,11 @@
- # RUN: llvm-readobj -h %t.arm64e \
- # RUN:  | FileCheck %s --strict-whitespace --match-full-lines -DFILE=%t.arm64e --check-prefix=ARM64 -DSUBTYPE="CPU_SUBTYPE_ARM64E (0x2)"
-
-+## Check subtype Arm64E.X1:
-+# RUN: yaml2obj %s -o %t.arm64e.x1 -DSUBTYPE=0xC
-+# RUN: llvm-readobj -h %t.arm64e.x1 \
-+# RUN:  | FileCheck %s --strict-whitespace --match-full-lines -DFILE=%t.arm64e.x1 --check-prefix=ARM64 -DSUBTYPE="CPU_SUBTYPE_ARM64E_X1 (0xC)"
-+
- #      ARM64:File: [[FILE]]
- # ARM64-NEXT:Format: Mach-O arm64
- # ARM64-NEXT:Arch: aarch64
---- llvm/tools/llvm-objdump/MachODump.cpp
-+++ llvm/tools/llvm-objdump/MachODump.cpp
-@@ -2323,6 +2323,10 @@
-       outs() << "    cputype CPU_TYPE_ARM64\n";
-       outs() << "    cpusubtype CPU_SUBTYPE_ARM64E\n";
-       break;
-+    case MachO::CPU_SUBTYPE_ARM64E_X1:
-+      outs() << "    cputype CPU_TYPE_ARM64\n";
-+      outs() << "    cpusubtype CPU_SUBTYPE_ARM64E_X1\n";
-+      break;
-     default:
-       printUnknownCPUType(cputype, cpusubtype);
-       break;
-@@ -8213,6 +8217,9 @@
-       case MachO::CPU_SUBTYPE_ARM64E:
-         outs() << "          E";
-         break;
-+      case MachO::CPU_SUBTYPE_ARM64E_X1:
-+        outs() << "       E.X1";
-+        break;
-       default:
-         outs() << format(" %10d", cpusubtype & ~MachO::CPU_SUBTYPE_MASK);
-         break;
---- llvm/tools/llvm-readobj/MachODumper.cpp
-+++ llvm/tools/llvm-readobj/MachODumper.cpp
-@@ -170,6 +170,7 @@
-     LLVM_READOBJ_ENUM_ENT(MachO, CPU_SUBTYPE_ARM64_ALL),
-     LLVM_READOBJ_ENUM_ENT(MachO, CPU_SUBTYPE_ARM64_V8),
-     LLVM_READOBJ_ENUM_ENT(MachO, CPU_SUBTYPE_ARM64E),
-+    LLVM_READOBJ_ENUM_ENT(MachO, CPU_SUBTYPE_ARM64E_X1),
- };
- 
- const EnumEntry<uint32_t> MachOHeaderCpuSubtypesSPARC[] = {
---- llvm/unittests/BinaryFormat/MachOTest.cpp
-+++ llvm/unittests/BinaryFormat/MachOTest.cpp
-@@ -57,6 +57,7 @@
-   CHECK_CPUTYPE("thumbv7-apple-darwin", MachO::CPU_TYPE_ARM);
-   CHECK_CPUTYPE("arm64-apple-darwin", MachO::CPU_TYPE_ARM64);
-   CHECK_CPUTYPE("arm64e-apple-darwin", MachO::CPU_TYPE_ARM64);
-+  CHECK_CPUTYPE("arm64e.x1-apple-darwin", MachO::CPU_TYPE_ARM64);
-   CHECK_CPUTYPE("arm64_32-apple-darwin", MachO::CPU_TYPE_ARM64_32);
-
-   {
-@@ -98,6 +99,7 @@
-   CHECK_CPUSUBTYPE("thumbv6-apple-darwin", MachO::CPU_SUBTYPE_ARM_V6);
-   CHECK_CPUSUBTYPE("arm64-apple-darwin", MachO::CPU_SUBTYPE_ARM64_ALL);
-   CHECK_CPUSUBTYPE("arm64e-apple-darwin", MachO::CPU_SUBTYPE_ARM64E);
-+  CHECK_CPUSUBTYPE("arm64e.x1-apple-darwin", MachO::CPU_SUBTYPE_ARM64E_X1);
-   CHECK_CPUSUBTYPE("arm64_32-apple-darwin", MachO::CPU_SUBTYPE_ARM64_32_V8);
-
-   {
---- /dev/null
-+++ lld/test/MachO/arm64-x1.s
-@@ -0,0 +1,20 @@
-+# REQUIRES: aarch64
-+
-+## Test that arm64.x1-macos is ignored instead of causing an error.
-+## linked re-exported dylibs that only declare arm64e-macos targets, even if targeting arm64.
-+# arm64 and arm64e are ABI compatible (same CPU type), and ld64 accepts this.
-+
-+# RUN: rm -rf %t; split-file --no-leading-lines %s %t
-+
-+# RUN: llvm-mc -filetype=obj -triple=arm64-apple-macos -o %t/test.o /dev/null
-+
-+# RUN: %no-arg-lld -syslibroot %t/sdk -lSystem -dylib -arch arm64 \
-+# RUN:     -platform_version macos 15 26 %t/test.o -o /dev/null
-+
-+#--- sdk/usr/lib/libSystem.tbd
-+--- !tapi-tbd
-+tbd-version:      4
-+targets:          [ arm64-macos, arm64e.x1-macos ]
-+install-name:     '/usr/lib/libSystem.dylib'
-+current-version:  0001.001.1
-+...
---- /dev/null
-+++ llvm/test/tools/llvm-readobj/macho-arm64e_x1.test
-@@ -0,0 +1,17 @@
-+# RUN: yaml2obj %s -o %t.o
-+# RUN: llvm-readobj -h %t.o | FileCheck %s
-+
-+# CHECK: Magic: Magic64 (0xFEEDFACF)
-+# CHECK: CpuType: Arm64 (0x100000C)
-+# CHECK: CpuSubType: CPU_SUBTYPE_ARM64E_X1 (0xC)
-+
-+--- !mach-o
-+FileHeader:
-+  magic:           0xFEEDFACF
-+  cputype:         0x0100000C
-+  cpusubtype:      0x0000000C
-+  filetype:        0x00000001
-+  ncmds:           0
-+  sizeofcmds:      0
-+  flags:           0x00000000
-+  reserved:        0x00000000
diff --git a/pkgs/development/compilers/llvm/18/llvm/get-rid-of-incorrect-std-template-specializations.patch b/pkgs/development/compilers/llvm/18/llvm/get-rid-of-incorrect-std-template-specializations.patch
deleted file mode 100644
index 2065ded75df7..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/get-rid-of-incorrect-std-template-specializations.patch
+++ /dev/null
@@ -1,231 +0,0 @@
-diff --git a/include/llvm/CodeGen/RDFGraph.h b/include/llvm/CodeGen/RDFGraph.h
-index cf7344e8c3..30c38da96c 100644
---- a/include/llvm/CodeGen/RDFGraph.h
-+++ b/include/llvm/CodeGen/RDFGraph.h
-@@ -447,7 +447,7 @@
-   AllocatorTy MemPool;
- };
- 
--using RegisterSet = std::set<RegisterRef>;
-+using RegisterSet = std::set<RegisterRef, RegisterRefLess>;
- 
- struct TargetOperandInfo {
-   TargetOperandInfo(const TargetInstrInfo &tii) : TII(tii) {}
-diff --git a/include/llvm/CodeGen/RDFRegisters.h b/include/llvm/CodeGen/RDFRegisters.h
-index 7eed0b4e1e..c5060f00a0 100644
---- a/include/llvm/CodeGen/RDFRegisters.h
-+++ b/include/llvm/CodeGen/RDFRegisters.h
-@@ -201,6 +201,33 @@
-   std::vector<AliasInfo> AliasInfos;
- };
- 
-+struct RegisterRefEqualTo {
-+  constexpr RegisterRefEqualTo(const llvm::rdf::PhysicalRegisterInfo &pri)
-+      : PRI(&pri) {}
-+
-+  bool operator()(llvm::rdf::RegisterRef A, llvm::rdf::RegisterRef B) const {
-+    return PRI->equal_to(A, B);
-+  }
-+
-+private:
-+  // Make it a pointer just in case. See comment in `RegisterRefLess` below.
-+  const llvm::rdf::PhysicalRegisterInfo *PRI;
-+};
-+
-+struct RegisterRefLess {
-+  constexpr RegisterRefLess(const llvm::rdf::PhysicalRegisterInfo &pri)
-+      : PRI(&pri) {}
-+
-+  bool operator()(llvm::rdf::RegisterRef A, llvm::rdf::RegisterRef B) const {
-+    return PRI->less(A, B);
-+  }
-+
-+private:
-+  // Make it a pointer because apparently some versions of MSVC use std::swap
-+  // on the comparator object.
-+  const llvm::rdf::PhysicalRegisterInfo *PRI;
-+};
-+
- struct RegisterAggr {
-   RegisterAggr(const PhysicalRegisterInfo &pri)
-       : Units(pri.getTRI().getNumRegUnits()), PRI(pri) {}
-@@ -336,18 +363,6 @@
-   }
- };
- 
--template <> struct equal_to<llvm::rdf::RegisterRef> {
--  constexpr equal_to(const llvm::rdf::PhysicalRegisterInfo &pri) : PRI(&pri) {}
--
--  bool operator()(llvm::rdf::RegisterRef A, llvm::rdf::RegisterRef B) const {
--    return PRI->equal_to(A, B);
--  }
--
--private:
--  // Make it a pointer just in case. See comment in `less` below.
--  const llvm::rdf::PhysicalRegisterInfo *PRI;
--};
--
- template <> struct equal_to<llvm::rdf::RegisterAggr> {
-   bool operator()(const llvm::rdf::RegisterAggr &A,
-                   const llvm::rdf::RegisterAggr &B) const {
-@@ -355,23 +370,10 @@
-   }
- };
- 
--template <> struct less<llvm::rdf::RegisterRef> {
--  constexpr less(const llvm::rdf::PhysicalRegisterInfo &pri) : PRI(&pri) {}
--
--  bool operator()(llvm::rdf::RegisterRef A, llvm::rdf::RegisterRef B) const {
--    return PRI->less(A, B);
--  }
--
--private:
--  // Make it a pointer because apparently some versions of MSVC use std::swap
--  // on the std::less specialization.
--  const llvm::rdf::PhysicalRegisterInfo *PRI;
--};
--
- } // namespace std
- 
- namespace llvm::rdf {
--using RegisterSet = std::set<RegisterRef, std::less<RegisterRef>>;
-+using RegisterSet = std::set<RegisterRef, RegisterRefLess>;
- } // namespace llvm::rdf
- 
- #endif // LLVM_CODEGEN_RDFREGISTERS_H
-diff --git a/lib/CodeGen/RDFLiveness.cpp b/lib/CodeGen/RDFLiveness.cpp
-index 11f3fedaa5..43bfbad397 100644
---- a/lib/CodeGen/RDFLiveness.cpp
-+++ b/lib/CodeGen/RDFLiveness.cpp
-@@ -655,8 +655,9 @@
-   // defs, cache the result of subtracting these defs from a given register
-   // ref.
-   using RefHash = std::hash<RegisterRef>;
--  using RefEqual = std::equal_to<RegisterRef>;
--  using SubMap = std::unordered_map<RegisterRef, RegisterRef>;
-+  using RefEqual = RegisterRefEqualTo;
-+  using SubMap =
-+      std::unordered_map<RegisterRef, RegisterRef, RefHash, RefEqual>;
-   std::unordered_map<RegisterAggr, SubMap> Subs;
-   auto ClearIn = [](RegisterRef RR, const RegisterAggr &Mid, SubMap &SM) {
-     if (Mid.empty())
-@@ -873,7 +874,7 @@
-       std::vector<RegisterRef> LV;
-       for (const MachineBasicBlock::RegisterMaskPair &LI : B.liveins())
-         LV.push_back(RegisterRef(LI.PhysReg, LI.LaneMask));
--      llvm::sort(LV, std::less<RegisterRef>(PRI));
-+      llvm::sort(LV, RegisterRefLess(PRI));
-       dbgs() << printMBBReference(B) << "\t rec = {";
-       for (auto I : LV)
-         dbgs() << ' ' << Print(I, DFG);
-@@ -883,7 +884,7 @@
-       LV.clear();
-       for (RegisterRef RR : LiveMap[&B].refs())
-         LV.push_back(RR);
--      llvm::sort(LV, std::less<RegisterRef>(PRI));
-+      llvm::sort(LV, RegisterRefLess(PRI));
-       dbgs() << "\tcomp = {";
-       for (auto I : LV)
-         dbgs() << ' ' << Print(I, DFG);
-diff --git a/lib/Target/Hexagon/RDFCopy.cpp b/lib/Target/Hexagon/RDFCopy.cpp
-index b26821cd01..b2c1075244 100644
---- a/lib/Target/Hexagon/RDFCopy.cpp
-+++ b/lib/Target/Hexagon/RDFCopy.cpp
-@@ -109,7 +109,7 @@
-   for (NodeAddr<InstrNode*> IA : BA.Addr->members(DFG)) {
-     if (DFG.IsCode<NodeAttrs::Stmt>(IA)) {
-       NodeAddr<StmtNode*> SA = IA;
--      EqualityMap EM(std::less<RegisterRef>(DFG.getPRI()));
-+      EqualityMap EM(RegisterRefLess(DFG.getPRI()));
-       if (interpretAsCopy(SA.Addr->getCode(), EM))
-         recordCopy(SA, EM);
-     }
-diff --git a/lib/Target/Hexagon/RDFCopy.h b/lib/Target/Hexagon/RDFCopy.h
-index e4fb898928..92b2c65982 100644
---- a/lib/Target/Hexagon/RDFCopy.h
-+++ b/lib/Target/Hexagon/RDFCopy.h
-@@ -25,8 +25,8 @@
- namespace rdf {
- 
-   struct CopyPropagation {
--    CopyPropagation(DataFlowGraph &dfg) : MDT(dfg.getDT()), DFG(dfg),
--        RDefMap(std::less<RegisterRef>(DFG.getPRI())) {}
-+    CopyPropagation(DataFlowGraph &dfg)
-+        : MDT(dfg.getDT()), DFG(dfg), RDefMap(RegisterRefLess(DFG.getPRI())) {}
- 
-     virtual ~CopyPropagation() = default;
- 
-@@ -35,7 +35,7 @@
-     bool trace() const { return Trace; }
-     DataFlowGraph &getDFG() { return DFG; }
- 
--    using EqualityMap = std::map<RegisterRef, RegisterRef>;
-+    using EqualityMap = std::map<RegisterRef, RegisterRef, RegisterRefLess>;
-     virtual bool interpretAsCopy(const MachineInstr *MI, EqualityMap &EM);
- 
-   private:
-@@ -45,7 +45,7 @@
-     bool Trace = false;
- 
-     // map: register -> (map: stmt -> reaching def)
--    std::map<RegisterRef,std::map<NodeId,NodeId>> RDefMap;
-+    std::map<RegisterRef, std::map<NodeId, NodeId>, RegisterRefLess> RDefMap;
-     // map: statement -> (map: dst reg -> src reg)
-     std::map<NodeId, EqualityMap> CopyMap;
-     std::vector<NodeId> Copies;
-diff --git a/unittests/CodeGen/TypeTraitsTest.cpp b/unittests/CodeGen/TypeTraitsTest.cpp
-index 0ca4fa4e82..592e7cdda4 100644
---- a/unittests/CodeGen/TypeTraitsTest.cpp
-+++ b/unittests/CodeGen/TypeTraitsTest.cpp
-@@ -6,13 +6,16 @@
- //
- //===----------------------------------------------------------------------===//
- 
-+#include "llvm/CodeGen/RDFRegisters.h"
- #include "llvm/CodeGen/RegisterPressure.h"
- #include "llvm/CodeGen/ScheduleDAG.h"
- #include "llvm/CodeGen/SelectionDAGNodes.h"
- #include "llvm/CodeGen/SlotIndexes.h"
- #include "llvm/CodeGen/TargetPassConfig.h"
- #include "gtest/gtest.h"
-+#include <functional>
- #include <type_traits>
-+#include <utility>
- 
- using namespace llvm;
- 
-@@ -26,3 +29,34 @@
-               "trivially copyable");
- #endif
- 
-+// https://llvm.org/PR105169
-+// Verify that we won't accidently specialize std::less and std::equal_to in a
-+// wrong way.
-+// C++17 [namespace.std]/2, C++20/23 [namespace.std]/5:
-+//   A program may explicitly instantiate a template defined in the standard
-+//   library only if the declaration
-+//   - depends on the name of a user-defined type and
-+//   - the instantiation meets the standard library requirements for the
-+//   original template.
-+template <class Fn> constexpr bool CheckStdCmpRequirements() {
-+  // std::less and std::equal_to are literal, default constructible, and
-+  // copyable classes.
-+  Fn f1;
-+  auto f2 = f1;
-+  auto f3 = std::move(f2);
-+  f2 = f3;
-+  f2 = std::move(f3);
-+
-+  // Properties held on all known implementations, although not guaranteed by
-+  // the standard.
-+  static_assert(std::is_empty_v<Fn>);
-+  static_assert(std::is_trivially_default_constructible_v<Fn>);
-+  static_assert(std::is_trivially_copyable_v<Fn>);
-+
-+  return true;
-+}
-+
-+static_assert(CheckStdCmpRequirements<std::less<rdf::RegisterRef>>(),
-+              "same as the original template");
-+static_assert(CheckStdCmpRequirements<std::equal_to<rdf::RegisterRef>>(),
-+              "same as the original template");
diff --git a/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs-polly.patch b/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs-polly.patch
deleted file mode 100644
index 6a359bdbefde..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs-polly.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/tools/polly/cmake/polly_macros.cmake	2024-03-15 17:36:20.550893344 -0700
-+++ b/tools/polly/cmake/polly_macros.cmake	2024-03-15 17:37:06.277332960 -0700
-@@ -45,8 +45,8 @@
-     install(TARGETS ${name}
-       COMPONENT ${name}
-       EXPORT LLVMExports
--      LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX}
--      ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX})
-+      LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}
-+      ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX})
-     add_llvm_install_targets(install-${name}
-       COMPONENT ${name})
-   endif()
diff --git a/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch
deleted file mode 100644
index 8b89839490ba..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/gnu-install-dirs.patch
+++ /dev/null
@@ -1,137 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 471817d68286..c51463304159 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1010,7 +1010,7 @@ if (NOT TENSORFLOW_AOT_PATH STREQUAL "")
-   add_subdirectory(${TENSORFLOW_AOT_PATH}/xla_aot_runtime_src
-     ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY}/tf_runtime)
-   install(TARGETS tf_xla_runtime EXPORT LLVMExports
--    ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX} COMPONENT tf_xla_runtime)
-+    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX} COMPONENT tf_xla_runtime)
-   set_property(GLOBAL APPEND PROPERTY LLVM_EXPORTS tf_xla_runtime)
-   # Once we add more modules, we should handle this more automatically.
-   if (DEFINED LLVM_OVERRIDE_MODEL_HEADER_INLINERSIZEMODEL)
-diff --git a/cmake/modules/AddLLVM.cmake b/cmake/modules/AddLLVM.cmake
-index 230620c37027..dd16cab1835e 100644
---- a/cmake/modules/AddLLVM.cmake
-+++ b/cmake/modules/AddLLVM.cmake
-@@ -876,8 +876,8 @@ macro(add_llvm_library name)
-       get_target_export_arg(${name} LLVM export_to_llvmexports ${umbrella})
-       install(TARGETS ${name}
-               ${export_to_llvmexports}
--              LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX} COMPONENT ${name}
--              ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX} COMPONENT ${name}
-+              LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" COMPONENT ${name}
-+              ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" COMPONENT ${name}
-               RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT ${name})
- 
-       if (NOT LLVM_ENABLE_IDE)
-@@ -2069,7 +2069,7 @@ function(llvm_install_library_symlink name dest type)
-     set(LLVM_LINK_OR_COPY copy)
-   endif()
- 
--  set(output_dir lib${LLVM_LIBDIR_SUFFIX})
-+  set(output_dir ${CMAKE_INSTALL_FULL_LIBDIR}${LLVM_LIBDIR_SUFFIX})
-   if(WIN32 AND "${type}" STREQUAL "SHARED")
-     set(output_dir "${CMAKE_INSTALL_BINDIR}")
-   endif()
-@@ -2344,16 +2344,37 @@ function(llvm_setup_rpath name)
- 
-   if (APPLE)
-     set(_install_name_dir INSTALL_NAME_DIR "@rpath")
--    set(_install_rpath "@loader_path/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
-+    set(_install_rpath ${extra_libdir})
-   elseif(${CMAKE_SYSTEM_NAME} MATCHES "AIX" AND BUILD_SHARED_LIBS)
-     # $ORIGIN is not interpreted at link time by aix ld.
-     # Since BUILD_SHARED_LIBS is only recommended for use by developers,
-     # hardcode the rpath to build/install lib dir first in this mode.
-     # FIXME: update this when there is better solution.
--    set(_install_rpath "${LLVM_LIBRARY_OUTPUT_INTDIR}" "${CMAKE_INSTALL_PREFIX}/lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
-+    set(_install_rpath "${LLVM_LIBRARY_OUTPUT_INTDIR}" "${CMAKE_INSTALL_FULL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
-   elseif(UNIX)
--    set(_build_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
--    set(_install_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}")
-+    # Note that we add `extra_libdir` (aka `LLVM_LIBRARY_DIR` in our case) back
-+    # to `_install_rpath` here.
-+    #
-+    # In nixpkgs we do not build and install LLVM alongside rdeps of LLVM (i.e.
-+    # clang); instead LLVM is its own package and thus lands at its own nix
-+    # store path. This makes it so that the default relative rpath (`../lib/`)
-+    # does not point at the LLVM shared objects.
-+    #
-+    # More discussion here:
-+    #   - https://github.com/NixOS/nixpkgs/pull/235624#discussion_r1220150329
-+    #   - https://reviews.llvm.org/D146918 (16.0.5+)
-+    #
-+    # Note that we leave `extra_libdir` in `_build_rpath`: without FHS there is
-+    # no potential that this will result in us pulling in the "wrong" LLVM.
-+    # Adding this to the build rpath means we aren't forced to use
-+    # `installCheckPhase` instead of `checkPhase` (i.e. binaries in the build
-+    # dir, pre-install, will have the right rpath for LLVM).
-+    #
-+    # As noted in the differential above, an alternative solution is to have
-+    # all rdeps of nixpkgs' LLVM (that use the AddLLVM.cmake machinery) set
-+    # `CMAKE_INSTALL_RPATH`.
-+    set(_build_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
-+    set(_install_rpath ${extra_libdir})
-     if(${CMAKE_SYSTEM_NAME} MATCHES "(FreeBSD|DragonFly)")
-       set_property(TARGET ${name} APPEND_STRING PROPERTY
-                    LINK_FLAGS " -Wl,-z,origin ")
-diff --git a/cmake/modules/AddOCaml.cmake b/cmake/modules/AddOCaml.cmake
-index 891c9e6d618c..8d963f3b0069 100644
---- a/cmake/modules/AddOCaml.cmake
-+++ b/cmake/modules/AddOCaml.cmake
-@@ -147,9 +147,9 @@ function(add_ocaml_library name)
-   endforeach()
- 
-   if( APPLE )
--    set(ocaml_rpath "@executable_path/../../../lib${LLVM_LIBDIR_SUFFIX}")
-+    set(ocaml_rpath ${LLVM_LIBRARY_DIR})
-   elseif( UNIX )
--    set(ocaml_rpath "\\$ORIGIN/../../../lib${LLVM_LIBDIR_SUFFIX}")
-+    set(ocaml_rpath ${LLVM_LIBRARY_DIR})
-   endif()
-   list(APPEND ocaml_flags "-ldopt" "-Wl,-rpath,${ocaml_rpath}")
- 
-diff --git a/cmake/modules/CMakeLists.txt b/cmake/modules/CMakeLists.txt
-index d99af79aa38e..21e794224b99 100644
---- a/cmake/modules/CMakeLists.txt
-+++ b/cmake/modules/CMakeLists.txt
-@@ -127,7 +127,7 @@ set(LLVM_CONFIG_INCLUDE_DIRS
-   )
- list(REMOVE_DUPLICATES LLVM_CONFIG_INCLUDE_DIRS)
- 
--extend_path(LLVM_CONFIG_LIBRARY_DIR "\${LLVM_INSTALL_PREFIX}" "lib\${LLVM_LIBDIR_SUFFIX}")
-+extend_path(LLVM_CONFIG_LIBRARY_DIR "\${LLVM_INSTALL_PREFIX}" "${CMAKE_INSTALL_LIBDIR}\${LLVM_LIBDIR_SUFFIX}")
- set(LLVM_CONFIG_LIBRARY_DIRS
-   "${LLVM_CONFIG_LIBRARY_DIR}"
-   # FIXME: Should there be other entries here?
-diff --git a/tools/llvm-config/BuildVariables.inc.in b/tools/llvm-config/BuildVariables.inc.in
-index 370005cd8d7d..7e790bc52111 100644
---- a/tools/llvm-config/BuildVariables.inc.in
-+++ b/tools/llvm-config/BuildVariables.inc.in
-@@ -23,6 +23,7 @@
- #define LLVM_CXXFLAGS "@LLVM_CXXFLAGS@"
- #define LLVM_BUILDMODE "@LLVM_BUILDMODE@"
- #define LLVM_LIBDIR_SUFFIX "@LLVM_LIBDIR_SUFFIX@"
-+#define LLVM_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@"
- #define LLVM_INSTALL_INCLUDEDIR "@CMAKE_INSTALL_INCLUDEDIR@"
- #define LLVM_INSTALL_PACKAGE_DIR "@LLVM_INSTALL_PACKAGE_DIR@"
- #define LLVM_TARGETS_BUILT "@LLVM_TARGETS_BUILT@"
-diff --git a/tools/llvm-config/llvm-config.cpp b/tools/llvm-config/llvm-config.cpp
-index e86eb2b44b10..f63e207e792e 100644
---- a/tools/llvm-config/llvm-config.cpp
-+++ b/tools/llvm-config/llvm-config.cpp
-@@ -366,7 +366,11 @@ int main(int argc, char **argv) {
-       sys::fs::make_absolute(ActivePrefix, Path);
-       ActiveBinDir = std::string(Path.str());
-     }
--    ActiveLibDir = ActivePrefix + "/lib" + LLVM_LIBDIR_SUFFIX;
-+    {
-+      SmallString<256> Path(LLVM_INSTALL_LIBDIR LLVM_LIBDIR_SUFFIX);
-+      sys::fs::make_absolute(ActivePrefix, Path);
-+      ActiveLibDir = std::string(Path.str());
-+    }
-     {
-       SmallString<256> Path(LLVM_INSTALL_PACKAGE_DIR);
-       sys::fs::make_absolute(ActivePrefix, Path);
diff --git a/pkgs/development/compilers/llvm/18/llvm/lit-shell-script-runner-set-dyld-library-path.patch b/pkgs/development/compilers/llvm/18/llvm/lit-shell-script-runner-set-dyld-library-path.patch
deleted file mode 100644
index e4f049f4b177..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/lit-shell-script-runner-set-dyld-library-path.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/utils/lit/lit/TestRunner.py	2024-03-15 17:27:53.170780798 -0700
-+++ b/utils/lit/lit/TestRunner.py	2024-03-15 17:28:43.277447791 -0700
-@@ -1183,6 +1183,9 @@
-         f.write("@echo on\n")
-         f.write("\n@if %ERRORLEVEL% NEQ 0 EXIT\n".join(commands))
-     else:
-+        if "DYLD_LIBRARY_PATH" in test.config.environment:
-+            f.write(f'export DYLD_LIBRARY_PATH="{test.config.environment["DYLD_LIBRARY_PATH"]}"\n')
-+
-         for i, ln in enumerate(commands):
-             match = re.fullmatch(kPdbgRegex, ln)
-             if match:
diff --git a/pkgs/development/compilers/llvm/18/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch b/pkgs/development/compilers/llvm/18/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch
deleted file mode 100644
index d4ccb2ae9822..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch
+++ /dev/null
@@ -1,80 +0,0 @@
-diff --git a/test/Unit/lit.cfg.py b/test/Unit/lit.cfg.py
-index 81e8dc04acea..479ff95681e2 100644
---- a/test/Unit/lit.cfg.py
-+++ b/test/Unit/lit.cfg.py
-@@ -3,6 +3,7 @@
- # Configuration file for the 'lit' test runner.
- 
- import os
-+import platform
- import subprocess
- 
- import lit.formats
-@@ -55,3 +56,26 @@ if sys.platform in ["win32", "cygwin"] and os.path.isdir(config.shlibdir):
- # Win32 may use %SYSTEMDRIVE% during file system shell operations, so propogate.
- if sys.platform == "win32" and "SYSTEMDRIVE" in os.environ:
-     config.environment["SYSTEMDRIVE"] = os.environ["SYSTEMDRIVE"]
-+
-+# Add the LLVM dynamic libs to the platform-specific loader search path env var:
-+#
-+# TODO: this is copied from `clang`'s `lit.cfg.py`; should unify..
-+def find_shlibpath_var():
-+    if platform.system() in ["Linux", "FreeBSD", "NetBSD", "OpenBSD", "SunOS"]:
-+        yield "LD_LIBRARY_PATH"
-+    elif platform.system() == "Darwin":
-+        yield "DYLD_LIBRARY_PATH"
-+    elif platform.system() == "Windows":
-+        yield "PATH"
-+    elif platform.system() == "AIX":
-+        yield "LIBPATH"
-+
-+for shlibpath_var in find_shlibpath_var():
-+    shlibpath = os.path.pathsep.join(
-+        (config.shlibdir,
-+         config.environment.get(shlibpath_var, '')))
-+    config.environment[shlibpath_var] = shlibpath
-+    break
-+else:
-+    lit_config.warning("unable to inject shared library path on '{}'"
-+                       .format(platform.system()))
-diff --git a/test/lit.cfg.py b/test/lit.cfg.py
-index 75a38b4c5dad..856fc75c9d74 100644
---- a/test/lit.cfg.py
-+++ b/test/lit.cfg.py
-@@ -42,6 +42,26 @@ llvm_config.with_environment("PATH", config.llvm_tools_dir, append_path=True)
- llvm_config.with_system_environment(
-     ["HOME", "INCLUDE", "LIB", "TMP", "TEMP"])
- 
-+# Add the LLVM dynamic libs to the platform-specific loader search path env var:
-+#
-+# TODO: this is copied from `clang`'s `lit.cfg.py`; should unify..
-+def find_shlibpath_var():
-+    if platform.system() in ["Linux", "FreeBSD", "NetBSD", "OpenBSD", "SunOS"]:
-+        yield "LD_LIBRARY_PATH"
-+    elif platform.system() == "Darwin":
-+        yield "DYLD_LIBRARY_PATH"
-+    elif platform.system() == "Windows":
-+        yield "PATH"
-+    elif platform.system() == "AIX":
-+        yield "LIBPATH"
-+
-+for shlibpath_var in find_shlibpath_var():
-+    shlibpath = config.llvm_shlib_dir
-+    llvm_config.with_environment(shlibpath_var, shlibpath, append_path = True)
-+    break
-+else:
-+    lit_config.warning("unable to inject shared library path on '{}'"
-+                       .format(platform.system()))
- 
- # Set up OCAMLPATH to include newly built OCaml libraries.
- top_ocaml_lib = os.path.join(config.llvm_lib_dir, "ocaml")
-@@ -318,7 +338,7 @@ def have_cxx_shared_library():
- 
-     try:
-         readobj_cmd = subprocess.Popen(
--            [readobj_exe, "--needed-libs", readobj_exe], stdout=subprocess.PIPE
-+            [readobj_exe, "--needed-libs", readobj_exe], stdout=subprocess.PIPE, env=config.environment
-         )
-     except OSError:
-         print("could not exec llvm-readobj")
-
diff --git a/pkgs/development/compilers/llvm/18/llvm/llvm-textapi-separate-arch-name-enum-label.patch b/pkgs/development/compilers/llvm/18/llvm/llvm-textapi-separate-arch-name-enum-label.patch
deleted file mode 100644
index 887d5859a3d2..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/llvm-textapi-separate-arch-name-enum-label.patch
+++ /dev/null
@@ -1,123 +0,0 @@
---- llvm/include/llvm/TextAPI/Architecture.def
-+++ llvm/include/llvm/TextAPI/Architecture.def
-@@ -13,33 +13,33 @@
- ///
- /// X86 architectures sorted by cpu type and sub type id.
- ///
--ARCHINFO(i386, MachO::CPU_TYPE_I386, MachO::CPU_SUBTYPE_I386_ALL, 32)
--ARCHINFO(x86_64, MachO::CPU_TYPE_X86_64, MachO::CPU_SUBTYPE_X86_64_ALL, 64)
--ARCHINFO(x86_64h, MachO::CPU_TYPE_X86_64, MachO::CPU_SUBTYPE_X86_64_H, 64)
-+ARCHINFO(i386, i386, MachO::CPU_TYPE_I386, MachO::CPU_SUBTYPE_I386_ALL, 32)
-+ARCHINFO(x86_64, x86_64, MachO::CPU_TYPE_X86_64, MachO::CPU_SUBTYPE_X86_64_ALL, 64)
-+ARCHINFO(x86_64h, x86_64h, MachO::CPU_TYPE_X86_64, MachO::CPU_SUBTYPE_X86_64_H, 64)
- 
- 
- ///
- /// ARM architectures sorted by cpu sub type id.
- ///
--ARCHINFO(armv4t, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V4T, 32)
--ARCHINFO(armv6, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V6, 32)
--ARCHINFO(armv5, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V5TEJ, 32)
--ARCHINFO(armv7, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7, 32)
--ARCHINFO(armv7s, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7S, 32)
--ARCHINFO(armv7k, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7K, 32)
--ARCHINFO(armv6m, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V6M, 32)
--ARCHINFO(armv7m, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7M, 32)
--ARCHINFO(armv7em, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7EM, 32)
-+ARCHINFO(armv4t, armv4t, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V4T, 32)
-+ARCHINFO(armv6, armv6, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V6, 32)
-+ARCHINFO(armv5, armv5, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V5TEJ, 32)
-+ARCHINFO(armv7, armv7, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7, 32)
-+ARCHINFO(armv7s, armv7s, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7S, 32)
-+ARCHINFO(armv7k, armv7k, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7K, 32)
-+ARCHINFO(armv6m, armv6m, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V6M, 32)
-+ARCHINFO(armv7m, armv7m, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7M, 32)
-+ARCHINFO(armv7em, armv7em, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7EM, 32)
- 
- 
- ///
- /// ARM64 architectures sorted by cpu sub type id.
- ///
--ARCHINFO(arm64, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64_ALL, 64)
--ARCHINFO(arm64e, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64E, 64)
-+ARCHINFO(arm64, arm64, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64_ALL, 64)
-+ARCHINFO(arm64e, arm64e, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64E, 64)
- 
- 
- ///
- /// ARM64_32 architectures sorted by cpu sub type id
- ///
--ARCHINFO(arm64_32, MachO::CPU_TYPE_ARM64_32, MachO::CPU_SUBTYPE_ARM64_32_V8, 32)
-+ARCHINFO(arm64_32, arm64_32, MachO::CPU_TYPE_ARM64_32, MachO::CPU_SUBTYPE_ARM64_32_V8, 32)
---- llvm/include/llvm/TextAPI/Architecture.h
-+++ llvm/include/llvm/TextAPI/Architecture.h
-@@ -26,7 +26,7 @@
- 
- /// Defines the architecture slices that are supported by Text-based Stub files.
- enum Architecture : uint8_t {
--#define ARCHINFO(Arch, Type, SubType, NumBits) AK_##Arch,
-+#define ARCHINFO(Arch, Name, Type, SubType, NumBits) AK_##Arch,
- #include "llvm/TextAPI/Architecture.def"
- #undef ARCHINFO
-   AK_unknown, // this has to go last.
---- llvm/lib/TextAPI/Architecture.cpp
-+++ llvm/lib/TextAPI/Architecture.cpp
-@@ -21,7 +21,7 @@
- namespace MachO {
- 
- Architecture getArchitectureFromCpuType(uint32_t CPUType, uint32_t CPUSubType) {
--#define ARCHINFO(Arch, Type, Subtype, NumBits)                                 \
-+#define ARCHINFO(Arch, Name, Type, Subtype, NumBits)                           \
-   if (CPUType == (Type) &&                                                     \
-       (CPUSubType & ~MachO::CPU_SUBTYPE_MASK) == (Subtype))                    \
-     return AK_##Arch;
-@@ -33,7 +33,7 @@
- 
- Architecture getArchitectureFromName(StringRef Name) {
-   return StringSwitch<Architecture>(Name)
--#define ARCHINFO(Arch, Type, Subtype, NumBits) .Case(#Arch, AK_##Arch)
-+#define ARCHINFO(Arch, Name, Type, Subtype, NumBits) .Case(#Name, AK_##Arch)
- #include "llvm/TextAPI/Architecture.def"
- #undef ARCHINFO
-       .Default(AK_unknown);
-@@ -41,9 +41,9 @@
- 
- StringRef getArchitectureName(Architecture Arch) {
-   switch (Arch) {
--#define ARCHINFO(Arch, Type, Subtype, NumBits)                                 \
-+#define ARCHINFO(Arch, Name, Type, Subtype, NumBits)                           \
-   case AK_##Arch:                                                              \
--    return #Arch;
-+    return #Name;
- #include "llvm/TextAPI/Architecture.def"
- #undef ARCHINFO
-   case AK_unknown:
-@@ -57,7 +57,7 @@
- 
- std::pair<uint32_t, uint32_t> getCPUTypeFromArchitecture(Architecture Arch) {
-   switch (Arch) {
--#define ARCHINFO(Arch, Type, Subtype, NumBits)                                 \
-+#define ARCHINFO(Arch, Name, Type, Subtype, NumBits)                           \
-   case AK_##Arch:                                                              \
-     return std::make_pair(Type, Subtype);
- #include "llvm/TextAPI/Architecture.def"
-@@ -77,7 +77,7 @@
- 
- bool is64Bit(Architecture Arch) {
-   switch (Arch) {
--#define ARCHINFO(Arch, Type, Subtype, NumBits)                                 \
-+#define ARCHINFO(Arch, Name, Type, Subtype, NumBits)                           \
-   case AK_##Arch:                                                              \
-     return NumBits == 64;
- #include "llvm/TextAPI/Architecture.def"
---- llvm/lib/TextAPI/TextStubCommon.cpp
-+++ llvm/lib/TextAPI/TextStubCommon.cpp
-@@ -133,7 +133,7 @@
- 
- void ScalarBitSetTraits<ArchitectureSet>::bitset(IO &IO,
-                                                  ArchitectureSet &Archs) {
--#define ARCHINFO(arch, type, subtype, numbits)                                 \
-+#define ARCHINFO(arch, name, type, subtype, numbits)                           \
-   IO.bitSetCase(Archs, #arch, 1U << static_cast<int>(AK_##arch));
- #include "llvm/TextAPI/Architecture.def"
- #undef ARCHINFO
diff --git a/pkgs/development/compilers/llvm/18/llvm/polly-lit-cfg-add-libs-to-dylib-path.patch b/pkgs/development/compilers/llvm/18/llvm/polly-lit-cfg-add-libs-to-dylib-path.patch
deleted file mode 100644
index 1354ad267314..000000000000
--- a/pkgs/development/compilers/llvm/18/llvm/polly-lit-cfg-add-libs-to-dylib-path.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/tools/polly/test/lit.cfg b/tools/polly/test/lit.cfg
-index 41e3a589c61e..09f3b17498b0 100644
---- a/tools/polly/test/lit.cfg
-+++ b/tools/polly/test/lit.cfg
-@@ -36,9 +36,17 @@ base_paths = [config.llvm_tools_dir, config.environment['PATH']]
- path = os.path.pathsep.join(base_paths + config.extra_paths)
- config.environment['PATH'] = path
- 
-+# (Copied from polly/test/Unit/lit.cfg)
-+if platform.system() == 'Darwin':
-+    shlibpath_var = 'DYLD_LIBRARY_PATH'
-+elif platform.system() == 'Windows':
-+    shlibpath_var = 'PATH'
-+else:
-+    shlibpath_var = 'LD_LIBRARY_PATH'
-+
- path = os.path.pathsep.join((config.llvm_libs_dir,
--                              config.environment.get('LD_LIBRARY_PATH','')))
--config.environment['LD_LIBRARY_PATH'] = path
-+                              config.environment.get(shlibpath_var,'')))
-+config.environment[shlibpath_var] = path
- 
- llvm_config.use_default_substitutions()
- 
diff --git a/pkgs/development/compilers/llvm/18/mlir/mlir-add-include-cstdint.patch b/pkgs/development/compilers/llvm/18/mlir/mlir-add-include-cstdint.patch
deleted file mode 100644
index 181d53c54184..000000000000
--- a/pkgs/development/compilers/llvm/18/mlir/mlir-add-include-cstdint.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-Rebase of 2 upstream commits:
-https://github.com/llvm/llvm-project/commit/41eb186fbb024898bacc2577fa3b88db0510ba1f
-https://github.com/llvm/llvm-project/commit/101109fc5460d5bb9bb597c6ec77f998093a6687
-
-diff --git a/include/mlir/Dialect/Affine/IR/ValueBoundsOpInterfaceImpl.h b/include/mlir/Dialect/Affine/IR/ValueBoundsOpInterfaceImpl.h
-index 451c466fa0c95..642e99d963ef6 100644
---- a/include/mlir/Dialect/Affine/IR/ValueBoundsOpInterfaceImpl.h
-+++ b/include/mlir/Dialect/Affine/IR/ValueBoundsOpInterfaceImpl.h
-@@ -10,6 +10,7 @@
- #define MLIR_DIALECT_AFFINE_IR_VALUEBOUNDSOPINTERFACEIMPL_H
- 
- #include "mlir/Support/LogicalResult.h"
-+#include <cstdint>
- 
- namespace mlir {
- class DialectRegistry;
-diff --git a/include/mlir/Target/SPIRV/Deserialization.h b/include/mlir/Target/SPIRV/Deserialization.h
-index e39258beeaac8..a346a7fd1e5f7 100644
---- a/include/mlir/Target/SPIRV/Deserialization.h
-+++ b/include/mlir/Target/SPIRV/Deserialization.h
-@@ -15,6 +15,7 @@
- 
- #include "mlir/IR/OwningOpRef.h"
- #include "mlir/Support/LLVM.h"
-+#include <cstdint>
- 
- namespace mlir {
- class MLIRContext;
diff --git a/pkgs/development/compilers/llvm/18/mlir/mlir-tablegen-imported-target.patch b/pkgs/development/compilers/llvm/18/mlir/mlir-tablegen-imported-target.patch
deleted file mode 100644
index 34436e52a956..000000000000
--- a/pkgs/development/compilers/llvm/18/mlir/mlir-tablegen-imported-target.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-diff --git a/cmake/modules/MLIRConfig.cmake.in b/cmake/modules/MLIRConfig.cmake.in
---- a/cmake/modules/MLIRConfig.cmake.in
-+++ b/cmake/modules/MLIRConfig.cmake.in
-@@ -9,8 +9,13 @@ find_package(LLVM ${LLVM_VERSION} EXACT REQUIRED CONFIG
- set(MLIR_EXPORTED_TARGETS "@MLIR_EXPORTS@")
- set(MLIR_CMAKE_DIR "@MLIR_CONFIG_CMAKE_DIR@")
- set(MLIR_INCLUDE_DIRS "@MLIR_CONFIG_INCLUDE_DIRS@")
--set(MLIR_TABLEGEN_EXE "@MLIR_CONFIG_TABLEGEN_EXE@")
--set(MLIR_PDLL_TABLEGEN_EXE "@MLIR_CONFIG_PDLL_TABLEGEN_EXE@")
-+# Allow users to override tablegen executables (e.g. for sandboxed builds).
-+if(NOT MLIR_TABLEGEN_EXE)
-+  set(MLIR_TABLEGEN_EXE "@MLIR_CONFIG_TABLEGEN_EXE@")
-+endif()
-+if(NOT MLIR_PDLL_TABLEGEN_EXE)
-+  set(MLIR_PDLL_TABLEGEN_EXE "@MLIR_CONFIG_PDLL_TABLEGEN_EXE@")
-+endif()
- set(MLIR_INSTALL_AGGREGATE_OBJECTS "@MLIR_INSTALL_AGGREGATE_OBJECTS@")
- set(MLIR_ENABLE_BINDINGS_PYTHON "@MLIR_ENABLE_BINDINGS_PYTHON@")
- set(MLIR_ENABLE_EXECUTION_ENGINE "@MLIR_ENABLE_EXECUTION_ENGINE@")
-@@ -34,6 +39,29 @@ if(NOT TARGET MLIRSupport)
-   @MLIR_CONFIG_INCLUDE_EXPORTS@
- endif()
-
-+# Ensure MLIR_TABLEGEN_EXE is a full path and has a corresponding imported
-+# target. In install trees, MLIR_TABLEGEN_EXE may be a bare name
-+# ("mlir-tblgen") rather than an absolute path. Resolve it so that
-+# TableGen.cmake can use it as both a COMMAND and a DEPENDS entry.
-+if(MLIR_TABLEGEN_EXE AND NOT IS_ABSOLUTE "${MLIR_TABLEGEN_EXE}"
-+    AND NOT TARGET "${MLIR_TABLEGEN_EXE}")
-+  find_program(_mlir_tblgen_exe "${MLIR_TABLEGEN_EXE}"
-+    HINTS "${LLVM_TOOLS_BINARY_DIR}")
-+  if(_mlir_tblgen_exe)
-+    set(MLIR_TABLEGEN_EXE "${_mlir_tblgen_exe}")
-+  endif()
-+  unset(_mlir_tblgen_exe)
-+endif()
-+
-+if(NOT TARGET mlir-tblgen AND MLIR_TABLEGEN_EXE)
-+  add_executable(mlir-tblgen IMPORTED GLOBAL)
-+  set_target_properties(mlir-tblgen PROPERTIES
-+    IMPORTED_LOCATION "${MLIR_TABLEGEN_EXE}")
-+endif()
-+if(NOT DEFINED MLIR_TABLEGEN_TARGET)
-+  set(MLIR_TABLEGEN_TARGET mlir-tblgen)
-+endif()
-+
- # By creating these targets here, subprojects that depend on MLIR's
- # tablegen-generated headers can always depend on these targets whether building
- # in-tree with MLIR or not.
diff --git a/pkgs/development/compilers/llvm/18/openmp/fix-find-tool.patch b/pkgs/development/compilers/llvm/18/openmp/fix-find-tool.patch
deleted file mode 100644
index b7f51196f7ba..000000000000
--- a/pkgs/development/compilers/llvm/18/openmp/fix-find-tool.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/libomptarget/DeviceRTL/CMakeLists.txt b/libomptarget/DeviceRTL/CMakeLists.txt
-index 630947abec7e..9f032dc7bd3f 100644
---- a/libomptarget/DeviceRTL/CMakeLists.txt
-+++ b/libomptarget/DeviceRTL/CMakeLists.txt
-@@ -27,10 +27,10 @@ endif()
- if (LLVM_DIR)
-   # Builds that use pre-installed LLVM have LLVM_DIR set.
-   # A standalone or LLVM_ENABLE_RUNTIMES=openmp build takes this route
--  find_program(CLANG_TOOL clang PATHS ${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH)
-+  find_program(CLANG_TOOL clang PATHS ${LLVM_TOOLS_BINARY_DIR})
-   find_program(PACKAGER_TOOL clang-offload-packager PATHS ${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH)
-   find_program(LINK_TOOL llvm-link PATHS ${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH)
--  find_program(OPT_TOOL opt PATHS ${LLVM_TOOLS_BINARY_DIR} NO_DEFAULT_PATH)
-+  find_program(OPT_TOOL opt PATHS ${LLVM_TOOLS_BINARY_DIR})
-   if ((NOT CLANG_TOOL) OR (NOT LINK_TOOL) OR (NOT OPT_TOOL) OR (NOT PACKAGER_TOOL))
-     libomptarget_say("Not building DeviceRTL. Missing clang: ${CLANG_TOOL}, llvm-link: ${LINK_TOOL}, opt: ${OPT_TOOL}, or clang-offload-packager: ${PACKAGER_TOOL}")
-     return()
diff --git a/pkgs/development/compilers/llvm/18/openmp/run-lit-directly.patch b/pkgs/development/compilers/llvm/18/openmp/run-lit-directly.patch
deleted file mode 100644
index e69de29bb2d1..000000000000
diff --git a/pkgs/development/compilers/llvm/19/clang/purity.patch b/pkgs/development/compilers/llvm/19/clang/purity.patch
new file mode 100644
index 000000000000..5ce14a3479a0
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/clang/purity.patch
@@ -0,0 +1,25 @@
+From 4add81bba40dcec62c4ea4481be8e35ac53e89d8 Mon Sep 17 00:00:00 2001
+From: Will Dietz <w@wdtz.org>
+Date: Thu, 18 May 2017 11:56:12 -0500
+Subject: [PATCH] "purity" patch for 5.0
+
+---
+ lib/Driver/ToolChains/Gnu.cpp | 3 ---
+ 1 file changed, 3 deletions(-)
+
+diff --git a/lib/Driver/ToolChains/Gnu.cpp b/lib/Driver/ToolChains/Gnu.cpp
+index fe3c0191bb..c6a482bece 100644
+--- a/lib/Driver/ToolChains/Gnu.cpp
++++ b/lib/Driver/ToolChains/Gnu.cpp
+@@ -446,9 +446,6 @@ void tools::gnutools::Linker::ConstructJob(Compilation &C, const JobAction &JA,
+                            ToolChain.isPIEDefault(Args));
+       if (IsPIE)
+         CmdArgs.push_back("-pie");
+-      CmdArgs.push_back("-dynamic-linker");
+-      CmdArgs.push_back(Args.MakeArgString(Twine(D.DyldPrefix) +
+-                                           ToolChain.getDynamicLinker(Args)));
+     }
+   }
+ 
+-- 
+2.11.0
diff --git a/pkgs/development/compilers/llvm/19/compiler-rt/X86-support-extension.patch b/pkgs/development/compilers/llvm/19/compiler-rt/X86-support-extension.patch
new file mode 100644
index 000000000000..07013e5a6825
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/compiler-rt/X86-support-extension.patch
@@ -0,0 +1,21 @@
+diff --git a/lib/builtins/CMakeLists.txt b/lib/builtins/CMakeLists.txt
+index 3a66dd9c3fb..7efc85d9f9f 100644
+--- a/lib/builtins/CMakeLists.txt
++++ b/lib/builtins/CMakeLists.txt
+@@ -348,4 +348,8 @@ if (NOT MSVC)
+ 
++  set(i486_SOURCES ${i386_SOURCES})
++  set(i586_SOURCES ${i386_SOURCES})
++  set(i686_SOURCES ${i386_SOURCES})
++
+   if (WIN32)
+     set(i386_SOURCES
+       ${i386_SOURCES}
+@@ -723,6 +723,7 @@ else ()
+   endif()
+ 
+   foreach (arch ${BUILTIN_SUPPORTED_ARCH})
++      message("arch: ${arch}")
+     if (CAN_TARGET_${arch})
+       # For ARM archs, exclude any VFP builtins if VFP is not supported
+       if (${arch} MATCHES "^(arm|armhf|armv7|armv7s|armv7k|armv7m|armv7em)$")
diff --git a/pkgs/development/compilers/llvm/19/compiler-rt/normalize-var.patch b/pkgs/development/compilers/llvm/19/compiler-rt/normalize-var.patch
new file mode 100644
index 000000000000..2b25fd4a0744
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/compiler-rt/normalize-var.patch
@@ -0,0 +1,16 @@
+diff --git a/cmake/Modules/CompilerRTUtils.cmake b/cmake/Modules/CompilerRTUtils.cmake
+index 4c85551d7766..297d7a47c54b 100644
+--- a/cmake/Modules/CompilerRTUtils.cmake
++++ b/cmake/Modules/CompilerRTUtils.cmake
+@@ -328,8 +328,9 @@ macro(load_llvm_config)
+     endif()
+   endif()
+ 
+-  set(LLVM_LIBRARY_OUTPUT_INTDIR
+-    ${LLVM_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX})
++  get_filename_component(LLVM_LIBRARY_OUTPUT_INTDIR
++    ${LLVM_BINARY_DIR}/${CMAKE_CFG_INTDIR}/lib${LLVM_LIBDIR_SUFFIX}
++    REALPATH)
+ 
+   set(LLVM_MAIN_SRC_DIR "${LLVM_MAIN_SRC_DIR_DEFAULT}" CACHE PATH "Path to LLVM source tree")
+   message(STATUS "LLVM_MAIN_SRC_DIR: \"${LLVM_MAIN_SRC_DIR}\"")
diff --git a/pkgs/development/compilers/llvm/19/lld/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/19/lld/gnu-install-dirs.patch
new file mode 100644
index 000000000000..6c73a240ab6d
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/lld/gnu-install-dirs.patch
@@ -0,0 +1,15 @@
+diff --git a/cmake/modules/AddLLD.cmake b/cmake/modules/AddLLD.cmake
+index d3924f7243d4..42a7cd62281c 100644
+--- a/cmake/modules/AddLLD.cmake
++++ b/cmake/modules/AddLLD.cmake
+@@ -18,8 +18,8 @@ macro(add_lld_library name)
+     install(TARGETS ${name}
+       COMPONENT ${name}
+       ${export_to_lldtargets}
+-      LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX}
+-      ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX}
++      LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
++      ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
+       RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
+ 
+     if (${ARG_SHARED} AND NOT CMAKE_CONFIGURATION_TYPES)
diff --git a/pkgs/development/compilers/llvm/19/lldb/backport-ParseTrieEntries-fixes.patch b/pkgs/development/compilers/llvm/19/lldb/backport-ParseTrieEntries-fixes.patch
new file mode 100644
index 000000000000..f165c7e9ebbe
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/lldb/backport-ParseTrieEntries-fixes.patch
@@ -0,0 +1,124 @@
+diff --git a/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp b/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
+index 2c7005449f..e0c426afa0 100644
+--- a/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
++++ b/source/Plugins/ObjectFile/Mach-O/ObjectFileMachO.cpp
+@@ -137,6 +137,14 @@
+ using namespace lldb_private;
+ using namespace llvm::MachO;
+ 
++/// Upper bound on the length of a symbol name assembled from export-trie edge
++/// labels.  A corrupt trie can encode an edge label whose terminator is far
++/// away in the trie data, so a single label is many megabytes long; appending
++/// it to the running name would otherwise request an unbounded allocation.  No
++/// legitimate symbol name comes close to this size.  Also 1 MiB is the
++/// symbol length limit in ld.
++static constexpr size_t kMaxTrieSymbolNameLength = 1 << 20; // 1 MiB
++
+ LLDB_PLUGIN_DEFINE(ObjectFileMachO)
+ 
+ static void PrintRegisterValue(RegisterContext *reg_ctx, const char *name,
+@@ -2050,15 +2058,21 @@
+   }
+ };
+ 
+-static bool ParseTrieEntries(DataExtractor &data, lldb::offset_t offset,
+-                             const bool is_arm, addr_t text_seg_base_addr,
+-                             std::vector<llvm::StringRef> &nameSlices,
+-                             std::set<lldb::addr_t> &resolver_addresses,
+-                             std::vector<TrieEntryWithOffset> &reexports,
+-                             std::vector<TrieEntryWithOffset> &ext_symbols) {
++static bool ParseTrieEntriesImpl(DataExtractor &data, lldb::offset_t offset,
++                          const bool is_arm, addr_t text_seg_base_addr,
++                          std::string &prefix,
++                          std::set<lldb::addr_t> &resolver_addresses,
++                          std::vector<TrieEntryWithOffset> &reexports,
++                          std::vector<TrieEntryWithOffset> &ext_symbols,
++                          std::set<lldb::offset_t> &visited_nodes) {
+   if (!data.ValidOffset(offset))
+     return true;
+ 
++  // Every node in a well-formed trie is reached by exactly one path, so a node
++  // offset seen twice means the trie is corrupt.
++  if (!visited_nodes.insert(offset).second)
++    return false;
++
+   // Terminal node -- end of a branch, possibly add this to
+   // the symbol table or resolver table.
+   const uint64_t terminalSize = data.GetULEB128(&offset);
+@@ -2098,14 +2112,9 @@
+       add_this_entry = true;
+     }
+     if (add_this_entry) {
+-      std::string name;
+-      if (!nameSlices.empty()) {
+-        for (auto name_slice : nameSlices)
+-          name.append(name_slice.data(), name_slice.size());
+-      }
+-      if (name.size() > 1) {
++      if (prefix.size() > 1) {
+         // Skip the leading '_'
+-        e.entry.name.SetCStringWithLength(name.c_str() + 1, name.size() - 1);
++        e.entry.name.SetString(llvm::StringRef(prefix).drop_front());
+       }
+       if (import_name) {
+         // Skip the leading '_'
+@@ -2126,23 +2135,36 @@
+   const uint8_t childrenCount = data.GetU8(&children_offset);
+   for (uint8_t i = 0; i < childrenCount; ++i) {
+     const char *cstr = data.GetCStr(&children_offset);
+-    if (cstr)
+-      nameSlices.push_back(llvm::StringRef(cstr));
+-    else
++    if (!cstr)
+       return false; // Corrupt data
++    if (prefix.size() + llvm::StringRef(cstr).size() > kMaxTrieSymbolNameLength)
++      return false; // Corrupt data: implausibly long symbol name.
++    const size_t prevSize = prefix.size();
++    prefix.append(cstr);
+     lldb::offset_t childNodeOffset = data.GetULEB128(&children_offset);
+-    if (childNodeOffset) {
+-      if (!ParseTrieEntries(data, childNodeOffset, is_arm, text_seg_base_addr,
+-                            nameSlices, resolver_addresses, reexports,
+-                            ext_symbols)) {
+-        return false;
+-      }
+-    }
+-    nameSlices.pop_back();
++    // A child offset of 0 points back at the root; like any other repeated
++    // offset it is a cycle, which ParseTrieEntriesImpl rejects as corrupt.
++    if (!ParseTrieEntriesImpl(data, childNodeOffset, is_arm, text_seg_base_addr,
++                              prefix, resolver_addresses, reexports,
++                              ext_symbols, visited_nodes))
++      return false;
++    prefix.resize(prevSize);
+   }
+   return true;
+ }
+ 
++static bool ParseTrieEntries(
++    DataExtractor &data, const bool is_arm, lldb::addr_t text_seg_base_addr,
++    std::set<lldb::addr_t> &resolver_addresses,
++    std::vector<TrieEntryWithOffset> &reexports,
++    std::vector<TrieEntryWithOffset> &ext_symbols) {
++  lldb::offset_t offset = 0;
++  std::set<lldb::offset_t> visited_nodes;
++  std::string prefix;
++  return ParseTrieEntriesImpl(data, offset, is_arm, text_seg_base_addr, prefix,
++                              resolver_addresses, reexports, ext_symbols,
++                              visited_nodes);
++}
+ static SymbolType GetSymbolType(const char *&symbol_name,
+                                 bool &demangled_is_synthesized,
+                                 const SectionSP &text_section_sp,
+@@ -2666,9 +2688,8 @@
+     lldb::addr_t text_segment_file_addr = LLDB_INVALID_ADDRESS;
+     if (text_segment_sp)
+       text_segment_file_addr = text_segment_sp->GetFileAddress();
+-    std::vector<llvm::StringRef> nameSlices;
+-    ParseTrieEntries(dyld_trie_data, 0, is_arm, text_segment_file_addr,
+-                     nameSlices, resolver_addresses, reexport_trie_entries,
++    ParseTrieEntries(dyld_trie_data, is_arm, text_segment_file_addr,
++                     resolver_addresses, reexport_trie_entries,
+                      external_sym_trie_entries);
+   }
+ 
diff --git a/pkgs/development/compilers/llvm/19/lldb/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/19/lldb/gnu-install-dirs.patch
new file mode 100644
index 000000000000..ec550764be81
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/lldb/gnu-install-dirs.patch
@@ -0,0 +1,68 @@
+diff --git a/bindings/lua/CMakeLists.txt b/bindings/lua/CMakeLists.txt
+index 1a739a980..59f8fc3a0 100644
+--- a/bindings/lua/CMakeLists.txt
++++ b/bindings/lua/CMakeLists.txt
+@@ -56,7 +56,7 @@ function(finish_swig_lua swig_target lldb_lua_bindings_dir lldb_lua_target_dir)
+   if(LLDB_BUILD_FRAMEWORK)
+     set(LLDB_LUA_INSTALL_PATH ${LLDB_FRAMEWORK_INSTALL_DIR}/LLDB.framework/Resources/Python)
+   else()
+-    set(LLDB_LUA_INSTALL_PATH ${LLDB_LUA_RELATIVE_PATH})
++    set(LLDB_LUA_INSTALL_PATH ${CMAKE_INSTALL_LIBDIR}/../${LLDB_LUA_RELATIVE_PATH})
+   endif()
+   install(DIRECTORY ${lldb_lua_target_dir}/
+           DESTINATION ${LLDB_LUA_INSTALL_PATH}
+diff --git a/bindings/python/CMakeLists.txt b/bindings/python/CMakeLists.txt
+index c631faf52ac3..1d92d069960b 100644
+--- a/bindings/python/CMakeLists.txt
++++ b/bindings/python/CMakeLists.txt
+@@ -160,7 +160,7 @@ function(finish_swig_python swig_target lldb_python_bindings_dir lldb_python_tar
+   if(LLDB_BUILD_FRAMEWORK)
+     set(LLDB_PYTHON_INSTALL_PATH ${LLDB_FRAMEWORK_INSTALL_DIR}/LLDB.framework/Versions/${LLDB_FRAMEWORK_VERSION}/Resources/Python)
+   else()
+-    set(LLDB_PYTHON_INSTALL_PATH ${LLDB_PYTHON_RELATIVE_PATH})
++    set(LLDB_PYTHON_INSTALL_PATH ${CMAKE_INSTALL_LIBDIR}/../${LLDB_PYTHON_RELATIVE_PATH})
+   endif()
+   if (NOT CMAKE_CFG_INTDIR STREQUAL  ".")
+     string(REPLACE ${CMAKE_CFG_INTDIR} "\$\{CMAKE_INSTALL_CONFIG_NAME\}" LLDB_PYTHON_INSTALL_PATH ${LLDB_PYTHON_INSTALL_PATH})
+diff --git a/cmake/modules/AddLLDB.cmake b/cmake/modules/AddLLDB.cmake
+index 3291a7c808e1..b27d27ce6a87 100644
+--- a/cmake/modules/AddLLDB.cmake
++++ b/cmake/modules/AddLLDB.cmake
+@@ -109,7 +109,7 @@ function(add_lldb_library name)
+   endif()
+ 
+   if(PARAM_SHARED)
+-    set(install_dest lib${LLVM_LIBDIR_SUFFIX})
++    set(install_dest ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX})
+     if(PARAM_INSTALL_PREFIX)
+       set(install_dest ${PARAM_INSTALL_PREFIX})
+     endif()
+diff --git a/tools/intel-features/CMakeLists.txt b/tools/intel-features/CMakeLists.txt
+index 7d48491ec89a..c04543585588 100644
+--- a/tools/intel-features/CMakeLists.txt
++++ b/tools/intel-features/CMakeLists.txt
+@@ -30,4 +30,4 @@ add_lldb_library(lldbIntelFeatures SHARED
+   )
+ 
+ install(TARGETS lldbIntelFeatures
+-  LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX})
++  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX})
+diff --git a/source/API/CMakeLists.txt b/source/API/CMakeLists.txt
+index 7d48491ec89a..c04543585588 100644
+--- a/source/API/CMakeLists.txt	2024-05-30 18:59:13.449269853 -0700
++++ b/source/API/CMakeLists.txt	2024-05-30 19:00:33.721858164 -0700
+@@ -115,14 +115,6 @@
+   ${option_install_prefix}
+ )
+ 
+-# lib/pythonX.Y/dist-packages/lldb/_lldb.so is a symlink to lib/liblldb.so,
+-# which depends on lib/libLLVM*.so (BUILD_SHARED_LIBS) or lib/libLLVM-10git.so
+-# (LLVM_LINK_LLVM_DYLIB). Add an additional rpath $ORIGIN/../../../../lib so
+-# that _lldb.so can be loaded from Python.
+-if(LLDB_ENABLE_PYTHON AND (BUILD_SHARED_LIBS OR LLVM_LINK_LLVM_DYLIB) AND UNIX AND NOT APPLE)
+-  set_property(TARGET liblldb APPEND PROPERTY INSTALL_RPATH "\$ORIGIN/../../../../lib${LLVM_LIBDIR_SUFFIX}")
+-endif()
+-
+ if(Python3_RPATH)
+   set_property(TARGET liblldb APPEND PROPERTY INSTALL_RPATH "${Python3_RPATH}")
+   set_property(TARGET liblldb APPEND PROPERTY BUILD_RPATH   "${Python3_RPATH}")
diff --git a/pkgs/development/compilers/llvm/19/llvm/align-__linkedit-entries-to-pointer-size.patch b/pkgs/development/compilers/llvm/19/llvm/align-__linkedit-entries-to-pointer-size.patch
new file mode 100644
index 000000000000..44455c79ad89
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/align-__linkedit-entries-to-pointer-size.patch
@@ -0,0 +1,946 @@
+diff --git a/lib/ObjCopy/MachO/MachOLayoutBuilder.cpp b/lib/ObjCopy/MachO/MachOLayoutBuilder.cpp
+index a3d4ba3a94..3597af7471 100644
+--- a/lib/ObjCopy/MachO/MachOLayoutBuilder.cpp
++++ b/lib/ObjCopy/MachO/MachOLayoutBuilder.cpp
+@@ -236,24 +236,27 @@
+          "Incorrect tail offset");
+   Offset = std::max(Offset, HeaderSize + O.Header.SizeOfCmds);
+ 
++  const uint64_t LinkEditAlign = Is64Bit ? 8 : 4;
++  Offset = alignToPowerOf2(Offset, LinkEditAlign);
++
+   // The exports trie can be in either LC_DYLD_INFO or in
+   // LC_DYLD_EXPORTS_TRIE, but not both.
+-  size_t DyldInfoExportsTrieSize = 0;
+-  size_t DyldExportsTrieSize = 0;
++  uint64_t DyldInfoExportsTrieRawSize = 0;
++  uint64_t DyldExportsTrieRawSize = 0;
+   for (const auto &LC : O.LoadCommands) {
+     switch (LC.MachOLoadCommand.load_command_data.cmd) {
+     case MachO::LC_DYLD_INFO:
+     case MachO::LC_DYLD_INFO_ONLY:
+-      DyldInfoExportsTrieSize = O.Exports.Trie.size();
++      DyldInfoExportsTrieRawSize = O.Exports.Trie.size();
+       break;
+     case MachO::LC_DYLD_EXPORTS_TRIE:
+-      DyldExportsTrieSize = O.Exports.Trie.size();
++      DyldExportsTrieRawSize = O.Exports.Trie.size();
+       break;
+     default:
+       break;
+     }
+   }
+-  assert((DyldInfoExportsTrieSize == 0 || DyldExportsTrieSize == 0) &&
++  assert((DyldInfoExportsTrieRawSize == 0 || DyldExportsTrieRawSize == 0) &&
+          "Export trie in both LCs");
+ 
+   uint64_t NListSize = Is64Bit ? sizeof(MachO::nlist_64) : sizeof(MachO::nlist);
+@@ -264,28 +267,43 @@
+   // trie, chained fixups, dyld exports trie, function starts, data-in-code,
+   // symbol table, indirect symbol table, symbol table strings,
+   // dylib codesign drs, and code signature.
+-  auto updateOffset = [&Offset](size_t Size) {
++  auto updateOffset = [&Offset, LinkEditAlign](uint64_t Size) {
+     uint64_t PreviousOffset = Offset;
+-    Offset += Size;
+-    return PreviousOffset;
++    // Match ld64 and lld-macho behavior by aligning all LINKEDIT entries to
++    // pointer size. This is safe because zero padding is valid for all entries.
++    uint64_t PaddedSize = alignToPowerOf2(Size, LinkEditAlign);
++    Offset += PaddedSize;
++    return std::make_pair(PreviousOffset, PaddedSize);
+   };
+ 
+-  uint64_t StartOfRebaseInfo = updateOffset(O.Rebases.Opcodes.size());
+-  uint64_t StartOfBindingInfo = updateOffset(O.Binds.Opcodes.size());
+-  uint64_t StartOfWeakBindingInfo = updateOffset(O.WeakBinds.Opcodes.size());
+-  uint64_t StartOfLazyBindingInfo = updateOffset(O.LazyBinds.Opcodes.size());
+-  uint64_t StartOfExportTrie = updateOffset(DyldInfoExportsTrieSize);
+-  uint64_t StartOfChainedFixups = updateOffset(O.ChainedFixups.Data.size());
+-  uint64_t StartOfDyldExportsTrie = updateOffset(DyldExportsTrieSize);
+-  uint64_t StartOfFunctionStarts = updateOffset(O.FunctionStarts.Data.size());
+-  uint64_t StartOfDataInCode = updateOffset(O.DataInCode.Data.size());
+-  uint64_t StartOfLinkerOptimizationHint =
++  auto [StartOfRebaseInfo, RebaseInfoSize] =
++      updateOffset(O.Rebases.Opcodes.size());
++  auto [StartOfBindingInfo, BindingInfoSize] =
++      updateOffset(O.Binds.Opcodes.size());
++  auto [StartOfWeakBindingInfo, WeakBindingInfoSize] =
++      updateOffset(O.WeakBinds.Opcodes.size());
++  auto [StartOfLazyBindingInfo, LazyBindingInfoSize] =
++      updateOffset(O.LazyBinds.Opcodes.size());
++  auto [StartOfExportTrie, ExportTrieSize] =
++      updateOffset(DyldInfoExportsTrieRawSize);
++  auto [StartOfChainedFixups, ChainedFixupsSize] =
++      updateOffset(O.ChainedFixups.Data.size());
++  auto [StartOfDyldExportsTrie, DyldExportsTrieSize] =
++      updateOffset(DyldExportsTrieRawSize);
++  auto [StartOfFunctionStarts, FunctionStartsSize] =
++      updateOffset(O.FunctionStarts.Data.size());
++  auto [StartOfDataInCode, DataInCodeSize] =
++      updateOffset(O.DataInCode.Data.size());
++  auto [StartOfLinkerOptimizationHint, LinkerOptimizationHintSize] =
+       updateOffset(O.LinkerOptimizationHint.Data.size());
+-  uint64_t StartOfSymbols = updateOffset(NListSize * O.SymTable.Symbols.size());
++  uint64_t StartOfSymbols =
++      updateOffset(NListSize * O.SymTable.Symbols.size()).first;
+   uint64_t StartOfIndirectSymbols =
+-      updateOffset(sizeof(uint32_t) * O.IndirectSymTable.Symbols.size());
+-  uint64_t StartOfSymbolStrings = updateOffset(StrTableBuilder.getSize());
+-  uint64_t StartOfDylibCodeSignDRs = updateOffset(O.DylibCodeSignDRs.Data.size());
++      updateOffset(sizeof(uint32_t) * O.IndirectSymTable.Symbols.size()).first;
++  auto [StartOfSymbolStrings, SymbolStringsSize] =
++      updateOffset(StrTableBuilder.getSize());
++  auto [StartOfDylibCodeSignDRs, DylibCodeSignDRsSize] =
++      updateOffset(O.DylibCodeSignDRs.Data.size());
+ 
+   uint64_t StartOfCodeSignature = Offset;
+   uint32_t CodeSignatureSize = 0;
+@@ -344,13 +362,13 @@
+       break;
+     case MachO::LC_DYLIB_CODE_SIGN_DRS:
+       MLC.linkedit_data_command_data.dataoff = StartOfDylibCodeSignDRs;
+-      MLC.linkedit_data_command_data.datasize = O.DylibCodeSignDRs.Data.size();
++      MLC.linkedit_data_command_data.datasize = DylibCodeSignDRsSize;
+       break;
+     case MachO::LC_SYMTAB:
+       MLC.symtab_command_data.symoff = StartOfSymbols;
+       MLC.symtab_command_data.nsyms = O.SymTable.Symbols.size();
+       MLC.symtab_command_data.stroff = StartOfSymbolStrings;
+-      MLC.symtab_command_data.strsize = StrTableBuilder.getSize();
++      MLC.symtab_command_data.strsize = SymbolStringsSize;
+       break;
+     case MachO::LC_DYSYMTAB: {
+       if (MLC.dysymtab_command_data.ntoc != 0 ||
+@@ -372,20 +390,19 @@
+     }
+     case MachO::LC_DATA_IN_CODE:
+       MLC.linkedit_data_command_data.dataoff = StartOfDataInCode;
+-      MLC.linkedit_data_command_data.datasize = O.DataInCode.Data.size();
++      MLC.linkedit_data_command_data.datasize = DataInCodeSize;
+       break;
+     case MachO::LC_LINKER_OPTIMIZATION_HINT:
+       MLC.linkedit_data_command_data.dataoff = StartOfLinkerOptimizationHint;
+-      MLC.linkedit_data_command_data.datasize =
+-          O.LinkerOptimizationHint.Data.size();
++      MLC.linkedit_data_command_data.datasize = LinkerOptimizationHintSize;
+       break;
+     case MachO::LC_FUNCTION_STARTS:
+       MLC.linkedit_data_command_data.dataoff = StartOfFunctionStarts;
+-      MLC.linkedit_data_command_data.datasize = O.FunctionStarts.Data.size();
++      MLC.linkedit_data_command_data.datasize = FunctionStartsSize;
+       break;
+     case MachO::LC_DYLD_CHAINED_FIXUPS:
+       MLC.linkedit_data_command_data.dataoff = StartOfChainedFixups;
+-      MLC.linkedit_data_command_data.datasize = O.ChainedFixups.Data.size();
++      MLC.linkedit_data_command_data.datasize = ChainedFixupsSize;
+       break;
+     case MachO::LC_DYLD_EXPORTS_TRIE:
+       MLC.linkedit_data_command_data.dataoff = StartOfDyldExportsTrie;
+@@ -395,19 +412,19 @@
+     case MachO::LC_DYLD_INFO_ONLY:
+       MLC.dyld_info_command_data.rebase_off =
+           O.Rebases.Opcodes.empty() ? 0 : StartOfRebaseInfo;
+-      MLC.dyld_info_command_data.rebase_size = O.Rebases.Opcodes.size();
++      MLC.dyld_info_command_data.rebase_size = RebaseInfoSize;
+       MLC.dyld_info_command_data.bind_off =
+           O.Binds.Opcodes.empty() ? 0 : StartOfBindingInfo;
+-      MLC.dyld_info_command_data.bind_size = O.Binds.Opcodes.size();
++      MLC.dyld_info_command_data.bind_size = BindingInfoSize;
+       MLC.dyld_info_command_data.weak_bind_off =
+           O.WeakBinds.Opcodes.empty() ? 0 : StartOfWeakBindingInfo;
+-      MLC.dyld_info_command_data.weak_bind_size = O.WeakBinds.Opcodes.size();
++      MLC.dyld_info_command_data.weak_bind_size = WeakBindingInfoSize;
+       MLC.dyld_info_command_data.lazy_bind_off =
+           O.LazyBinds.Opcodes.empty() ? 0 : StartOfLazyBindingInfo;
+-      MLC.dyld_info_command_data.lazy_bind_size = O.LazyBinds.Opcodes.size();
++      MLC.dyld_info_command_data.lazy_bind_size = LazyBindingInfoSize;
+       MLC.dyld_info_command_data.export_off =
+           O.Exports.Trie.empty() ? 0 : StartOfExportTrie;
+-      MLC.dyld_info_command_data.export_size = DyldInfoExportsTrieSize;
++      MLC.dyld_info_command_data.export_size = ExportTrieSize;
+       break;
+     // Note that LC_ENCRYPTION_INFO.cryptoff despite its name and the comment in
+     // <mach-o/loader.h> is not an offset in the binary file, instead, it is a
+diff --git a/lib/ObjCopy/MachO/MachOWriter.cpp b/lib/ObjCopy/MachO/MachOWriter.cpp
+index f416796496..a4924cd1ed 100644
+--- a/lib/ObjCopy/MachO/MachOWriter.cpp
++++ b/lib/ObjCopy/MachO/MachOWriter.cpp
+@@ -25,6 +25,12 @@
+ using namespace llvm::objcopy::macho;
+ using namespace llvm::support::endian;
+ 
++#ifndef NDEBUG
++static uint64_t paddedLinkEditEntrySize(uint64_t Size, bool Is64Bit) {
++  return alignToPowerOf2(Size, Is64Bit ? 8 : 4);
++}
++#endif
++
+ size_t MachOWriter::headerSize() const {
+   return Is64Bit ? sizeof(MachO::mach_header_64) : sizeof(MachO::mach_header);
+ }
+@@ -56,29 +62,34 @@
+         O.LoadCommands[*O.DyLdInfoCommandIndex]
+             .MachOLoadCommand.dyld_info_command_data;
+     if (DyLdInfoCommand.rebase_off) {
+-      assert((DyLdInfoCommand.rebase_size == O.Rebases.Opcodes.size()) &&
++      assert((DyLdInfoCommand.rebase_size ==
++              paddedLinkEditEntrySize(O.Rebases.Opcodes.size(), Is64Bit)) &&
+              "Incorrect rebase opcodes size");
+       Ends.push_back(DyLdInfoCommand.rebase_off + DyLdInfoCommand.rebase_size);
+     }
+     if (DyLdInfoCommand.bind_off) {
+-      assert((DyLdInfoCommand.bind_size == O.Binds.Opcodes.size()) &&
++      assert((DyLdInfoCommand.bind_size ==
++              paddedLinkEditEntrySize(O.Binds.Opcodes.size(), Is64Bit)) &&
+              "Incorrect bind opcodes size");
+       Ends.push_back(DyLdInfoCommand.bind_off + DyLdInfoCommand.bind_size);
+     }
+     if (DyLdInfoCommand.weak_bind_off) {
+-      assert((DyLdInfoCommand.weak_bind_size == O.WeakBinds.Opcodes.size()) &&
++      assert((DyLdInfoCommand.weak_bind_size ==
++              paddedLinkEditEntrySize(O.WeakBinds.Opcodes.size(), Is64Bit)) &&
+              "Incorrect weak bind opcodes size");
+       Ends.push_back(DyLdInfoCommand.weak_bind_off +
+                      DyLdInfoCommand.weak_bind_size);
+     }
+     if (DyLdInfoCommand.lazy_bind_off) {
+-      assert((DyLdInfoCommand.lazy_bind_size == O.LazyBinds.Opcodes.size()) &&
++      assert((DyLdInfoCommand.lazy_bind_size ==
++              paddedLinkEditEntrySize(O.LazyBinds.Opcodes.size(), Is64Bit)) &&
+              "Incorrect lazy bind opcodes size");
+       Ends.push_back(DyLdInfoCommand.lazy_bind_off +
+                      DyLdInfoCommand.lazy_bind_size);
+     }
+     if (DyLdInfoCommand.export_off) {
+-      assert((DyLdInfoCommand.export_size == O.Exports.Trie.size()) &&
++      assert((DyLdInfoCommand.export_size ==
++              paddedLinkEditEntrySize(O.Exports.Trie.size(), Is64Bit)) &&
+              "Incorrect trie size");
+       Ends.push_back(DyLdInfoCommand.export_off + DyLdInfoCommand.export_size);
+     }
+@@ -321,7 +332,8 @@
+       O.LoadCommands[*O.DyLdInfoCommandIndex]
+           .MachOLoadCommand.dyld_info_command_data;
+   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.rebase_off;
+-  assert((DyLdInfoCommand.rebase_size == O.Rebases.Opcodes.size()) &&
++  assert((DyLdInfoCommand.rebase_size ==
++          paddedLinkEditEntrySize(O.Rebases.Opcodes.size(), Is64Bit)) &&
+          "Incorrect rebase opcodes size");
+   memcpy(Out, O.Rebases.Opcodes.data(), O.Rebases.Opcodes.size());
+ }
+@@ -333,7 +345,8 @@
+       O.LoadCommands[*O.DyLdInfoCommandIndex]
+           .MachOLoadCommand.dyld_info_command_data;
+   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.bind_off;
+-  assert((DyLdInfoCommand.bind_size == O.Binds.Opcodes.size()) &&
++  assert((DyLdInfoCommand.bind_size ==
++          paddedLinkEditEntrySize(O.Binds.Opcodes.size(), Is64Bit)) &&
+          "Incorrect bind opcodes size");
+   memcpy(Out, O.Binds.Opcodes.data(), O.Binds.Opcodes.size());
+ }
+@@ -345,7 +358,8 @@
+       O.LoadCommands[*O.DyLdInfoCommandIndex]
+           .MachOLoadCommand.dyld_info_command_data;
+   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.weak_bind_off;
+-  assert((DyLdInfoCommand.weak_bind_size == O.WeakBinds.Opcodes.size()) &&
++  assert((DyLdInfoCommand.weak_bind_size ==
++          paddedLinkEditEntrySize(O.WeakBinds.Opcodes.size(), Is64Bit)) &&
+          "Incorrect weak bind opcodes size");
+   memcpy(Out, O.WeakBinds.Opcodes.data(), O.WeakBinds.Opcodes.size());
+ }
+@@ -357,7 +371,8 @@
+       O.LoadCommands[*O.DyLdInfoCommandIndex]
+           .MachOLoadCommand.dyld_info_command_data;
+   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.lazy_bind_off;
+-  assert((DyLdInfoCommand.lazy_bind_size == O.LazyBinds.Opcodes.size()) &&
++  assert((DyLdInfoCommand.lazy_bind_size ==
++          paddedLinkEditEntrySize(O.LazyBinds.Opcodes.size(), Is64Bit)) &&
+          "Incorrect lazy bind opcodes size");
+   memcpy(Out, O.LazyBinds.Opcodes.data(), O.LazyBinds.Opcodes.size());
+ }
+@@ -369,7 +384,8 @@
+       O.LoadCommands[*O.DyLdInfoCommandIndex]
+           .MachOLoadCommand.dyld_info_command_data;
+   char *Out = (char *)Buf->getBufferStart() + DyLdInfoCommand.export_off;
+-  assert((DyLdInfoCommand.export_size == O.Exports.Trie.size()) &&
++  assert((DyLdInfoCommand.export_size ==
++          paddedLinkEditEntrySize(O.Exports.Trie.size(), Is64Bit)) &&
+          "Incorrect export trie size");
+   memcpy(Out, O.Exports.Trie.data(), O.Exports.Trie.size());
+ }
+@@ -399,7 +415,8 @@
+   const MachO::linkedit_data_command &LinkEditDataCommand =
+       O.LoadCommands[*LCIndex].MachOLoadCommand.linkedit_data_command_data;
+   char *Out = (char *)Buf->getBufferStart() + LinkEditDataCommand.dataoff;
+-  assert((LinkEditDataCommand.datasize == LD.Data.size()) &&
++  assert((LinkEditDataCommand.datasize ==
++          paddedLinkEditEntrySize(LD.Data.size(), Is64Bit)) &&
+          "Incorrect data size");
+   memcpy(Out, LD.Data.data(), LD.Data.size());
+ }
+@@ -576,7 +593,8 @@
+       O.LoadCommands[*O.ExportsTrieCommandIndex]
+           .MachOLoadCommand.linkedit_data_command_data;
+   char *Out = (char *)Buf->getBufferStart() + ExportsTrieCmd.dataoff;
+-  assert((ExportsTrieCmd.datasize == O.Exports.Trie.size()) &&
++  assert((ExportsTrieCmd.datasize ==
++          paddedLinkEditEntrySize(O.Exports.Trie.size(), Is64Bit)) &&
+          "Incorrect export trie size");
+   memcpy(Out, O.Exports.Trie.data(), O.Exports.Trie.size());
+ }
+diff --git a/lib/ObjectYAML/MachOEmitter.cpp b/lib/ObjectYAML/MachOEmitter.cpp
+index c08b389dae..f24f904ffc 100644
+--- a/lib/ObjectYAML/MachOEmitter.cpp
++++ b/lib/ObjectYAML/MachOEmitter.cpp
+@@ -597,9 +597,12 @@
+ }
+ 
+ void MachOWriter::writeDynamicSymbolTable(raw_ostream &OS) {
+-  for (auto Data : Obj.LinkEdit.IndirectSymbols)
+-    OS.write(reinterpret_cast<const char *>(&Data),
+-             sizeof(yaml::Hex32::BaseType));
++  for (auto Data : Obj.LinkEdit.IndirectSymbols) {
++    uint32_t Value = Data;
++    if (Obj.IsLittleEndian != sys::IsLittleEndianHost)
++      MachO::swapStruct(Value);
++    OS.write(reinterpret_cast<const char *>(&Value), sizeof(uint32_t));
++  }
+ }
+ 
+ void MachOWriter::writeFunctionStarts(raw_ostream &OS) {
+diff --git a/test/ObjectYAML/MachO/endianness.yaml b/test/ObjectYAML/MachO/endianness.yaml
+new file mode 100644
+index 0000000000..a0880e4642
+--- /dev/null
++++ b/test/ObjectYAML/MachO/endianness.yaml
+@@ -0,0 +1,207 @@
++# RUN: yaml2obj -DENDIAN=false %s | obj2yaml | FileCheck %s
++# RUN: yaml2obj -DENDIAN=true %s | obj2yaml | FileCheck %s
++
++## Check that yaml2obj writes all endian-sensitive Mach-O fields in object
++## endianness rather than host endianness.
++
++# CHECK: FileHeader:
++# CHECK:   magic:           0xFEEDFACF
++# CHECK:   cputype:         0x1000012
++# CHECK:   cpusubtype:      0x34
++# CHECK:   filetype:        0x1
++# CHECK:   ncmds:           5
++# CHECK:   sizeofcmds:      304
++# CHECK:   flags:           0x1020304
++
++# CHECK: LoadCommands:
++# CHECK:   - cmd:             LC_SEGMENT_64
++# CHECK:     cmdsize:         152
++# CHECK:     segname:         __TEXT
++# CHECK:     vmaddr:          2387509390608836384
++# CHECK:     vmsize:          256
++# CHECK:     fileoff:         336
++# CHECK:     filesize:        4
++# CHECK:     maxprot:         16909060
++# CHECK:     initprot:        84281096
++# CHECK:     nsects:          1
++# CHECK:     flags:           151653132
++# CHECK:     Sections:
++# CHECK:       - sectname:        __text
++# CHECK:         segname:         __TEXT
++# CHECK:         addr:            0x2122232425262728
++# CHECK:         size:            4
++# CHECK:         offset:          0x150
++# CHECK:         align:           2
++# CHECK:         reloff:          0x154
++# CHECK:         nreloc:          1
++# CHECK:         flags:           0x80000400
++# CHECK:         reserved1:       0x1020304
++# CHECK:         reserved2:       0x5060708
++# CHECK:         reserved3:       0x90A0B0C
++# CHECK:         content:         DEADBEEF
++# CHECK:         relocations:
++# CHECK:           - address:         0x1020304
++# CHECK:             symbolnum:       1
++# CHECK:             pcrel:           false
++# CHECK:             length:          3
++# CHECK:             extern:          true
++# CHECK:             type:            2
++# CHECK:             scattered:       false
++# CHECK:             value:           0
++# CHECK:   - cmd:             LC_SYMTAB
++# CHECK:     cmdsize:         24
++# CHECK:     symoff:          356
++# CHECK:     nsyms:           2
++# CHECK:     stroff:          396
++# CHECK:     strsize:         8
++# CHECK:   - cmd:             LC_DYSYMTAB
++# CHECK:     cmdsize:         80
++# CHECK:     ilocalsym:       0
++# CHECK:     nlocalsym:       1
++# CHECK:     iextdefsym:      1
++# CHECK:     nextdefsym:      0
++# CHECK:     iundefsym:       1
++# CHECK:     nundefsym:       1
++# CHECK:     indirectsymoff:  388
++# CHECK:     nindirectsyms:   2
++# CHECK:   - cmd:             LC_DATA_IN_CODE
++# CHECK:     cmdsize:         16
++# CHECK:     dataoff:         348
++# CHECK:     datasize:        8
++# CHECK:   - cmd:             LC_BUILD_VERSION
++# CHECK:     cmdsize:         32
++# CHECK:     platform:        16909060
++# CHECK:     minos:           84281096
++# CHECK:     sdk:             151653132
++# CHECK:     ntools:          1
++# CHECK:     Tools:
++# CHECK:       - tool:            219025168
++# CHECK:         version:         286397204
++
++# CHECK: LinkEditData:
++# CHECK:   NameList:
++# CHECK:     - n_strx:          1
++# CHECK:       n_type:          0x1
++# CHECK:       n_sect:          1
++# CHECK:       n_desc:          4660
++# CHECK:       n_value:         72623859790382856
++# CHECK:     - n_strx:          4
++# CHECK:       n_type:          0x1
++# CHECK:       n_sect:          0
++# CHECK:       n_desc:          22136
++# CHECK:       n_value:         1230066625199609624
++# CHECK:   StringTable:
++# CHECK:     - ''
++# CHECK:     - _a
++# CHECK:     - _b
++# CHECK:     - ''
++# CHECK:   IndirectSymbols: [ 0x1, 0x40000000 ]
++# CHECK:   DataInCode:
++# CHECK:     - Offset:          0x1020304
++# CHECK:       Length:          1286
++# CHECK:       Kind:            0x708
++
++--- !mach-o
++IsLittleEndian: [[ENDIAN]]
++FileHeader:
++  magic:           0xFEEDFACF
++  cputype:         0x01000012
++  cpusubtype:      0x00000034
++  filetype:        0x00000001
++  ncmds:           5
++  sizeofcmds:      304
++  flags:           0x01020304
++  reserved:        0x05060708
++LoadCommands:
++  - cmd:             LC_SEGMENT_64
++    cmdsize:         152
++    segname:         __TEXT
++    vmaddr:          0x2122232425262720
++    vmsize:          0x0000000000000100
++    fileoff:         336
++    filesize:        4
++    maxprot:         0x01020304
++    initprot:        0x05060708
++    nsects:          1
++    flags:           0x090A0B0C
++    Sections:
++      - sectname:        __text
++        segname:         __TEXT
++        addr:            0x2122232425262728
++        size:            4
++        offset:          336
++        align:           2
++        reloff:          340
++        nreloc:          1
++        flags:           0x80000400
++        reserved1:       0x01020304
++        reserved2:       0x05060708
++        reserved3:       0x090A0B0C
++        content:         DEADBEEF
++        relocations:
++          - address:         0x01020304
++            symbolnum:       1
++            pcrel:           false
++            length:          3
++            extern:          true
++            type:            2
++            scattered:       false
++            value:           0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          356
++    nsyms:           2
++    stroff:          396
++    strsize:         8
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       1
++    iextdefsym:      1
++    nextdefsym:      0
++    iundefsym:       1
++    nundefsym:       1
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  388
++    nindirectsyms:   2
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         348
++    datasize:        8
++  - cmd:             LC_BUILD_VERSION
++    cmdsize:         32
++    platform:        0x01020304
++    minos:           0x05060708
++    sdk:             0x090A0B0C
++    ntools:          1
++    Tools:
++      - tool:            0x0D0E0F10
++        version:         0x11121314
++LinkEditData:
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          1
++      n_desc:          0x1234
++      n_value:         0x0102030405060708
++    - n_strx:          4
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0x5678
++      n_value:         0x1112131415161718
++  StringTable: [ '', _a, _b, '' ]
++  IndirectSymbols: [ 0x1, 0x40000000 ]
++  DataInCode:
++    - Offset:          0x01020304
++      Length:          0x0506
++      Kind:            0x0708
++...
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-alignment.test b/test/tools/llvm-objcopy/MachO/linkedit-alignment.test
+new file mode 100644
+index 0000000000..86f826968c
+--- /dev/null
++++ b/test/tools/llvm-objcopy/MachO/linkedit-alignment.test
+@@ -0,0 +1,366 @@
++## This test verifies that all LINKEDIT entry offset and sizes are
++## aligned to the target word size.
++
++# RUN: yaml2obj --docnum=1 %s -o %t.arm64
++# RUN: llvm-objcopy %t.arm64 %t.arm64.copy
++# RUN: obj2yaml %t.arm64.copy > %t.arm64.yaml
++## Print the result twice: first to capture the LINKEDIT offsets and sizes,
++## then to check that the captured values are aligned.
++# RUN: cat %t.arm64.yaml %t.arm64.yaml | FileCheck %s --check-prefix=ARM64
++
++# ARM64: cmd:             LC_SEGMENT_64
++# ARM64: segname:         __LINKEDIT
++# ARM64: fileoff:         [[#ARM64_LINKEDIT_FILEOFF:]]
++# ARM64: filesize:        [[#ARM64_LINKEDIT_FILESIZE:]]
++
++# ARM64: cmd:             LC_DYLD_INFO_ONLY
++# ARM64: rebase_off:      [[#ARM64_REBASE_OFF:]]
++# ARM64: rebase_size:     [[#ARM64_REBASE_SIZE:]]
++# ARM64: bind_off:        [[#ARM64_BIND_OFF:]]
++# ARM64: bind_size:       [[#ARM64_BIND_SIZE:]]
++# ARM64: weak_bind_off:   [[#ARM64_WEAK_BIND_OFF:]]
++# ARM64: weak_bind_size:  [[#ARM64_WEAK_BIND_SIZE:]]
++# ARM64: lazy_bind_off:   [[#ARM64_LAZY_BIND_OFF:]]
++# ARM64: lazy_bind_size:  [[#ARM64_LAZY_BIND_SIZE:]]
++# ARM64: export_off:      [[#ARM64_EXPORT_OFF:]]
++# ARM64: export_size:     [[#ARM64_EXPORT_SIZE:]]
++
++# ARM64: cmd:             LC_SYMTAB
++# ARM64: symoff:          [[#ARM64_SYMOFF:]]
++# ARM64: stroff:          [[#ARM64_STROFF:]]
++# ARM64: strsize:         [[#ARM64_STRSIZE:]]
++
++# ARM64: cmd:             LC_DYSYMTAB
++# ARM64: indirectsymoff:  [[#ARM64_INDIRECTSYMOFF:]]
++
++# ARM64: cmd:             LC_FUNCTION_STARTS
++# ARM64: dataoff:         [[#ARM64_FUNCTION_STARTS_OFF:]]
++# ARM64: datasize:        [[#ARM64_FUNCTION_STARTS_SIZE:]]
++
++# ARM64: cmd:             LC_DATA_IN_CODE
++# ARM64: dataoff:         [[#ARM64_DATA_IN_CODE_OFF:]]
++# ARM64: datasize:        [[#ARM64_DATA_IN_CODE_SIZE:]]
++
++# ARM64: --- !mach-o
++
++# ARM64: cmd:             LC_SEGMENT_64
++# ARM64: segname:         __LINKEDIT
++# ARM64: fileoff:         [[#mul(div(ARM64_LINKEDIT_FILEOFF, 8), 8)]]
++# ARM64: filesize:        [[#mul(div(ARM64_LINKEDIT_FILESIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DYLD_INFO_ONLY
++# ARM64: rebase_off:      [[#mul(div(ARM64_REBASE_OFF, 8), 8)]]
++# ARM64: rebase_size:     [[#mul(div(ARM64_REBASE_SIZE, 8), 8)]]
++# ARM64: bind_off:        [[#mul(div(ARM64_BIND_OFF, 8), 8)]]
++# ARM64: bind_size:       [[#mul(div(ARM64_BIND_SIZE, 8), 8)]]
++# ARM64: weak_bind_off:   [[#mul(div(ARM64_WEAK_BIND_OFF, 8), 8)]]
++# ARM64: weak_bind_size:  [[#mul(div(ARM64_WEAK_BIND_SIZE, 8), 8)]]
++# ARM64: lazy_bind_off:   [[#mul(div(ARM64_LAZY_BIND_OFF, 8), 8)]]
++# ARM64: lazy_bind_size:  [[#mul(div(ARM64_LAZY_BIND_SIZE, 8), 8)]]
++# ARM64: export_off:      [[#mul(div(ARM64_EXPORT_OFF, 8), 8)]]
++# ARM64: export_size:     [[#mul(div(ARM64_EXPORT_SIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_SYMTAB
++# ARM64: symoff:          [[#mul(div(ARM64_SYMOFF, 8), 8)]]
++# ARM64: stroff:          [[#mul(div(ARM64_STROFF, 8), 8)]]
++# ARM64: strsize:         [[#mul(div(ARM64_STRSIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DYSYMTAB
++# ARM64: indirectsymoff:  [[#mul(div(ARM64_INDIRECTSYMOFF, 8), 8)]]
++
++# ARM64: cmd:             LC_FUNCTION_STARTS
++# ARM64: dataoff:         [[#mul(div(ARM64_FUNCTION_STARTS_OFF, 8), 8)]]
++# ARM64: datasize:        [[#mul(div(ARM64_FUNCTION_STARTS_SIZE, 8), 8)]]
++
++# ARM64: cmd:             LC_DATA_IN_CODE
++# ARM64: dataoff:         [[#mul(div(ARM64_DATA_IN_CODE_OFF, 8), 8)]]
++# ARM64: datasize:        [[#mul(div(ARM64_DATA_IN_CODE_SIZE, 8), 8)]]
++
++# RUN: yaml2obj --docnum=2 %s -o %t.armv7
++# RUN: llvm-objcopy %t.armv7 %t.armv7.copy
++# RUN: obj2yaml %t.armv7.copy > %t.armv7.yaml
++# RUN: cat %t.armv7.yaml %t.armv7.yaml | FileCheck %s --check-prefix=ARMV7
++
++# ARMV7: cmd:             LC_SEGMENT
++# ARMV7: segname:         __LINKEDIT
++# ARMV7: fileoff:         [[#ARMV7_LINKEDIT_FILEOFF:]]
++# ARMV7: filesize:        [[#ARMV7_LINKEDIT_FILESIZE:]]
++
++# ARMV7: cmd:             LC_DYLD_INFO_ONLY
++# ARMV7: rebase_off:      [[#ARMV7_REBASE_OFF:]]
++# ARMV7: rebase_size:     [[#ARMV7_REBASE_SIZE:]]
++# ARMV7: bind_off:        [[#ARMV7_BIND_OFF:]]
++# ARMV7: bind_size:       [[#ARMV7_BIND_SIZE:]]
++# ARMV7: weak_bind_off:   [[#ARMV7_WEAK_BIND_OFF:]]
++# ARMV7: weak_bind_size:  [[#ARMV7_WEAK_BIND_SIZE:]]
++# ARMV7: lazy_bind_off:   [[#ARMV7_LAZY_BIND_OFF:]]
++# ARMV7: lazy_bind_size:  [[#ARMV7_LAZY_BIND_SIZE:]]
++# ARMV7: export_off:      [[#ARMV7_EXPORT_OFF:]]
++# ARMV7: export_size:     [[#ARMV7_EXPORT_SIZE:]]
++
++# ARMV7: cmd:             LC_SYMTAB
++# ARMV7: symoff:          [[#ARMV7_SYMOFF:]]
++# ARMV7: stroff:          [[#ARMV7_STROFF:]]
++# ARMV7: strsize:         [[#ARMV7_STRSIZE:]]
++
++# ARMV7: cmd:             LC_DYSYMTAB
++# ARMV7: indirectsymoff:  [[#ARMV7_INDIRECTSYMOFF:]]
++
++# ARMV7: cmd:             LC_FUNCTION_STARTS
++# ARMV7: dataoff:         [[#ARMV7_FUNCTION_STARTS_OFF:]]
++# ARMV7: datasize:        [[#ARMV7_FUNCTION_STARTS_SIZE:]]
++
++# ARMV7: cmd:             LC_DATA_IN_CODE
++# ARMV7: dataoff:         [[#ARMV7_DATA_IN_CODE_OFF:]]
++# ARMV7: datasize:        [[#ARMV7_DATA_IN_CODE_SIZE:]]
++
++# ARMV7: --- !mach-o
++
++# ARMV7: cmd:             LC_SEGMENT
++# ARMV7: segname:         __LINKEDIT
++# ARMV7: fileoff:         [[#mul(div(ARMV7_LINKEDIT_FILEOFF, 4), 4)]]
++# ARMV7: filesize:        [[#mul(div(ARMV7_LINKEDIT_FILESIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DYLD_INFO_ONLY
++# ARMV7: rebase_off:      [[#mul(div(ARMV7_REBASE_OFF, 4), 4)]]
++# ARMV7: rebase_size:     [[#mul(div(ARMV7_REBASE_SIZE, 4), 4)]]
++# ARMV7: bind_off:        [[#mul(div(ARMV7_BIND_OFF, 4), 4)]]
++# ARMV7: bind_size:       [[#mul(div(ARMV7_BIND_SIZE, 4), 4)]]
++# ARMV7: weak_bind_off:   [[#mul(div(ARMV7_WEAK_BIND_OFF, 4), 4)]]
++# ARMV7: weak_bind_size:  [[#mul(div(ARMV7_WEAK_BIND_SIZE, 4), 4)]]
++# ARMV7: lazy_bind_off:   [[#mul(div(ARMV7_LAZY_BIND_OFF, 4), 4)]]
++# ARMV7: lazy_bind_size:  [[#mul(div(ARMV7_LAZY_BIND_SIZE, 4), 4)]]
++# ARMV7: export_off:      [[#mul(div(ARMV7_EXPORT_OFF, 4), 4)]]
++# ARMV7: export_size:     [[#mul(div(ARMV7_EXPORT_SIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_SYMTAB
++# ARMV7: symoff:          [[#mul(div(ARMV7_SYMOFF, 4), 4)]]
++# ARMV7: stroff:          [[#mul(div(ARMV7_STROFF, 4), 4)]]
++# ARMV7: strsize:         [[#mul(div(ARMV7_STRSIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DYSYMTAB
++# ARMV7: indirectsymoff:  [[#mul(div(ARMV7_INDIRECTSYMOFF, 4), 4)]]
++
++# ARMV7: cmd:             LC_FUNCTION_STARTS
++# ARMV7: dataoff:         [[#mul(div(ARMV7_FUNCTION_STARTS_OFF, 4), 4)]]
++# ARMV7: datasize:        [[#mul(div(ARMV7_FUNCTION_STARTS_SIZE, 4), 4)]]
++
++# ARMV7: cmd:             LC_DATA_IN_CODE
++# ARMV7: dataoff:         [[#mul(div(ARMV7_DATA_IN_CODE_OFF, 4), 4)]]
++# ARMV7: datasize:        [[#mul(div(ARMV7_DATA_IN_CODE_SIZE, 4), 4)]]
++
++--- !mach-o
++FileHeader:
++  magic:           0xFEEDFACF
++  cputype:         0x0100000C
++  cpusubtype:      0x00000000
++  filetype:        0x00000002
++  ncmds:           6
++  sizeofcmds:      256
++  flags:           0x00000085
++  reserved:        0x00000000
++LoadCommands:
++  - cmd:             LC_SEGMENT_64
++    cmdsize:         72
++    segname:         __LINKEDIT
++    vmaddr:          288
++    vmsize:          256
++    fileoff:         288
++    filesize:        256
++    maxprot:         1
++    initprot:        1
++    nsects:          0
++    flags:           0
++  - cmd:             LC_DYLD_INFO_ONLY
++    cmdsize:         48
++    rebase_off:      288
++    rebase_size:     1
++    bind_off:        289
++    bind_size:       1
++    weak_bind_off:   290
++    weak_bind_size:  1
++    lazy_bind_off:   291
++    lazy_bind_size:  1
++    export_off:      0
++    export_size:     0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          304
++    nsyms:           2
++    stroff:          340
++    strsize:         24
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       0
++    iextdefsym:      0
++    nextdefsym:      0
++    iundefsym:       0
++    nundefsym:       2
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  336
++    nindirectsyms:   1
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_FUNCTION_STARTS
++    cmdsize:         16
++    dataoff:         292
++    datasize:        1
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         293
++    datasize:        8
++LinkEditData:
++  RebaseOpcodes:
++    - Opcode:          REBASE_OPCODE_DONE
++      Imm:             0
++  BindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  WeakBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  LazyBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++    - n_strx:          6
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++  StringTable:
++    - ''
++    - _foo
++    - _bar
++    - ''
++  IndirectSymbols: [ 0x1 ]
++  FunctionStarts:  [ 0x0 ]
++  DataInCode:
++    - Offset:          0x0
++      Length:          4
++      Kind:            0x4
++...
++
++--- !mach-o
++IsLittleEndian:  true
++FileHeader:
++  magic:           0xFEEDFACE
++  cputype:         0x0000000C
++  cpusubtype:      0x00000009
++  filetype:        0x00000002
++  ncmds:           6
++  sizeofcmds:      240
++  flags:           0x00000085
++LoadCommands:
++  - cmd:             LC_SEGMENT
++    cmdsize:         56
++    segname:         __LINKEDIT
++    vmaddr:          268
++    vmsize:          128
++    fileoff:         268
++    filesize:        128
++    maxprot:         1
++    initprot:        1
++    nsects:          0
++    flags:           0
++  - cmd:             LC_DYLD_INFO_ONLY
++    cmdsize:         48
++    rebase_off:      268
++    rebase_size:     1
++    bind_off:        269
++    bind_size:       1
++    weak_bind_off:   270
++    weak_bind_size:  1
++    lazy_bind_off:   271
++    lazy_bind_size:  1
++    export_off:      0
++    export_size:     0
++  - cmd:             LC_SYMTAB
++    cmdsize:         24
++    symoff:          284
++    nsyms:           2
++    stroff:          312
++    strsize:         16
++  - cmd:             LC_DYSYMTAB
++    cmdsize:         80
++    ilocalsym:       0
++    nlocalsym:       0
++    iextdefsym:      0
++    nextdefsym:      0
++    iundefsym:       0
++    nundefsym:       2
++    tocoff:          0
++    ntoc:            0
++    modtaboff:       0
++    nmodtab:         0
++    extrefsymoff:    0
++    nextrefsyms:     0
++    indirectsymoff:  308
++    nindirectsyms:   1
++    extreloff:       0
++    nextrel:         0
++    locreloff:       0
++    nlocrel:         0
++  - cmd:             LC_FUNCTION_STARTS
++    cmdsize:         16
++    dataoff:         272
++    datasize:        4
++  - cmd:             LC_DATA_IN_CODE
++    cmdsize:         16
++    dataoff:         276
++    datasize:        8
++LinkEditData:
++  RebaseOpcodes:
++    - Opcode:          REBASE_OPCODE_DONE
++      Imm:             0
++  BindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  WeakBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  LazyBindOpcodes:
++    - Opcode:          BIND_OPCODE_DONE
++      Imm:             0
++      Symbol:          ''
++  NameList:
++    - n_strx:          1
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++    - n_strx:          6
++      n_type:          0x01
++      n_sect:          0
++      n_desc:          0
++      n_value:         0
++  StringTable:
++    - ''
++    - _foo
++    - _bar
++    - ''
++  IndirectSymbols: [ 0x1 ]
++  FunctionStarts:  [ 0x0 ]
++  DataInCode:
++    - Offset:          0x0
++      Length:          4
++      Kind:            0x4
++...
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-order-1.test b/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
+index 4915f344c1..b7ee56ed47 100644
+--- a/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
++++ b/test/tools/llvm-objcopy/MachO/linkedit-order-1.test
+@@ -51,7 +51,8 @@
+ # CHECK: --- !mach-o
+ 
+ # CHECK: cmd:             LC_SYMTAB
+-# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(DYSYMTAB_NINDIRECTSYMS, 4)]]
++## LINKEDIT entries are aligned to the target word size.
++# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(div(mul(DYSYMTAB_NINDIRECTSYMS, 4) + 4, 8), 8)]]
+ # CHECK: strsize:         [[#SYMTAB_STRSIZE:]]
+ 
+ # CHECK: cmd:             LC_CODE_SIGNATURE
+diff --git a/test/tools/llvm-objcopy/MachO/linkedit-order-2.test b/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
+index 0c5521ece0..dfbb7277a4 100644
+--- a/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
++++ b/test/tools/llvm-objcopy/MachO/linkedit-order-2.test
+@@ -50,7 +50,8 @@
+ # CHECK: --- !mach-o
+ 
+ # CHECK: cmd:             LC_SYMTAB
+-# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(DYSYMTAB_NINDIRECTSYMS, 4)]]
++## LINKEDIT entries are aligned to the target word size.
++# CHECK: stroff:          [[#SYMTAB_STROFF: DYSYMTAB_INDIRECTSYMOFF + mul(div(mul(DYSYMTAB_NINDIRECTSYMS, 4) + 4, 8), 8)]]
+ # CHECK: strsize:         [[#SYMTAB_STRSIZE:]]
+ 
+ # CHECK: cmd:             LC_CODE_SIGNATURE
+diff --git a/test/tools/llvm-objcopy/MachO/symbol-table.test b/test/tools/llvm-objcopy/MachO/symbol-table.test
+index 7e0e1421c0..a95c2ac7a3 100644
+--- a/test/tools/llvm-objcopy/MachO/symbol-table.test
++++ b/test/tools/llvm-objcopy/MachO/symbol-table.test
+@@ -301,7 +301,7 @@
+     vmaddr:          4294975488
+     vmsize:          4096
+     fileoff:         8192
+-    filesize:        508
++    filesize:        512
+     maxprot:         1
+     initprot:        1
+     nsects:          0
+@@ -310,7 +310,7 @@
+     cmdsize:         24
+     symoff:          8192
+     nsyms:           18
+-    stroff:          8484
++    stroff:          8488
+     strsize:         216
+   - cmd:             LC_DYSYMTAB
+     cmdsize:         80
diff --git a/pkgs/development/compilers/llvm/19/llvm/backport-darwin-triple-parsing.patch b/pkgs/development/compilers/llvm/19/llvm/backport-darwin-triple-parsing.patch
new file mode 100644
index 000000000000..9426f99512b7
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/backport-darwin-triple-parsing.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Tue, 11 Aug 2026 20:12:42 -0400
+Subject: [PATCH] backport-darwin-triple-parsing
+
+---
+ lib/TargetParser/Triple.cpp | 10 ++++++++--
+ 1 file changed, 8 insertions(+), 2 deletions(-)
+
+diff --git a/lib/TargetParser/Triple.cpp b/lib/TargetParser/Triple.cpp
+index 0bbe8a3cedfd..4143c3eac05d 100644
+--- a/lib/TargetParser/Triple.cpp
++++ b/lib/TargetParser/Triple.cpp
+@@ -1253,9 +1253,15 @@ bool Triple::getMacOSXVersion(VersionTuple &Version) const {
+     }
+     if (Version.getMajor() <= 19) {
+       Version = VersionTuple(10, Version.getMajor() - 4);
+-    } else {
+-      // darwin20+ corresponds to macOS 11+.
++    } else if (Version.getMajor() < 25) {
++      // darwin20-24 corresponds to macOS 11-15.
+       Version = VersionTuple(11 + Version.getMajor() - 20);
++    } else if ((Version.getMajor() == 25) || (Version.getMajor() == 26)) {
++      // darwin25-26 corresponds to macOS 26-27.
++      Version = VersionTuple(Version.getMajor() + 1);
++    } else {
++      // Starting with darwin27, it naturally corresponds to the same macOS
++      // version.
+     }
+     break;
+   case MacOSX:
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/llvm/19/llvm/get-rid-of-incorrect-std-template-specializations.patch b/pkgs/development/compilers/llvm/19/llvm/get-rid-of-incorrect-std-template-specializations.patch
new file mode 100644
index 000000000000..2065ded75df7
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/get-rid-of-incorrect-std-template-specializations.patch
@@ -0,0 +1,231 @@
+diff --git a/include/llvm/CodeGen/RDFGraph.h b/include/llvm/CodeGen/RDFGraph.h
+index cf7344e8c3..30c38da96c 100644
+--- a/include/llvm/CodeGen/RDFGraph.h
++++ b/include/llvm/CodeGen/RDFGraph.h
+@@ -447,7 +447,7 @@
+   AllocatorTy MemPool;
+ };
+ 
+-using RegisterSet = std::set<RegisterRef>;
++using RegisterSet = std::set<RegisterRef, RegisterRefLess>;
+ 
+ struct TargetOperandInfo {
+   TargetOperandInfo(const TargetInstrInfo &tii) : TII(tii) {}
+diff --git a/include/llvm/CodeGen/RDFRegisters.h b/include/llvm/CodeGen/RDFRegisters.h
+index 7eed0b4e1e..c5060f00a0 100644
+--- a/include/llvm/CodeGen/RDFRegisters.h
++++ b/include/llvm/CodeGen/RDFRegisters.h
+@@ -201,6 +201,33 @@
+   std::vector<AliasInfo> AliasInfos;
+ };
+ 
++struct RegisterRefEqualTo {
++  constexpr RegisterRefEqualTo(const llvm::rdf::PhysicalRegisterInfo &pri)
++      : PRI(&pri) {}
++
++  bool operator()(llvm::rdf::RegisterRef A, llvm::rdf::RegisterRef B) const {
++    return PRI->equal_to(A, B);
++  }
++
++private:
++  // Make it a pointer just in case. See comment in `RegisterRefLess` below.
++  const llvm::rdf::PhysicalRegisterInfo *PRI;
++};
++
++struct RegisterRefLess {
++  constexpr RegisterRefLess(const llvm::rdf::PhysicalRegisterInfo &pri)
++      : PRI(&pri) {}
++
++  bool operator()(llvm::rdf::RegisterRef A, llvm::rdf::RegisterRef B) const {
++    return PRI->less(A, B);
++  }
++
++private:
++  // Make it a pointer because apparently some versions of MSVC use std::swap
++  // on the comparator object.
++  const llvm::rdf::PhysicalRegisterInfo *PRI;
++};
++
+ struct RegisterAggr {
+   RegisterAggr(const PhysicalRegisterInfo &pri)
+       : Units(pri.getTRI().getNumRegUnits()), PRI(pri) {}
+@@ -336,18 +363,6 @@
+   }
+ };
+ 
+-template <> struct equal_to<llvm::rdf::RegisterRef> {
+-  constexpr equal_to(const llvm::rdf::PhysicalRegisterInfo &pri) : PRI(&pri) {}
+-
+-  bool operator()(llvm::rdf::RegisterRef A, llvm::rdf::RegisterRef B) const {
+-    return PRI->equal_to(A, B);
+-  }
+-
+-private:
+-  // Make it a pointer just in case. See comment in `less` below.
+-  const llvm::rdf::PhysicalRegisterInfo *PRI;
+-};
+-
+ template <> struct equal_to<llvm::rdf::RegisterAggr> {
+   bool operator()(const llvm::rdf::RegisterAggr &A,
+                   const llvm::rdf::RegisterAggr &B) const {
+@@ -355,23 +370,10 @@
+   }
+ };
+ 
+-template <> struct less<llvm::rdf::RegisterRef> {
+-  constexpr less(const llvm::rdf::PhysicalRegisterInfo &pri) : PRI(&pri) {}
+-
+-  bool operator()(llvm::rdf::RegisterRef A, llvm::rdf::RegisterRef B) const {
+-    return PRI->less(A, B);
+-  }
+-
+-private:
+-  // Make it a pointer because apparently some versions of MSVC use std::swap
+-  // on the std::less specialization.
+-  const llvm::rdf::PhysicalRegisterInfo *PRI;
+-};
+-
+ } // namespace std
+ 
+ namespace llvm::rdf {
+-using RegisterSet = std::set<RegisterRef, std::less<RegisterRef>>;
++using RegisterSet = std::set<RegisterRef, RegisterRefLess>;
+ } // namespace llvm::rdf
+ 
+ #endif // LLVM_CODEGEN_RDFREGISTERS_H
+diff --git a/lib/CodeGen/RDFLiveness.cpp b/lib/CodeGen/RDFLiveness.cpp
+index 11f3fedaa5..43bfbad397 100644
+--- a/lib/CodeGen/RDFLiveness.cpp
++++ b/lib/CodeGen/RDFLiveness.cpp
+@@ -655,8 +655,9 @@
+   // defs, cache the result of subtracting these defs from a given register
+   // ref.
+   using RefHash = std::hash<RegisterRef>;
+-  using RefEqual = std::equal_to<RegisterRef>;
+-  using SubMap = std::unordered_map<RegisterRef, RegisterRef>;
++  using RefEqual = RegisterRefEqualTo;
++  using SubMap =
++      std::unordered_map<RegisterRef, RegisterRef, RefHash, RefEqual>;
+   std::unordered_map<RegisterAggr, SubMap> Subs;
+   auto ClearIn = [](RegisterRef RR, const RegisterAggr &Mid, SubMap &SM) {
+     if (Mid.empty())
+@@ -873,7 +874,7 @@
+       std::vector<RegisterRef> LV;
+       for (const MachineBasicBlock::RegisterMaskPair &LI : B.liveins())
+         LV.push_back(RegisterRef(LI.PhysReg, LI.LaneMask));
+-      llvm::sort(LV, std::less<RegisterRef>(PRI));
++      llvm::sort(LV, RegisterRefLess(PRI));
+       dbgs() << printMBBReference(B) << "\t rec = {";
+       for (auto I : LV)
+         dbgs() << ' ' << Print(I, DFG);
+@@ -883,7 +884,7 @@
+       LV.clear();
+       for (RegisterRef RR : LiveMap[&B].refs())
+         LV.push_back(RR);
+-      llvm::sort(LV, std::less<RegisterRef>(PRI));
++      llvm::sort(LV, RegisterRefLess(PRI));
+       dbgs() << "\tcomp = {";
+       for (auto I : LV)
+         dbgs() << ' ' << Print(I, DFG);
+diff --git a/lib/Target/Hexagon/RDFCopy.cpp b/lib/Target/Hexagon/RDFCopy.cpp
+index b26821cd01..b2c1075244 100644
+--- a/lib/Target/Hexagon/RDFCopy.cpp
++++ b/lib/Target/Hexagon/RDFCopy.cpp
+@@ -109,7 +109,7 @@
+   for (NodeAddr<InstrNode*> IA : BA.Addr->members(DFG)) {
+     if (DFG.IsCode<NodeAttrs::Stmt>(IA)) {
+       NodeAddr<StmtNode*> SA = IA;
+-      EqualityMap EM(std::less<RegisterRef>(DFG.getPRI()));
++      EqualityMap EM(RegisterRefLess(DFG.getPRI()));
+       if (interpretAsCopy(SA.Addr->getCode(), EM))
+         recordCopy(SA, EM);
+     }
+diff --git a/lib/Target/Hexagon/RDFCopy.h b/lib/Target/Hexagon/RDFCopy.h
+index e4fb898928..92b2c65982 100644
+--- a/lib/Target/Hexagon/RDFCopy.h
++++ b/lib/Target/Hexagon/RDFCopy.h
+@@ -25,8 +25,8 @@
+ namespace rdf {
+ 
+   struct CopyPropagation {
+-    CopyPropagation(DataFlowGraph &dfg) : MDT(dfg.getDT()), DFG(dfg),
+-        RDefMap(std::less<RegisterRef>(DFG.getPRI())) {}
++    CopyPropagation(DataFlowGraph &dfg)
++        : MDT(dfg.getDT()), DFG(dfg), RDefMap(RegisterRefLess(DFG.getPRI())) {}
+ 
+     virtual ~CopyPropagation() = default;
+ 
+@@ -35,7 +35,7 @@
+     bool trace() const { return Trace; }
+     DataFlowGraph &getDFG() { return DFG; }
+ 
+-    using EqualityMap = std::map<RegisterRef, RegisterRef>;
++    using EqualityMap = std::map<RegisterRef, RegisterRef, RegisterRefLess>;
+     virtual bool interpretAsCopy(const MachineInstr *MI, EqualityMap &EM);
+ 
+   private:
+@@ -45,7 +45,7 @@
+     bool Trace = false;
+ 
+     // map: register -> (map: stmt -> reaching def)
+-    std::map<RegisterRef,std::map<NodeId,NodeId>> RDefMap;
++    std::map<RegisterRef, std::map<NodeId, NodeId>, RegisterRefLess> RDefMap;
+     // map: statement -> (map: dst reg -> src reg)
+     std::map<NodeId, EqualityMap> CopyMap;
+     std::vector<NodeId> Copies;
+diff --git a/unittests/CodeGen/TypeTraitsTest.cpp b/unittests/CodeGen/TypeTraitsTest.cpp
+index 0ca4fa4e82..592e7cdda4 100644
+--- a/unittests/CodeGen/TypeTraitsTest.cpp
++++ b/unittests/CodeGen/TypeTraitsTest.cpp
+@@ -6,13 +6,16 @@
+ //
+ //===----------------------------------------------------------------------===//
+ 
++#include "llvm/CodeGen/RDFRegisters.h"
+ #include "llvm/CodeGen/RegisterPressure.h"
+ #include "llvm/CodeGen/ScheduleDAG.h"
+ #include "llvm/CodeGen/SelectionDAGNodes.h"
+ #include "llvm/CodeGen/SlotIndexes.h"
+ #include "llvm/CodeGen/TargetPassConfig.h"
+ #include "gtest/gtest.h"
++#include <functional>
+ #include <type_traits>
++#include <utility>
+ 
+ using namespace llvm;
+ 
+@@ -26,3 +29,34 @@
+               "trivially copyable");
+ #endif
+ 
++// https://llvm.org/PR105169
++// Verify that we won't accidently specialize std::less and std::equal_to in a
++// wrong way.
++// C++17 [namespace.std]/2, C++20/23 [namespace.std]/5:
++//   A program may explicitly instantiate a template defined in the standard
++//   library only if the declaration
++//   - depends on the name of a user-defined type and
++//   - the instantiation meets the standard library requirements for the
++//   original template.
++template <class Fn> constexpr bool CheckStdCmpRequirements() {
++  // std::less and std::equal_to are literal, default constructible, and
++  // copyable classes.
++  Fn f1;
++  auto f2 = f1;
++  auto f3 = std::move(f2);
++  f2 = f3;
++  f2 = std::move(f3);
++
++  // Properties held on all known implementations, although not guaranteed by
++  // the standard.
++  static_assert(std::is_empty_v<Fn>);
++  static_assert(std::is_trivially_default_constructible_v<Fn>);
++  static_assert(std::is_trivially_copyable_v<Fn>);
++
++  return true;
++}
++
++static_assert(CheckStdCmpRequirements<std::less<rdf::RegisterRef>>(),
++              "same as the original template");
++static_assert(CheckStdCmpRequirements<std::equal_to<rdf::RegisterRef>>(),
++              "same as the original template");
diff --git a/pkgs/development/compilers/llvm/19/llvm/gnu-install-dirs-polly.patch b/pkgs/development/compilers/llvm/19/llvm/gnu-install-dirs-polly.patch
new file mode 100644
index 000000000000..6a359bdbefde
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/gnu-install-dirs-polly.patch
@@ -0,0 +1,13 @@
+--- a/tools/polly/cmake/polly_macros.cmake	2024-03-15 17:36:20.550893344 -0700
++++ b/tools/polly/cmake/polly_macros.cmake	2024-03-15 17:37:06.277332960 -0700
+@@ -45,8 +45,8 @@
+     install(TARGETS ${name}
+       COMPONENT ${name}
+       EXPORT LLVMExports
+-      LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX}
+-      ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX})
++      LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}
++      ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX})
+     add_llvm_install_targets(install-${name}
+       COMPONENT ${name})
+   endif()
diff --git a/pkgs/development/compilers/llvm/19/llvm/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/19/llvm/gnu-install-dirs.patch
new file mode 100644
index 000000000000..8b89839490ba
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/gnu-install-dirs.patch
@@ -0,0 +1,137 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 471817d68286..c51463304159 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1010,7 +1010,7 @@ if (NOT TENSORFLOW_AOT_PATH STREQUAL "")
+   add_subdirectory(${TENSORFLOW_AOT_PATH}/xla_aot_runtime_src
+     ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY}/tf_runtime)
+   install(TARGETS tf_xla_runtime EXPORT LLVMExports
+-    ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX} COMPONENT tf_xla_runtime)
++    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX} COMPONENT tf_xla_runtime)
+   set_property(GLOBAL APPEND PROPERTY LLVM_EXPORTS tf_xla_runtime)
+   # Once we add more modules, we should handle this more automatically.
+   if (DEFINED LLVM_OVERRIDE_MODEL_HEADER_INLINERSIZEMODEL)
+diff --git a/cmake/modules/AddLLVM.cmake b/cmake/modules/AddLLVM.cmake
+index 230620c37027..dd16cab1835e 100644
+--- a/cmake/modules/AddLLVM.cmake
++++ b/cmake/modules/AddLLVM.cmake
+@@ -876,8 +876,8 @@ macro(add_llvm_library name)
+       get_target_export_arg(${name} LLVM export_to_llvmexports ${umbrella})
+       install(TARGETS ${name}
+               ${export_to_llvmexports}
+-              LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX} COMPONENT ${name}
+-              ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX} COMPONENT ${name}
++              LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" COMPONENT ${name}
++              ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" COMPONENT ${name}
+               RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT ${name})
+ 
+       if (NOT LLVM_ENABLE_IDE)
+@@ -2069,7 +2069,7 @@ function(llvm_install_library_symlink name dest type)
+     set(LLVM_LINK_OR_COPY copy)
+   endif()
+ 
+-  set(output_dir lib${LLVM_LIBDIR_SUFFIX})
++  set(output_dir ${CMAKE_INSTALL_FULL_LIBDIR}${LLVM_LIBDIR_SUFFIX})
+   if(WIN32 AND "${type}" STREQUAL "SHARED")
+     set(output_dir "${CMAKE_INSTALL_BINDIR}")
+   endif()
+@@ -2344,16 +2344,37 @@ function(llvm_setup_rpath name)
+ 
+   if (APPLE)
+     set(_install_name_dir INSTALL_NAME_DIR "@rpath")
+-    set(_install_rpath "@loader_path/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
++    set(_install_rpath ${extra_libdir})
+   elseif(${CMAKE_SYSTEM_NAME} MATCHES "AIX" AND BUILD_SHARED_LIBS)
+     # $ORIGIN is not interpreted at link time by aix ld.
+     # Since BUILD_SHARED_LIBS is only recommended for use by developers,
+     # hardcode the rpath to build/install lib dir first in this mode.
+     # FIXME: update this when there is better solution.
+-    set(_install_rpath "${LLVM_LIBRARY_OUTPUT_INTDIR}" "${CMAKE_INSTALL_PREFIX}/lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
++    set(_install_rpath "${LLVM_LIBRARY_OUTPUT_INTDIR}" "${CMAKE_INSTALL_FULL_LIBDIR}${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
+   elseif(UNIX)
+-    set(_build_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
+-    set(_install_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}")
++    # Note that we add `extra_libdir` (aka `LLVM_LIBRARY_DIR` in our case) back
++    # to `_install_rpath` here.
++    #
++    # In nixpkgs we do not build and install LLVM alongside rdeps of LLVM (i.e.
++    # clang); instead LLVM is its own package and thus lands at its own nix
++    # store path. This makes it so that the default relative rpath (`../lib/`)
++    # does not point at the LLVM shared objects.
++    #
++    # More discussion here:
++    #   - https://github.com/NixOS/nixpkgs/pull/235624#discussion_r1220150329
++    #   - https://reviews.llvm.org/D146918 (16.0.5+)
++    #
++    # Note that we leave `extra_libdir` in `_build_rpath`: without FHS there is
++    # no potential that this will result in us pulling in the "wrong" LLVM.
++    # Adding this to the build rpath means we aren't forced to use
++    # `installCheckPhase` instead of `checkPhase` (i.e. binaries in the build
++    # dir, pre-install, will have the right rpath for LLVM).
++    #
++    # As noted in the differential above, an alternative solution is to have
++    # all rdeps of nixpkgs' LLVM (that use the AddLLVM.cmake machinery) set
++    # `CMAKE_INSTALL_RPATH`.
++    set(_build_rpath "\$ORIGIN/../lib${LLVM_LIBDIR_SUFFIX}" ${extra_libdir})
++    set(_install_rpath ${extra_libdir})
+     if(${CMAKE_SYSTEM_NAME} MATCHES "(FreeBSD|DragonFly)")
+       set_property(TARGET ${name} APPEND_STRING PROPERTY
+                    LINK_FLAGS " -Wl,-z,origin ")
+diff --git a/cmake/modules/AddOCaml.cmake b/cmake/modules/AddOCaml.cmake
+index 891c9e6d618c..8d963f3b0069 100644
+--- a/cmake/modules/AddOCaml.cmake
++++ b/cmake/modules/AddOCaml.cmake
+@@ -147,9 +147,9 @@ function(add_ocaml_library name)
+   endforeach()
+ 
+   if( APPLE )
+-    set(ocaml_rpath "@executable_path/../../../lib${LLVM_LIBDIR_SUFFIX}")
++    set(ocaml_rpath ${LLVM_LIBRARY_DIR})
+   elseif( UNIX )
+-    set(ocaml_rpath "\\$ORIGIN/../../../lib${LLVM_LIBDIR_SUFFIX}")
++    set(ocaml_rpath ${LLVM_LIBRARY_DIR})
+   endif()
+   list(APPEND ocaml_flags "-ldopt" "-Wl,-rpath,${ocaml_rpath}")
+ 
+diff --git a/cmake/modules/CMakeLists.txt b/cmake/modules/CMakeLists.txt
+index d99af79aa38e..21e794224b99 100644
+--- a/cmake/modules/CMakeLists.txt
++++ b/cmake/modules/CMakeLists.txt
+@@ -127,7 +127,7 @@ set(LLVM_CONFIG_INCLUDE_DIRS
+   )
+ list(REMOVE_DUPLICATES LLVM_CONFIG_INCLUDE_DIRS)
+ 
+-extend_path(LLVM_CONFIG_LIBRARY_DIR "\${LLVM_INSTALL_PREFIX}" "lib\${LLVM_LIBDIR_SUFFIX}")
++extend_path(LLVM_CONFIG_LIBRARY_DIR "\${LLVM_INSTALL_PREFIX}" "${CMAKE_INSTALL_LIBDIR}\${LLVM_LIBDIR_SUFFIX}")
+ set(LLVM_CONFIG_LIBRARY_DIRS
+   "${LLVM_CONFIG_LIBRARY_DIR}"
+   # FIXME: Should there be other entries here?
+diff --git a/tools/llvm-config/BuildVariables.inc.in b/tools/llvm-config/BuildVariables.inc.in
+index 370005cd8d7d..7e790bc52111 100644
+--- a/tools/llvm-config/BuildVariables.inc.in
++++ b/tools/llvm-config/BuildVariables.inc.in
+@@ -23,6 +23,7 @@
+ #define LLVM_CXXFLAGS "@LLVM_CXXFLAGS@"
+ #define LLVM_BUILDMODE "@LLVM_BUILDMODE@"
+ #define LLVM_LIBDIR_SUFFIX "@LLVM_LIBDIR_SUFFIX@"
++#define LLVM_INSTALL_LIBDIR "@CMAKE_INSTALL_LIBDIR@"
+ #define LLVM_INSTALL_INCLUDEDIR "@CMAKE_INSTALL_INCLUDEDIR@"
+ #define LLVM_INSTALL_PACKAGE_DIR "@LLVM_INSTALL_PACKAGE_DIR@"
+ #define LLVM_TARGETS_BUILT "@LLVM_TARGETS_BUILT@"
+diff --git a/tools/llvm-config/llvm-config.cpp b/tools/llvm-config/llvm-config.cpp
+index e86eb2b44b10..f63e207e792e 100644
+--- a/tools/llvm-config/llvm-config.cpp
++++ b/tools/llvm-config/llvm-config.cpp
+@@ -366,7 +366,11 @@ int main(int argc, char **argv) {
+       sys::fs::make_absolute(ActivePrefix, Path);
+       ActiveBinDir = std::string(Path.str());
+     }
+-    ActiveLibDir = ActivePrefix + "/lib" + LLVM_LIBDIR_SUFFIX;
++    {
++      SmallString<256> Path(LLVM_INSTALL_LIBDIR LLVM_LIBDIR_SUFFIX);
++      sys::fs::make_absolute(ActivePrefix, Path);
++      ActiveLibDir = std::string(Path.str());
++    }
+     {
+       SmallString<256> Path(LLVM_INSTALL_PACKAGE_DIR);
+       sys::fs::make_absolute(ActivePrefix, Path);
diff --git a/pkgs/development/compilers/llvm/19/llvm/lit-shell-script-runner-set-dyld-library-path.patch b/pkgs/development/compilers/llvm/19/llvm/lit-shell-script-runner-set-dyld-library-path.patch
new file mode 100644
index 000000000000..e4f049f4b177
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/lit-shell-script-runner-set-dyld-library-path.patch
@@ -0,0 +1,12 @@
+--- a/utils/lit/lit/TestRunner.py	2024-03-15 17:27:53.170780798 -0700
++++ b/utils/lit/lit/TestRunner.py	2024-03-15 17:28:43.277447791 -0700
+@@ -1183,6 +1183,9 @@
+         f.write("@echo on\n")
+         f.write("\n@if %ERRORLEVEL% NEQ 0 EXIT\n".join(commands))
+     else:
++        if "DYLD_LIBRARY_PATH" in test.config.environment:
++            f.write(f'export DYLD_LIBRARY_PATH="{test.config.environment["DYLD_LIBRARY_PATH"]}"\n')
++
+         for i, ln in enumerate(commands):
+             match = re.fullmatch(kPdbgRegex, ln)
+             if match:
diff --git a/pkgs/development/compilers/llvm/19/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch b/pkgs/development/compilers/llvm/19/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch
new file mode 100644
index 000000000000..d4ccb2ae9822
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch
@@ -0,0 +1,80 @@
+diff --git a/test/Unit/lit.cfg.py b/test/Unit/lit.cfg.py
+index 81e8dc04acea..479ff95681e2 100644
+--- a/test/Unit/lit.cfg.py
++++ b/test/Unit/lit.cfg.py
+@@ -3,6 +3,7 @@
+ # Configuration file for the 'lit' test runner.
+ 
+ import os
++import platform
+ import subprocess
+ 
+ import lit.formats
+@@ -55,3 +56,26 @@ if sys.platform in ["win32", "cygwin"] and os.path.isdir(config.shlibdir):
+ # Win32 may use %SYSTEMDRIVE% during file system shell operations, so propogate.
+ if sys.platform == "win32" and "SYSTEMDRIVE" in os.environ:
+     config.environment["SYSTEMDRIVE"] = os.environ["SYSTEMDRIVE"]
++
++# Add the LLVM dynamic libs to the platform-specific loader search path env var:
++#
++# TODO: this is copied from `clang`'s `lit.cfg.py`; should unify..
++def find_shlibpath_var():
++    if platform.system() in ["Linux", "FreeBSD", "NetBSD", "OpenBSD", "SunOS"]:
++        yield "LD_LIBRARY_PATH"
++    elif platform.system() == "Darwin":
++        yield "DYLD_LIBRARY_PATH"
++    elif platform.system() == "Windows":
++        yield "PATH"
++    elif platform.system() == "AIX":
++        yield "LIBPATH"
++
++for shlibpath_var in find_shlibpath_var():
++    shlibpath = os.path.pathsep.join(
++        (config.shlibdir,
++         config.environment.get(shlibpath_var, '')))
++    config.environment[shlibpath_var] = shlibpath
++    break
++else:
++    lit_config.warning("unable to inject shared library path on '{}'"
++                       .format(platform.system()))
+diff --git a/test/lit.cfg.py b/test/lit.cfg.py
+index 75a38b4c5dad..856fc75c9d74 100644
+--- a/test/lit.cfg.py
++++ b/test/lit.cfg.py
+@@ -42,6 +42,26 @@ llvm_config.with_environment("PATH", config.llvm_tools_dir, append_path=True)
+ llvm_config.with_system_environment(
+     ["HOME", "INCLUDE", "LIB", "TMP", "TEMP"])
+ 
++# Add the LLVM dynamic libs to the platform-specific loader search path env var:
++#
++# TODO: this is copied from `clang`'s `lit.cfg.py`; should unify..
++def find_shlibpath_var():
++    if platform.system() in ["Linux", "FreeBSD", "NetBSD", "OpenBSD", "SunOS"]:
++        yield "LD_LIBRARY_PATH"
++    elif platform.system() == "Darwin":
++        yield "DYLD_LIBRARY_PATH"
++    elif platform.system() == "Windows":
++        yield "PATH"
++    elif platform.system() == "AIX":
++        yield "LIBPATH"
++
++for shlibpath_var in find_shlibpath_var():
++    shlibpath = config.llvm_shlib_dir
++    llvm_config.with_environment(shlibpath_var, shlibpath, append_path = True)
++    break
++else:
++    lit_config.warning("unable to inject shared library path on '{}'"
++                       .format(platform.system()))
+ 
+ # Set up OCAMLPATH to include newly built OCaml libraries.
+ top_ocaml_lib = os.path.join(config.llvm_lib_dir, "ocaml")
+@@ -318,7 +338,7 @@ def have_cxx_shared_library():
+ 
+     try:
+         readobj_cmd = subprocess.Popen(
+-            [readobj_exe, "--needed-libs", readobj_exe], stdout=subprocess.PIPE
++            [readobj_exe, "--needed-libs", readobj_exe], stdout=subprocess.PIPE, env=config.environment
+         )
+     except OSError:
+         print("could not exec llvm-readobj")
+
diff --git a/pkgs/development/compilers/llvm/19/llvm/llvm-textapi-separate-arch-name-enum-label.patch b/pkgs/development/compilers/llvm/19/llvm/llvm-textapi-separate-arch-name-enum-label.patch
new file mode 100644
index 000000000000..887d5859a3d2
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/llvm-textapi-separate-arch-name-enum-label.patch
@@ -0,0 +1,123 @@
+--- llvm/include/llvm/TextAPI/Architecture.def
++++ llvm/include/llvm/TextAPI/Architecture.def
+@@ -13,33 +13,33 @@
+ ///
+ /// X86 architectures sorted by cpu type and sub type id.
+ ///
+-ARCHINFO(i386, MachO::CPU_TYPE_I386, MachO::CPU_SUBTYPE_I386_ALL, 32)
+-ARCHINFO(x86_64, MachO::CPU_TYPE_X86_64, MachO::CPU_SUBTYPE_X86_64_ALL, 64)
+-ARCHINFO(x86_64h, MachO::CPU_TYPE_X86_64, MachO::CPU_SUBTYPE_X86_64_H, 64)
++ARCHINFO(i386, i386, MachO::CPU_TYPE_I386, MachO::CPU_SUBTYPE_I386_ALL, 32)
++ARCHINFO(x86_64, x86_64, MachO::CPU_TYPE_X86_64, MachO::CPU_SUBTYPE_X86_64_ALL, 64)
++ARCHINFO(x86_64h, x86_64h, MachO::CPU_TYPE_X86_64, MachO::CPU_SUBTYPE_X86_64_H, 64)
+ 
+ 
+ ///
+ /// ARM architectures sorted by cpu sub type id.
+ ///
+-ARCHINFO(armv4t, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V4T, 32)
+-ARCHINFO(armv6, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V6, 32)
+-ARCHINFO(armv5, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V5TEJ, 32)
+-ARCHINFO(armv7, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7, 32)
+-ARCHINFO(armv7s, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7S, 32)
+-ARCHINFO(armv7k, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7K, 32)
+-ARCHINFO(armv6m, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V6M, 32)
+-ARCHINFO(armv7m, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7M, 32)
+-ARCHINFO(armv7em, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7EM, 32)
++ARCHINFO(armv4t, armv4t, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V4T, 32)
++ARCHINFO(armv6, armv6, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V6, 32)
++ARCHINFO(armv5, armv5, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V5TEJ, 32)
++ARCHINFO(armv7, armv7, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7, 32)
++ARCHINFO(armv7s, armv7s, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7S, 32)
++ARCHINFO(armv7k, armv7k, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7K, 32)
++ARCHINFO(armv6m, armv6m, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V6M, 32)
++ARCHINFO(armv7m, armv7m, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7M, 32)
++ARCHINFO(armv7em, armv7em, MachO::CPU_TYPE_ARM, MachO::CPU_SUBTYPE_ARM_V7EM, 32)
+ 
+ 
+ ///
+ /// ARM64 architectures sorted by cpu sub type id.
+ ///
+-ARCHINFO(arm64, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64_ALL, 64)
+-ARCHINFO(arm64e, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64E, 64)
++ARCHINFO(arm64, arm64, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64_ALL, 64)
++ARCHINFO(arm64e, arm64e, MachO::CPU_TYPE_ARM64, MachO::CPU_SUBTYPE_ARM64E, 64)
+ 
+ 
+ ///
+ /// ARM64_32 architectures sorted by cpu sub type id
+ ///
+-ARCHINFO(arm64_32, MachO::CPU_TYPE_ARM64_32, MachO::CPU_SUBTYPE_ARM64_32_V8, 32)
++ARCHINFO(arm64_32, arm64_32, MachO::CPU_TYPE_ARM64_32, MachO::CPU_SUBTYPE_ARM64_32_V8, 32)
+--- llvm/include/llvm/TextAPI/Architecture.h
++++ llvm/include/llvm/TextAPI/Architecture.h
+@@ -26,7 +26,7 @@
+ 
+ /// Defines the architecture slices that are supported by Text-based Stub files.
+ enum Architecture : uint8_t {
+-#define ARCHINFO(Arch, Type, SubType, NumBits) AK_##Arch,
++#define ARCHINFO(Arch, Name, Type, SubType, NumBits) AK_##Arch,
+ #include "llvm/TextAPI/Architecture.def"
+ #undef ARCHINFO
+   AK_unknown, // this has to go last.
+--- llvm/lib/TextAPI/Architecture.cpp
++++ llvm/lib/TextAPI/Architecture.cpp
+@@ -21,7 +21,7 @@
+ namespace MachO {
+ 
+ Architecture getArchitectureFromCpuType(uint32_t CPUType, uint32_t CPUSubType) {
+-#define ARCHINFO(Arch, Type, Subtype, NumBits)                                 \
++#define ARCHINFO(Arch, Name, Type, Subtype, NumBits)                           \
+   if (CPUType == (Type) &&                                                     \
+       (CPUSubType & ~MachO::CPU_SUBTYPE_MASK) == (Subtype))                    \
+     return AK_##Arch;
+@@ -33,7 +33,7 @@
+ 
+ Architecture getArchitectureFromName(StringRef Name) {
+   return StringSwitch<Architecture>(Name)
+-#define ARCHINFO(Arch, Type, Subtype, NumBits) .Case(#Arch, AK_##Arch)
++#define ARCHINFO(Arch, Name, Type, Subtype, NumBits) .Case(#Name, AK_##Arch)
+ #include "llvm/TextAPI/Architecture.def"
+ #undef ARCHINFO
+       .Default(AK_unknown);
+@@ -41,9 +41,9 @@
+ 
+ StringRef getArchitectureName(Architecture Arch) {
+   switch (Arch) {
+-#define ARCHINFO(Arch, Type, Subtype, NumBits)                                 \
++#define ARCHINFO(Arch, Name, Type, Subtype, NumBits)                           \
+   case AK_##Arch:                                                              \
+-    return #Arch;
++    return #Name;
+ #include "llvm/TextAPI/Architecture.def"
+ #undef ARCHINFO
+   case AK_unknown:
+@@ -57,7 +57,7 @@
+ 
+ std::pair<uint32_t, uint32_t> getCPUTypeFromArchitecture(Architecture Arch) {
+   switch (Arch) {
+-#define ARCHINFO(Arch, Type, Subtype, NumBits)                                 \
++#define ARCHINFO(Arch, Name, Type, Subtype, NumBits)                           \
+   case AK_##Arch:                                                              \
+     return std::make_pair(Type, Subtype);
+ #include "llvm/TextAPI/Architecture.def"
+@@ -77,7 +77,7 @@
+ 
+ bool is64Bit(Architecture Arch) {
+   switch (Arch) {
+-#define ARCHINFO(Arch, Type, Subtype, NumBits)                                 \
++#define ARCHINFO(Arch, Name, Type, Subtype, NumBits)                           \
+   case AK_##Arch:                                                              \
+     return NumBits == 64;
+ #include "llvm/TextAPI/Architecture.def"
+--- llvm/lib/TextAPI/TextStubCommon.cpp
++++ llvm/lib/TextAPI/TextStubCommon.cpp
+@@ -133,7 +133,7 @@
+ 
+ void ScalarBitSetTraits<ArchitectureSet>::bitset(IO &IO,
+                                                  ArchitectureSet &Archs) {
+-#define ARCHINFO(arch, type, subtype, numbits)                                 \
++#define ARCHINFO(arch, name, type, subtype, numbits)                           \
+   IO.bitSetCase(Archs, #arch, 1U << static_cast<int>(AK_##arch));
+ #include "llvm/TextAPI/Architecture.def"
+ #undef ARCHINFO
diff --git a/pkgs/development/compilers/llvm/19/llvm/polly-lit-cfg-add-libs-to-dylib-path.patch b/pkgs/development/compilers/llvm/19/llvm/polly-lit-cfg-add-libs-to-dylib-path.patch
new file mode 100644
index 000000000000..1354ad267314
--- /dev/null
+++ b/pkgs/development/compilers/llvm/19/llvm/polly-lit-cfg-add-libs-to-dylib-path.patch
@@ -0,0 +1,24 @@
+diff --git a/tools/polly/test/lit.cfg b/tools/polly/test/lit.cfg
+index 41e3a589c61e..09f3b17498b0 100644
+--- a/tools/polly/test/lit.cfg
++++ b/tools/polly/test/lit.cfg
+@@ -36,9 +36,17 @@ base_paths = [config.llvm_tools_dir, config.environment['PATH']]
+ path = os.path.pathsep.join(base_paths + config.extra_paths)
+ config.environment['PATH'] = path
+ 
++# (Copied from polly/test/Unit/lit.cfg)
++if platform.system() == 'Darwin':
++    shlibpath_var = 'DYLD_LIBRARY_PATH'
++elif platform.system() == 'Windows':
++    shlibpath_var = 'PATH'
++else:
++    shlibpath_var = 'LD_LIBRARY_PATH'
++
+ path = os.path.pathsep.join((config.llvm_libs_dir,
+-                              config.environment.get('LD_LIBRARY_PATH','')))
+-config.environment['LD_LIBRARY_PATH'] = path
++                              config.environment.get(shlibpath_var,'')))
++config.environment[shlibpath_var] = path
+ 
+ llvm_config.use_default_substitutions()
+ 
diff --git a/pkgs/development/compilers/llvm/19/openmp/run-lit-directly.patch b/pkgs/development/compilers/llvm/19/openmp/run-lit-directly.patch
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 6223f2d93d0c..d228a8ebd468 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -83,19 +83,6 @@ stdenv.mkDerivation (
         libllvmLibdir = "${libllvm.lib}/lib";
       })
     ]
-    # Fixes a bunch of lambda-related crashes
-    # https://github.com/llvm/llvm-project/pull/93206
-    ++ lib.optional (lib.versions.major release_version == "18") (fetchpatch {
-      name = "tweak-tryCaptureVariable-for-unevaluated-lambdas.patch";
-      url = "https://github.com/llvm/llvm-project/commit/3d361b225fe89ce1d8c93639f27d689082bd8dad.patch";
-      # TreeTransform.h is not affected in LLVM 18.
-      excludes = [
-        "docs/ReleaseNotes.rst"
-        "lib/Sema/TreeTransform.h"
-      ];
-      stripLen = 1;
-      hash = "sha256-1NKej08R9SPlbDY/5b0OKUsHjX07i9brR84yXiPwi7E=";
-    })
     ++ extraPatches;
 
     nativeBuildInputs = [
@@ -167,12 +154,9 @@ stdenv.mkDerivation (
     postInstall = ''
       ln -sv $out/bin/clang $out/bin/cpp
     ''
-    + (lib.optionalString
-      ((lib.versionAtLeast release_version "19") && !(lib.versionAtLeast release_version "21"))
-      ''
-        mv $out/lib/clang $lib/lib/clang
-      ''
-    )
+    + lib.optionalString (!(lib.versionAtLeast release_version "21")) ''
+      mv $out/lib/clang $lib/lib/clang
+    ''
     + ''
 
       # Move libclang to 'lib' output
diff --git a/pkgs/development/compilers/llvm/common/common-let.nix b/pkgs/development/compilers/llvm/common/common-let.nix
index d8b636feac5d..cc1a3faefd2e 100644
--- a/pkgs/development/compilers/llvm/common/common-let.nix
+++ b/pkgs/development/compilers/llvm/common/common-let.nix
@@ -12,15 +12,10 @@ rec {
   llvm_meta = {
     license =
       with lib.licenses;
-      # Contributions after June 1st, 2024 are only licensed under asl20 and
-      # llvm-exception: https://github.com/llvm/llvm-project/pull/92394
-      if lib.versionAtLeast release_version "19" then
-        AND [
-          ncsa
-          (WITH asl20 llvm-exception)
-        ]
-      else
-        ncsa;
+      AND [
+        ncsa
+        (WITH asl20 llvm-exception)
+      ];
     teams = [
       lib.teams.llvm
       lib.teams.security-review
diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
index e98a672d0825..db1213342789 100644
--- a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
@@ -37,8 +37,7 @@
   # implementation of the routines instead of the implementation
   # using ad-hoc mutexes (which doesn't depend on libc at all).
   # Use of pthreads helps code play better with sanitizers.
-  withAtomicsPthread ?
-    lib.versionAtLeast release_version "19" && stdenv.cc.libc != null && !stdenv.hostPlatform.isMinGW,
+  withAtomicsPthread ? stdenv.cc.libc != null && !stdenv.hostPlatform.isMinGW,
 
   # In recent releases, the compiler-rt build seems to produce
   # many `libclang_rt*` libraries, but not a single unified
@@ -190,28 +189,12 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals noSanitizers [
     (lib.cmakeBool "COMPILER_RT_BUILD_SANITIZERS" false)
   ]
-  ++
-    lib.optionals
-      (
-        (useLLVM && !haveLibcxx)
-        || !haveLibc
-        || bareMetal
-        || isMusl
-        || isDarwinStatic
-        # On Darwin, `darwin.libcxx` is the libcxx shipped inside the Apple SDK,
-        # so it is bumped together with the SDK. In libcxx 21 (Apple SDK 26.4+),
-        # the fallbacks for `__builtin_ctzg`/`__builtin_clzg` were removed because
-        # clang 18 support was dropped: https://github.com/llvm/llvm-project/pull/133920
-        # Clang 18 itself doesn't recognize those builtins, so the C++ components
-        # of compiler-rt 18 (which include `<algorithm>` etc.) fail to compile.
-        || (lib.versions.major release_version == "18" && stdenv.hostPlatform.isDarwin)
-      )
-      [
-        (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
-        (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
-        (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
-        (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false) # may be possible to build with musl if necessary
-      ]
+  ++ lib.optionals ((useLLVM && !haveLibcxx) || !haveLibc || bareMetal || isMusl || isDarwinStatic) [
+    (lib.cmakeBool "COMPILER_RT_BUILD_XRAY" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_LIBFUZZER" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_MEMPROF" false)
+    (lib.cmakeBool "COMPILER_RT_BUILD_ORC" false) # may be possible to build with musl if necessary
+  ]
   ++ lib.optionals (!haveLibc || bareMetal) [
     (lib.cmakeBool "COMPILER_RT_BUILD_PROFILE" false)
     (lib.cmakeBool "CMAKE_C_COMPILER_WORKS" true)
@@ -251,7 +234,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "COMPILER_RT_ENABLE_IOS" false)
     ]
   )
-  ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "19") [
+  ++ lib.optionals noSanitizers [
     (lib.cmakeBool "COMPILER_RT_BUILD_CTX_PROFILE" false)
   ]
   ++
@@ -276,11 +259,7 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail 'set(X86 i386)' 'set(X86 i386 i486 i586 i686)'
     ''
     + lib.optionalString (!haveLibc) (
-      (lib.optionalString (lib.versions.major release_version == "18") ''
-        substituteInPlace lib/builtins/aarch64/sme-libc-routines.c \
-          --replace-fail "<stdlib.h>" "<stddef.h>"
-      '')
-      + ''
+      ''
         substituteInPlace lib/builtins/int_util.c \
           --replace-fail "#include <stdlib.h>" ""
       ''
@@ -313,15 +292,13 @@ stdenv.mkDerivation (finalAttrs: {
         ''
       )
     )
-    +
-      lib.optionalString (lib.versionAtLeast release_version "19")
-        # codesign in sigtool doesn't support the various options used by the build
-        # and is present in the bootstrap-tools. Removing find_program prevents the
-        # build from trying to use it and failing.
-        ''
-          substituteInPlace cmake/Modules/AddCompilerRT.cmake \
-            --replace-fail 'find_program(CODESIGN codesign)' ""
-        '';
+    # codesign in sigtool doesn't support the various options used by the build
+    # and is present in the bootstrap-tools. Removing find_program prevents the
+    # build from trying to use it and failing.
+    + ''
+      substituteInPlace cmake/Modules/AddCompilerRT.cmake \
+        --replace-fail 'find_program(CODESIGN codesign)' ""
+    '';
 
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     cmakeFlagsArray+=(
diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index 463bfd860cea..e7d94cce5bd4 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -185,6 +185,8 @@ makeScopeWithSplicing' {
 
       libclang = callPackage ./clang { };
 
+      bolt = callPackage ./bolt { };
+
       clang-unwrapped = self.libclang;
 
       llvm-manpages = lib.lowPrio (
@@ -475,9 +477,6 @@ makeScopeWithSplicing' {
 
       mlir = callPackage ./mlir { };
     }
-    // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "19") {
-      bolt = callPackage ./bolt { };
-    }
     // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "20") (
       let
         # Standalone flang still resolves driver/option definitions via the
diff --git a/pkgs/development/compilers/llvm/common/lld/default.nix b/pkgs/development/compilers/llvm/common/lld/default.nix
index c09c1c4e9d61..ea63d8f58d63 100644
--- a/pkgs/development/compilers/llvm/common/lld/default.nix
+++ b/pkgs/development/compilers/llvm/common/lld/default.nix
@@ -14,7 +14,6 @@
   version,
   devExtraCmakeFlags ? [ ],
   getVersionFile,
-  fetchpatch,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "lld";
@@ -45,18 +44,9 @@ stdenv.mkDerivation (finalAttrs: {
     (getVersionFile "lld/gnu-install-dirs.patch")
   ]
   # https://github.com/llvm/llvm-project/pull/198129, which is fixed in 22.1.8
-  ++ lib.optional (lib.versionOlder release_version "22") (
-    getVersionFile "lld/initialize-symbol-fields.patch"
-  )
-  ++ lib.optional (lib.versions.major release_version == "18") (
-    # https://github.com/llvm/llvm-project/pull/97122
-    fetchpatch {
-      name = "more-openbsd-program-headers.patch";
-      url = "https://github.com/llvm/llvm-project/commit/d7fd8b19e560fbb613159625acd8046d0df75115.patch";
-      stripLen = 1;
-      hash = "sha256-7wTy7XDTx0+fhWQpW1KEuz7xJvpl42qMTUfd20KGOfA=";
-    }
-  );
+  ++ lib.optionals (lib.versionOlder release_version "22") [
+    (getVersionFile "lld/initialize-symbol-fields.patch")
+  ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
index 70d7bafd4fdf..659deaf606e4 100644
--- a/pkgs/development/compilers/llvm/common/lldb/default.nix
+++ b/pkgs/development/compilers/llvm/common/lldb/default.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (
               cp -r ${monorepoSrc}/cmake "$out"
               cp -r ${monorepoSrc}/lldb "$out"
             ''
-            + lib.optionalString (lib.versionAtLeast release_version "19" && enableManpages) ''
+            + lib.optionalString enableManpages ''
               mkdir -p "$out/llvm"
               cp -r ${monorepoSrc}/llvm/docs "$out/llvm/docs"
             ''
@@ -87,11 +87,6 @@ stdenv.mkDerivation (
     patches = [
       (getVersionFile "lldb/gnu-install-dirs.patch")
     ]
-    ++ lib.optionals (lib.versions.major release_version == "18") [
-      # Fix build with gcc15
-      # https://github.com/llvm/llvm-project/commit/bb59f04e7e75dcbe39f1bf952304a157f0035314
-      ./lldb-add-include-cstdint.patch
-    ]
     ++ lib.optionals (lib.versionOlder (lib.versions.major release_version) "23") [
       # Backports several fixes to export trie parsing. Otherwise, LLDB crashes when starting a debugging session on macOS 27.
       (getVersionFile "lldb/backport-ParseTrieEntries-fixes.patch")
diff --git a/pkgs/development/compilers/llvm/common/lldb/lldb-add-include-cstdint.patch b/pkgs/development/compilers/llvm/common/lldb/lldb-add-include-cstdint.patch
deleted file mode 100644
index 2ca0b9a3eb38..000000000000
--- a/pkgs/development/compilers/llvm/common/lldb/lldb-add-include-cstdint.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-Rebase of upstream commit:
-https://github.com/llvm/llvm-project/commit/bb59f04e7e75dcbe39f1bf952304a157f0035314
-
-diff --git a/include/lldb/Utility/AddressableBits.h b/include/lldb/Utility/AddressableBits.h
-index 0d27c3561ec27..8c7a1ec5f52c0 100644
---- a/include/lldb/Utility/AddressableBits.h
-+++ b/include/lldb/Utility/AddressableBits.h
-@@ -12,6 +12,8 @@
- #include "lldb/lldb-forward.h"
- 
-+#include <cstdint>
-+
- namespace lldb_private {
- 
- /// \class AddressableBits AddressableBits.h "lldb/Core/AddressableBits.h"
-
diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 9328b051301e..1ee5a25137fd 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -134,167 +134,125 @@ stdenv.mkDerivation (
       "shadowstack"
     ];
 
-    patches =
+    patches = [
       # Support custom installation dirs
       # Originally based off https://reviews.llvm.org/D99484
       # Latest state: https://github.com/llvm/llvm-project/pull/125376
-      [ (getVersionFile "llvm/gnu-install-dirs.patch") ]
-      ++ [
-        # Running the tests involves invoking binaries (like `opt`) that depend on
-        # the LLVM dylibs and reference them by absolute install path (i.e. their
-        # nix store path).
-        #
-        # Because we have not yet run the install phase (we're running these tests
-        # as part of `checkPhase` instead of `installCheckPhase`) these absolute
-        # paths do not exist yet; to work around this we point the loader (`ld` on
-        # unix, `dyld` on macOS) at the `lib` directory which will later become this
-        # package's `lib` output.
-        #
-        # Previously we would just set `LD_LIBRARY_PATH` to include the build `lib`
-        # dir but:
-        #   - this doesn't generalize well to other platforms; `lit` doesn't forward
-        #     `DYLD_LIBRARY_PATH` (macOS):
-        #     + https://github.com/llvm/llvm-project/blob/0d89963df354ee309c15f67dc47c8ab3cb5d0fb2/llvm/utils/lit/lit/TestingConfig.py#L26
-        #   - even if `lit` forwarded this env var, we actually cannot set
-        #     `DYLD_LIBRARY_PATH` in the child processes `lit` launches because
-        #     `DYLD_LIBRARY_PATH` (and `DYLD_FALLBACK_LIBRARY_PATH`) is cleared for
-        #     "protected processes" (i.e. the python interpreter that runs `lit`):
-        #     https://stackoverflow.com/a/35570229
-        #   - other LLVM subprojects deal with this issue by having their `lit`
-        #     configuration set these env vars for us; it makes sense to do the same
-        #     for LLVM:
-        #     + https://github.com/llvm/llvm-project/blob/4c106cfdf7cf7eec861ad3983a3dd9a9e8f3a8ae/clang-tools-extra/test/Unit/lit.cfg.py#L22-L31
-        #
-        # !!! TODO: look into upstreaming this patch
-        (getVersionFile "llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch")
-
-        # `lit` has a mode where it executes run lines as a shell script which is
-        # constructs; this is problematic for macOS because it means that there's
-        # another process in between `lit` and the binaries being tested. As noted
-        # above, this means that `DYLD_LIBRARY_PATH` is cleared which means that our
-        # tests fail with dyld errors.
-        #
-        # To get around this we patch `lit` to reintroduce `DYLD_LIBRARY_PATH`, when
-        # present in the test configuration.
-        #
-        # It's not clear to me why this isn't an issue for LLVM developers running
-        # on macOS (nothing about this _seems_ nix specific)..
-        (getVersionFile "llvm/lit-shell-script-runner-set-dyld-library-path.patch")
-      ]
-      ++
-        lib.optional (lib.versionOlder release_version "19")
-          # Add missing include headers to build against gcc-15:
-          #   https://github.com/llvm/llvm-project/pull/101761
-          (
-            fetchpatch {
-              url = "https://github.com/llvm/llvm-project/commit/7e44305041d96b064c197216b931ae3917a34ac1.patch";
-              hash = "sha256-1htuzsaPHbYgravGc1vrR8sqpQ/NSQ8PUZeAU8ucCFk=";
-              stripLen = 1;
-            }
-          )
-      ++ lib.optionals (lib.versions.major release_version == "18") [
-        # Reorgs one test so the next patch applies
-        (fetchpatch {
-          name = "osabi-test-reorg.patch";
-          url = "https://github.com/llvm/llvm-project/commit/06cecdc60ec9ebfdd4d8cdb2586d201272bdf6bd.patch";
-          stripLen = 1;
-          hash = "sha256-s9GZTNgzLS511Pzh6Wb1hEV68lxhmLWXjlybHBDMhvM=";
-        })
-        # Sets the OSABI for OpenBSD, needed for an LLD patch for OpenBSD.
-        # https://github.com/llvm/llvm-project/pull/98553
-        (fetchpatch {
-          name = "mc-set-openbsd-osabi.patch";
-          url = "https://github.com/llvm/llvm-project/commit/b64c1de714c50bec7493530446ebf5e540d5f96a.patch";
-          stripLen = 1;
-          hash = "sha256-fqw5gTSEOGs3kAguR4tINFG7Xja1RAje+q67HJt2nGg=";
-        })
-        # Fix build with gcc15
-        # https://github.com/llvm/llvm-project/commit/8f39502b85d34998752193e85f36c408d3c99248
-        # https://github.com/llvm/llvm-project/commit/7abf44069aec61eee147ca67a6333fc34583b524
-        ./llvm-add-include-cstdint.patch
-      ]
-      ++ lib.optionals (lib.versionOlder release_version "19") [
-        # Fixes test-suite on glibc 2.40 (https://github.com/llvm/llvm-project/pull/100804)
-        (fetchpatch {
-          url = "https://github.com/llvm/llvm-project/commit/1e8df9e85a1ff213e5868bd822877695f27504ad.patch";
-          hash = "sha256-mvBlG2RxpZPFnPI7jvCMz+Fc8JuM15Ye3th1FVZMizE=";
-          stripLen = 1;
-        })
-      ]
-      ++ lib.optionals enablePolly [
-        # Just like the `gnu-install-dirs` patch, but for `polly`.
-        (getVersionFile "llvm/gnu-install-dirs-polly.patch")
-        # Just like the `llvm-lit-cfg` patch, but for `polly`.
-        (getVersionFile "llvm/polly-lit-cfg-add-libs-to-dylib-path.patch")
-      ]
-      ++
-        lib.optional (lib.versions.major release_version == "20")
-          # Test failure on riscv64, fixed in llvm 21
-          # https://github.com/llvm/llvm-project/issues/150818
-          (
-            fetchpatch {
-              url = "https://github.com/llvm/llvm-project/commit/bd49bbaaafc98433a2cb4e95ce25b7a201baf5a5.patch";
-              hash = "sha256-3hkbYPUVRAtWpo5qBmc2jLZLivURMx8T0GQomvNZesc=";
-              stripLen = 1;
-            }
-          )
-      ++ lib.optionals (lib.versions.major release_version == "21") [
-        # Several LLVM versions have a bug in SelectionDAG that causes
-        # miscompilations around conditional poisions. This was exposed due to
-        # Rust 1.97.0 exercising the involved code path heavily and generating
-        # segfaulting code. The patch was made to LLVM 23, but the tests have
-        # many conflicts, so we vendor a version-specific modified version.
-        #
-        # This should be backported to older LLVM versions as well, but this
-        # has not yet been done in order to ship the more important fixes
-        # quickly.
-        #
-        # Rust issue: https://github.com/rust-lang/rust/issues/159035
-        # LLVM issue: https://github.com/llvm/llvm-project/issues/208611
-        # LLVM PR: https://github.com/llvm/llvm-project/pull/208683
-        (getVersionFile "llvm/sdag-freeze-condition-in-select-of-load-fold.patch")
-      ]
-      ++ lib.optionals (lib.versions.major release_version == "22") [
-        # Same issue and fix as above, for LLVM 22. While LLVM 22 was EOL at
-        # the time of the LLVM PR, and was thus not backported upstream, the
-        # backport was made to Rust's LLVM fork on LLVM 22.1. Accordingly, we
-        # fetch the patch from there.
-        (fetchpatch {
-          name = "llvm-22-sdag-freeze-condition-in-select-of-load-fold.patch";
-          url = "https://github.com/rust-lang/llvm-project/commit/abcef279cd33492fe8301c8873fc535fa4dbf0d5.patch";
-          stripLen = 1;
-          hash = "sha256-HHVMVL7ZWiZkbfnD37zYxFWnfvI3LNS0Z2oFHhOaZsU=";
-        })
-      ]
-      ++ lib.optionals (lib.versionOlder release_version "22") [
-        # Fixes incorrect template specializations that cause building LLVM to fail to build after Darwin bumps its
-        # system libc++ headers to 22.1.6+apple-sdk-27.0. These definitions were also UB apparently.
-        # See: https://github.com/llvm/llvm-project/pull/160804
-        (getVersionFile "llvm/get-rid-of-incorrect-std-template-specializations.patch")
-      ]
-      ++ lib.optionals (lib.versionOlder release_version "23") [
-        # As of macOS 27 (and iOS 27, etc), the Darwin version number is the same as the OS version number.
-        # This change breaks target parsing because `darwin27` is incorrectly interpreted as macOS 28.
-        # This patch is a backport of the target parsing changes in LLVM 23, which fixes the problem.
-        # Hopefully, Apple does not change the version number scheme again any time soon.
-        (getVersionFile "llvm/backport-darwin-triple-parsing.patch")
-      ]
-      ++ lib.optionals (lib.versionOlder release_version "22") [
-        # Needed to add arm64e.x1 support, as the enum name differs from the architecture name
-        (getVersionFile "llvm/llvm-textapi-separate-arch-name-enum-label.patch")
-      ]
-      ++ lib.optionals (lib.versionOlder release_version "23") [
-        # Needed to link with the macOS 27 sdk, as it has libraries linked for arm64e.x1
-        # a new arm64 subtype that gives more pointer authentication machinery.
-        # Vendored backport of the patch for LLVM 23
-        (getVersionFile "llvm/backport-minimal-arm64e_x1-support.patch")
-      ]
-      ++ lib.optionals (lib.versionOlder release_version "23") [
-        # macOS 27 requires the string pool to be pointer-aligned when dylibs are linked against the 27.0 SDK.
-        # While ld64 does align them correctly, they are misaligned by LLVM’s `strip`.
-        # See: https://github.com/llvm/llvm-project/issues/203678
-        (getVersionFile "llvm/align-__linkedit-entries-to-pointer-size.patch")
-      ];
+      (getVersionFile "llvm/gnu-install-dirs.patch")
+
+      # Running the tests involves invoking binaries (like `opt`) that depend on
+      # the LLVM dylibs and reference them by absolute install path (i.e. their
+      # nix store path).
+      #
+      # Because we have not yet run the install phase (we're running these tests
+      # as part of `checkPhase` instead of `installCheckPhase`) these absolute
+      # paths do not exist yet; to work around this we point the loader (`ld` on
+      # unix, `dyld` on macOS) at the `lib` directory which will later become this
+      # package's `lib` output.
+      #
+      # Previously we would just set `LD_LIBRARY_PATH` to include the build `lib`
+      # dir but:
+      #   - this doesn't generalize well to other platforms; `lit` doesn't forward
+      #     `DYLD_LIBRARY_PATH` (macOS):
+      #     + https://github.com/llvm/llvm-project/blob/0d89963df354ee309c15f67dc47c8ab3cb5d0fb2/llvm/utils/lit/lit/TestingConfig.py#L26
+      #   - even if `lit` forwarded this env var, we actually cannot set
+      #     `DYLD_LIBRARY_PATH` in the child processes `lit` launches because
+      #     `DYLD_LIBRARY_PATH` (and `DYLD_FALLBACK_LIBRARY_PATH`) is cleared for
+      #     "protected processes" (i.e. the python interpreter that runs `lit`):
+      #     https://stackoverflow.com/a/35570229
+      #   - other LLVM subprojects deal with this issue by having their `lit`
+      #     configuration set these env vars for us; it makes sense to do the same
+      #     for LLVM:
+      #     + https://github.com/llvm/llvm-project/blob/4c106cfdf7cf7eec861ad3983a3dd9a9e8f3a8ae/clang-tools-extra/test/Unit/lit.cfg.py#L22-L31
+      #
+      # !!! TODO: look into upstreaming this patch
+      (getVersionFile "llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch")
+
+      # `lit` has a mode where it executes run lines as a shell script which is
+      # constructs; this is problematic for macOS because it means that there's
+      # another process in between `lit` and the binaries being tested. As noted
+      # above, this means that `DYLD_LIBRARY_PATH` is cleared which means that our
+      # tests fail with dyld errors.
+      #
+      # To get around this we patch `lit` to reintroduce `DYLD_LIBRARY_PATH`, when
+      # present in the test configuration.
+      #
+      # It's not clear to me why this isn't an issue for LLVM developers running
+      # on macOS (nothing about this _seems_ nix specific)..
+      (getVersionFile "llvm/lit-shell-script-runner-set-dyld-library-path.patch")
+    ]
+    ++ lib.optionals enablePolly [
+      # Just like the `gnu-install-dirs` patch, but for `polly`.
+      (getVersionFile "llvm/gnu-install-dirs-polly.patch")
+      # Just like the `llvm-lit-cfg` patch, but for `polly`.
+      (getVersionFile "llvm/polly-lit-cfg-add-libs-to-dylib-path.patch")
+    ]
+    ++ lib.optionals (lib.versions.major release_version == "20") [
+      # Test failure on riscv64, fixed in llvm 21
+      # https://github.com/llvm/llvm-project/issues/150818
+      (fetchpatch {
+        url = "https://github.com/llvm/llvm-project/commit/bd49bbaaafc98433a2cb4e95ce25b7a201baf5a5.patch";
+        hash = "sha256-3hkbYPUVRAtWpo5qBmc2jLZLivURMx8T0GQomvNZesc=";
+        stripLen = 1;
+      })
+    ]
+    ++ lib.optionals (lib.versions.major release_version == "21") [
+      # Several LLVM versions have a bug in SelectionDAG that causes
+      # miscompilations around conditional poisions. This was exposed due to
+      # Rust 1.97.0 exercising the involved code path heavily and generating
+      # segfaulting code. The patch was made to LLVM 23, but the tests have
+      # many conflicts, so we vendor a version-specific modified version.
+      #
+      # This should be backported to older LLVM versions as well, but this
+      # has not yet been done in order to ship the more important fixes
+      # quickly.
+      #
+      # Rust issue: https://github.com/rust-lang/rust/issues/159035
+      # LLVM issue: https://github.com/llvm/llvm-project/issues/208611
+      # LLVM PR: https://github.com/llvm/llvm-project/pull/208683
+      (getVersionFile "llvm/sdag-freeze-condition-in-select-of-load-fold.patch")
+    ]
+    ++ lib.optionals (lib.versions.major release_version == "22") [
+      # Same issue and fix as above, for LLVM 22. While LLVM 22 was EOL at
+      # the time of the LLVM PR, and was thus not backported upstream, the
+      # backport was made to Rust's LLVM fork on LLVM 22.1. Accordingly, we
+      # fetch the patch from there.
+      (fetchpatch {
+        name = "llvm-22-sdag-freeze-condition-in-select-of-load-fold.patch";
+        url = "https://github.com/rust-lang/llvm-project/commit/abcef279cd33492fe8301c8873fc535fa4dbf0d5.patch";
+        stripLen = 1;
+        hash = "sha256-HHVMVL7ZWiZkbfnD37zYxFWnfvI3LNS0Z2oFHhOaZsU=";
+      })
+    ]
+    ++ lib.optionals (lib.versionOlder release_version "22") [
+      # Fixes incorrect template specializations that cause building LLVM to fail to build after Darwin bumps its
+      # system libc++ headers to 22.1.6+apple-sdk-27.0. These definitions were also UB apparently.
+      # See: https://github.com/llvm/llvm-project/pull/160804
+      (getVersionFile "llvm/get-rid-of-incorrect-std-template-specializations.patch")
+    ]
+    ++ lib.optionals (lib.versionOlder release_version "23") [
+      # As of macOS 27 (and iOS 27, etc), the Darwin version number is the same as the OS version number.
+      # This change breaks target parsing because `darwin27` is incorrectly interpreted as macOS 28.
+      # This patch is a backport of the target parsing changes in LLVM 23, which fixes the problem.
+      # Hopefully, Apple does not change the version number scheme again any time soon.
+      (getVersionFile "llvm/backport-darwin-triple-parsing.patch")
+    ]
+    ++ lib.optionals (lib.versionOlder release_version "22") [
+      # Needed to add arm64e.x1 support, as the enum name differs from the architecture name
+      (getVersionFile "llvm/llvm-textapi-separate-arch-name-enum-label.patch")
+    ]
+    ++ lib.optionals (lib.versionOlder release_version "23") [
+      # Needed to link with the macOS 27 sdk, as it has libraries linked for arm64e.x1
+      # a new arm64 subtype that gives more pointer authentication machinery.
+      # Vendored backport of the patch for LLVM 23
+      (getVersionFile "llvm/backport-minimal-arm64e_x1-support.patch")
+    ]
+    ++ lib.optionals (lib.versionOlder release_version "23") [
+      # macOS 27 requires the string pool to be pointer-aligned when dylibs are linked against the 27.0 SDK.
+      # While ld64 does align them correctly, they are misaligned by LLVM’s `strip`.
+      # See: https://github.com/llvm/llvm-project/issues/203678
+      (getVersionFile "llvm/align-__linkedit-entries-to-pointer-size.patch")
+    ];
 
     nativeBuildInputs = [
       cmake
@@ -372,12 +330,6 @@ stdenv.mkDerivation (
             substituteInPlace unittests/Support/VirtualFileSystemTest.cpp \
               --replace-fail "PhysicalFileSystemWorkingDirFailure" "DISABLED_PhysicalFileSystemWorkingDirFailure"
           ''
-        +
-          # This test fails with a `dysmutil` crash; have not yet dug into what's
-          # going on here (TODO(@rrbutani)).
-          lib.optionalString (stdenv.hostPlatform.isx86 && lib.versionOlder release_version "19") ''
-            rm test/tools/dsymutil/ARM/obfuscated.test
-          ''
         +
           # Requires a version of `codesign` that supports signing bundles, which sigtool does not support.
           lib.optionalString (lib.versionAtLeast release_version "23") ''
diff --git a/pkgs/development/compilers/llvm/common/llvm/llvm-add-include-cstdint.patch b/pkgs/development/compilers/llvm/common/llvm/llvm-add-include-cstdint.patch
deleted file mode 100644
index d1e327668bc5..000000000000
--- a/pkgs/development/compilers/llvm/common/llvm/llvm-add-include-cstdint.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-Rebase of 2 upstream commits:
-https://github.com/llvm/llvm-project/commit/8f39502b85d34998752193e85f36c408d3c99248
-https://github.com/llvm/llvm-project/commit/7abf44069aec61eee147ca67a6333fc34583b524
-
-diff --git a/lib/Target/AMDGPU/MCTargetDesc/AMDGPUMCTargetDesc.h b/lib/Target/AMDGPU/MCTargetDesc/AMDGPUMCTargetDesc.h
-index 3ef00f75735b0..879dbe1b279b1 100644
---- a/lib/Target/AMDGPU/MCTargetDesc/AMDGPUMCTargetDesc.h
-+++ b/lib/Target/AMDGPU/MCTargetDesc/AMDGPUMCTargetDesc.h
-@@ -15,6 +15,7 @@
- #ifndef LLVM_LIB_TARGET_AMDGPU_MCTARGETDESC_AMDGPUMCTARGETDESC_H
- #define LLVM_LIB_TARGET_AMDGPU_MCTARGETDESC_AMDGPUMCTARGETDESC_H
- 
-+#include <cstdint>
- #include <memory>
- 
- namespace llvm {
-diff --git a/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h b/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h
-index e166b68668d9b..0e0e13e896aea 100644
---- a/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h
-+++ b/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h
-@@ -14,6 +14,7 @@
- #define LLVM_LIB_TARGET_X86_MCTARGETDESC_X86MCTARGETDESC_H
- 
-+#include <cstdint>
- #include <memory>
- #include <string>
- 
diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index d6792fa1a94b..03e1c04c0331 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -64,11 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  patches =
-    lib.optional (lib.versionOlder release_version "19") (getVersionFile "openmp/fix-find-tool.patch")
-    ++ [
-      (getVersionFile "openmp/run-lit-directly.patch")
-    ];
+  # TODO: delete on staging. patch is empty.
+  patches = [ (getVersionFile "openmp/run-lit-directly.patch") ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index 16be1bc4178c..3bf9ddf307ae 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -12,19 +12,15 @@
   ];
   "clang/purity.patch" = [
     {
-      path = ../18;
+      path = ../19;
     }
   ];
   "lld/gnu-install-dirs.patch" = [
     {
-      path = ../18;
+      path = ../19;
     }
   ];
   "lld/initialize-symbol-fields.patch" = [
-    {
-      before = "19";
-      path = ../18;
-    }
     {
       after = "19";
       before = "20";
@@ -39,7 +35,7 @@
   "lldb/backport-ParseTrieEntries-fixes.patch" = [
     {
       before = "22";
-      path = ../18;
+      path = ../19;
     }
     {
       after = "22";
@@ -50,7 +46,7 @@
   "lldb/gnu-install-dirs.patch" = [
     {
       before = "23";
-      path = ../18;
+      path = ../19;
     }
     {
       after = "23";
@@ -60,7 +56,7 @@
   "llvm/align-__linkedit-entries-to-pointer-size.patch" = [
     {
       before = "22";
-      path = ../18;
+      path = ../19;
     }
     {
       after = "22";
@@ -70,9 +66,8 @@
   ];
   "llvm/backport-darwin-triple-parsing.patch" = [
     {
-      after = "18";
       before = "21";
-      path = ../18;
+      path = ../19;
     }
     {
       after = "21";
@@ -80,11 +75,6 @@
     }
   ];
   "llvm/backport-minimal-arm64e_x1-support.patch" = [
-    {
-      after = "18";
-      before = "19";
-      path = ../18;
-    }
     {
       after = "19";
       before = "20";
@@ -103,7 +93,7 @@
   "llvm/get-rid-of-incorrect-std-template-specializations.patch" = [
     {
       before = "22";
-      path = ../18;
+      path = ../19;
     }
   ];
   "llvm/gnu-install-dirs.patch" = [
@@ -128,7 +118,7 @@
     }
     {
       before = "20";
-      path = ../18;
+      path = ../19;
     }
   ];
   "llvm/gnu-install-dirs-polly.patch" = [
@@ -138,7 +128,7 @@
     }
     {
       before = "20";
-      path = ../18;
+      path = ../19;
     }
   ];
   "llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch" = [
@@ -148,13 +138,13 @@
     }
     {
       before = "24";
-      path = ../18;
+      path = ../19;
     }
   ];
   "llvm/llvm-textapi-separate-arch-name-enum-label.patch" = [
     {
       before = "22";
-      path = ../18;
+      path = ../19;
     }
   ];
   "llvm/lit-shell-script-runner-set-dyld-library-path.patch" = [
@@ -163,65 +153,43 @@
       path = ../22;
     }
     {
-      path = ../18;
+      path = ../19;
       before = "22";
     }
   ];
   "llvm/polly-lit-cfg-add-libs-to-dylib-path.patch" = [
     {
-      path = ../18;
+      path = ../19;
     }
   ];
   "compiler-rt/X86-support-extension.patch" = [
     {
-      path = ../18;
+      path = ../19;
     }
   ];
   "compiler-rt/armv6-scudo-libatomic.patch" = [
     {
-      after = "19";
       path = ../19;
     }
-    {
-      before = "19";
-      path = ../18;
-    }
   ];
   "compiler-rt/normalize-var.patch" = [
     {
-      path = ../18;
-    }
-  ];
-  "openmp/fix-find-tool.patch" = [
-    {
-      before = "19";
-      path = ../18;
+      path = ../19;
     }
   ];
   "openmp/run-lit-directly.patch" = [
     {
-      path = ../18;
+      path = ../19;
     }
   ];
   "mlir/mlir-add-include-cstdint.patch" = [
     {
-      after = "18";
-      before = "19";
-      path = ../18;
-    }
-    {
-      after = "19";
       before = "20";
       path = ../19;
     }
   ];
   "mlir/mlir-tablegen-imported-target.patch" = [
     {
-      before = "19";
-      path = ../18;
-    }
-    {
-      after = "19";
       before = "21";
       path = ../19;
     }
diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index c19a3e558b64..73756b7ddba1 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -22,7 +22,6 @@
 }@packageSetArgs:
 let
   versions = {
-    "18.1.8".officialRelease.sha256 = "sha256-iiZKMRo/WxJaBXct9GdAcAT3cz9d9pnAcO1mmR6oPNE=";
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 00b9ed785762..4cb677a9c57b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -244,7 +244,6 @@ mapAliases {
   llvmPackages_latest = llvmPackages_23;
   llvmPackages_git = (callPackages ../development/compilers/llvm { }).git;
   # these are for convenience, not for backward compat., and shouldn't expire until the package is deprecated.
-  clang18Stdenv = lib.lowPrio llvmPackages_18.stdenv;
   clang19Stdenv = lib.lowPrio llvmPackages_19.stdenv;
 
   lua = lua5; # Added 2026-10-03 preserve, reason: convenience
@@ -580,6 +579,7 @@ mapAliases {
   clang15Stdenv = throw "clang15Stdenv has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
   clang16Stdenv = throw "clang16Stdenv has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   clang17Stdenv = throw "clang17Stdenv has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  clang18Stdenv = throw "clang18Stdenv has been removed, as it is unmaintained and obsolete"; # Added 2026-11-20
   clang-tools_12 = throw "clang-tools_12 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   clang-tools_13 = throw "clang-tools_13 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   clang-tools_14 = throw "clang-tools_14 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
@@ -594,6 +594,7 @@ mapAliases {
   clang_15 = throw "clang_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
   clang_16 = throw "clang_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   clang_17 = throw "clang_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  clang_18 = throw "clang_18 has been removed, as it is unmaintained and obsolete"; # Added 2026-11-20
   clashmi = throw "'clashmi' has been removed, as it is unmaintained in nixpkgs"; # Added 2026-01-31
   clasp = throw "'clasp' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   classads = throw "'classads' has been removed, as it is unmaintained both upstream and in nixpkgs"; # Added 2026-06-27
@@ -1737,24 +1738,28 @@ mapAliases {
   lld_15 = throw "lld_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
   lld_16 = throw "lld_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   lld_17 = throw "lld_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  lld_18 = throw "lld_18 has been removed, as it is unmaintained and obsolete"; # Added 2026-11-20
   lldb_12 = throw "lldb_12 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   lldb_13 = throw "lldb_13 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   lldb_14 = throw "lldb_14 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   lldb_15 = throw "lldb_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
   lldb_16 = throw "lldb_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   lldb_17 = throw "lldb_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  lldb_18 = throw "lldb_18 has been removed, as it is unmaintained and obsolete"; # Added 2026-11-20
   llvm_12 = throw "llvm_12 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   llvm_13 = throw "llvm_13 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   llvm_14 = throw "llvm_14 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   llvm_15 = throw "llvm_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
   llvm_16 = throw "llvm_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   llvm_17 = throw "llvm_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  llvm_18 = throw "llvm_18 has been removed, as it is unmaintained and obsolete"; # Added 2026-11-20
   llvmPackages_12 = throw "llvmPackages_12 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   llvmPackages_13 = throw "llvmPackages_13 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   llvmPackages_14 = throw "llvmPackages_14 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-10
   llvmPackages_15 = throw "llvmPackages_15 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-12
   llvmPackages_16 = throw "llvmPackages_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   llvmPackages_17 = throw "llvmPackages_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  llvmPackages_18 = throw "llvmPackages_18 has been removed, as it is unmaintained and obsolete"; # Added 2026-11-20
   lnreader = warnAlias "'lnreader' has been renamed to 'pdf-cli'" pdf-cli; # Added 2026-03-18
   lockfileProgs = warnAlias "'lockfileProgs' has been renamed to 'lockfile-progs'" lockfile-progs; # Added 2026-02-08
   loco-cli = throw "'loco-cli' has been renamed to/replaced by 'loco'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18c15c6219e5..653bc741708b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3541,7 +3541,6 @@ with pkgs;
     (rec {
       llvmPackagesSet = recurseIntoAttrs (callPackages ../development/compilers/llvm { });
 
-      llvmPackages_18 = llvmPackagesSet."18";
       llvmPackages_19 = llvmPackagesSet."19";
       llvmPackages_20 = llvmPackagesSet."20";
       llvmPackages_21 = llvmPackagesSet."21";
@@ -3550,7 +3549,6 @@ with pkgs;
 
       mkLLVMPackages = llvmPackagesSet.mkPackage;
     })
-    llvmPackages_18
     llvmPackages_19
     llvmPackages_20
     llvmPackages_21
@@ -3559,11 +3557,6 @@ with pkgs;
     mkLLVMPackages
     ;
 
-  clang_18 = llvmPackages_18.clang;
-  lld_18 = llvmPackages_18.lld;
-  lldb_18 = llvmPackages_18.lldb;
-  llvm_18 = llvmPackages_18.llvm;
-
   clang_19 = llvmPackages_19.clang;
   lld_19 = llvmPackages_19.lld;
   lldb_19 = llvmPackages_19.lldb;
