From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] swiftPackages_ng.llvmPackages: init at 17.0.0
Date: Sun, 30 Aug 2026 03:42:26 +0000
Message-ID: <557896.patch.3c3b7f1cbfca@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/3c3b7f1cbfca77aff5cd8771e7375c91016c9159
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift requires using Apple’s fork of LLVM. The fork contains APIs that
have not been upstreamed into LLVM and may never be upstreamed. It also
contains changes required to support compling Swift. LLDB in particular
has been modified heavily to depend on Swift compiler internals.
---
 .../by-name/ll/llvmPackages/package.nix       | 86 +++++++++++++++++
 .../patches/clang/gnu-install-dirs.patch      | 95 +++++++++++++++++++
 .../llvm/backport-darwin-triple-parsing.patch | 19 ++++
 .../patches/llvm/module-cache.patch           | 35 +++++++
 .../compilers/swift_ng/sources-6.2.json       |  3 +
 pkgs/top-level/swift-packages.nix             |  6 +-
 6 files changed, 242 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/clang/gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/llvm/backport-darwin-triple-parsing.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/llvm/module-cache.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/package.nix
new file mode 100644
index 000000000000..5e5970f53190
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/package.nix
@@ -0,0 +1,86 @@
+# Swift needs to be built against the matching tag from the LLVM fork in the swiftlang repo.
+# Ideally, it would build against upstream LLVM, but it depends on APIs that have not been upstreamed.
+# For example: https://github.com/swiftlang/llvm-project/blob/901f89886dcd5d1eaf07c8504d58c90f37b0cfdf/clang/include/clang/AST/StableHash.h
+
+{
+  lib,
+  fetchFromGitHub,
+  generateSplicesForMkScope,
+  llvmPackages_19, # Needs to match the `llvmVersion` of the fork.
+  stdenv,
+  swift_release,
+  swift_sources,
+}:
+
+let
+  swiftLlvmVersion = "17.0.0"; # From https://github.com/swiftlang/swift/blob/swift-$swiftVersion-RELEASE/utils/build_swift/build_swift/defaults.py#L51
+  llvmVersion = "19.1.5"; # From https://github.com/swiftlang/llvm-project/blob/swift-$swiftVersion-RELEASE/cmake/Modules/LLVMVersion.cmake
+in
+
+(llvmPackages_19.override {
+  officialRelease.version = llvmVersion;
+
+  monorepoSrc = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "llvm-project";
+    tag = "swift-${swift_release}-RELEASE";
+    inherit (swift_sources.llvm-project) hash;
+  };
+
+  otherSplices = generateSplicesForMkScope [
+    "swiftPackages_ng"
+    "llvmPackages"
+  ];
+
+  patchesFn =
+    patches:
+    patches
+    // {
+      # Updated patch that also prevents Clang from trying to copy `clang-deps-launcher.py` to `${llvm}/bin`.
+      "clang/gnu-install-dirs.patch" = [ { path = ./patches; } ];
+      # Update backport of the Darwin triple changes for macOS 27.
+      "llvm/backport-darwin-triple-parsing.patch" = [ { path = ./patches; } ];
+    };
+}).overrideScope
+  (
+    final: prev: {
+      version = swiftLlvmVersion;
+      release_version = llvmVersion;
+
+      libclang =
+        let
+          clangWithLauncher = prev.libclang.overrideAttrs (old: {
+            postInstall = (old.postInstall or "") + ''
+              moveToOutput bin/clang-deps-launcher.py "$python"
+            '';
+          });
+        in
+        final.callPackage clangWithLauncher.override { inherit stdenv; };
+
+      libllvm =
+        let
+          # The Swift build system expects to link statically against LLVM. Trying to link to the `libLLVM` shared
+          # library causes `swift-frontend` to crash during the build on Linux.
+          staticLibllvm = final.callPackage prev.libllvm.override {
+            inherit stdenv;
+            enableSharedLibraries = false;
+          };
+        in
+        staticLibllvm.overrideAttrs (
+          old:
+          # Don’t apply the following changes when manpages are built,
+          # which nulls out these attrs and sets `doCheck` to false.
+          lib.optionalAttrs (old.pname != "llvm-manpages") {
+            patches = (old.patches or [ ]) ++ [
+              # Ensure the LLVM module cache is in a writable location during builds.
+              ./patches/llvm/module-cache.patch
+            ];
+            doCheck = false; # TODO: fix fork-specific tests that fail due to, e.g., not finding `libLLVM.dylib` during the test
+            # Swift relies on LLVM’s private `config.h` for feature checks (e.g., for `unistd.h`).
+            postInstall = (old.postInstall or "") + ''
+              cp include/llvm/Config/config.h "$dev/include/llvm/Config/config.h"
+            '';
+          }
+        );
+    }
+  )
diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/clang/gnu-install-dirs.patch b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/clang/gnu-install-dirs.patch
new file mode 100644
index 000000000000..56fe048df79d
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/clang/gnu-install-dirs.patch
@@ -0,0 +1,95 @@
+diff --git a/cmake/modules/AddClang.cmake b/cmake/modules/AddClang.cmake
+index 75b0080f6..c895b884c 100644
+--- a/cmake/modules/AddClang.cmake
++++ b/cmake/modules/AddClang.cmake
+@@ -119,8 +119,8 @@ macro(add_clang_library name)
+         install(TARGETS ${lib}
+           COMPONENT ${lib}
+           ${export_to_clangtargets}
+-          LIBRARY DESTINATION lib${LLVM_LIBDIR_SUFFIX}
+-          ARCHIVE DESTINATION lib${LLVM_LIBDIR_SUFFIX}
++          LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
++          ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}"
+           RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
+ 
+         if (NOT LLVM_ENABLE_IDE)
+diff --git a/lib/Headers/CMakeLists.txt b/lib/Headers/CMakeLists.txt
+index e6ae4e19e..5ef01aea2 100644
+--- a/lib/Headers/CMakeLists.txt
++++ b/lib/Headers/CMakeLists.txt
+@@ -337,6 +337,7 @@ set(llvm_libc_wrapper_files
+ 
+ include(GetClangResourceDir)
+ get_clang_resource_dir(output_dir PREFIX ${LLVM_LIBRARY_OUTPUT_INTDIR}/.. SUBDIR include)
++set(header_install_dir ${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}/clang/${CLANG_VERSION_MAJOR}/include)
+ set(out_files)
+ set(generated_files)
+ 
+diff --git a/tools/libclang/CMakeLists.txt b/tools/libclang/CMakeLists.txt
+index b5b6d2807..6b592d255 100644
+--- a/tools/libclang/CMakeLists.txt
++++ b/tools/libclang/CMakeLists.txt
+@@ -246,7 +246,7 @@ foreach(PythonVersion ${CLANG_PYTHON_BINDINGS_VERSIONS})
+           COMPONENT
+             libclang-python-bindings
+           DESTINATION
+-            "lib${LLVM_LIBDIR_SUFFIX}/python${PythonVersion}/site-packages")
++            "${CMAKE_INSTALL_LIBDIR}${LLVM_LIBDIR_SUFFIX}/python${PythonVersion}/site-packages")
+ endforeach()
+ if(NOT LLVM_ENABLE_IDE)
+   add_custom_target(libclang-python-bindings)
+diff --git a/tools/scan-build-py/CMakeLists.txt b/tools/scan-build-py/CMakeLists.txt
+index 3aca22c0b..3115353e3 100644
+--- a/tools/scan-build-py/CMakeLists.txt
++++ b/tools/scan-build-py/CMakeLists.txt
+@@ -88,7 +88,7 @@ foreach(lib ${LibScanbuild})
+                      DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/lib/libscanbuild/${lib})
+   list(APPEND Depends ${CMAKE_BINARY_DIR}/lib/libscanbuild/${lib})
+   install(FILES lib/libscanbuild/${lib}
+-          DESTINATION lib/libscanbuild
++          DESTINATION "${CMAKE_INSTALL_LIBDIR}/libscanbuild"
+           COMPONENT scan-build-py)
+ endforeach()
+ 
+@@ -106,7 +106,7 @@ foreach(resource ${LibScanbuildResources})
+                      DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/lib/libscanbuild/resources/${resource})
+   list(APPEND Depends ${CMAKE_BINARY_DIR}/lib/libscanbuild/resources/${resource})
+   install(FILES lib/libscanbuild/resources/${resource}
+-          DESTINATION lib/libscanbuild/resources
++          DESTINATION "${CMAKE_INSTALL_LIBDIR}/libscanbuild/resources"
+           COMPONENT scan-build-py)
+ endforeach()
+ 
+@@ -122,7 +122,7 @@ foreach(lib ${LibEar})
+                      DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/lib/libear/${lib})
+   list(APPEND Depends ${CMAKE_BINARY_DIR}/lib/libear/${lib})
+   install(FILES lib/libear/${lib}
+-          DESTINATION lib/libear
++          DESTINATION "${CMAKE_INSTALL_LIBDIR}/libear"
+           COMPONENT scan-build-py)
+ endforeach()
+ 
+diff --git a/clang/tools/clang-scan-deps/CMakeLists.txt b/clang/tools/clang-scan-deps/CMakeLists.txt
+index d0ab60b890..7cec331b68 100644
+--- a/tools/clang-scan-deps/CMakeLists.txt
++++ b/tools/clang-scan-deps/CMakeLists.txt
+@@ -36,17 +36,9 @@
+   ${CLANG_SCAN_DEPS_LIB_DEPS}
+   )
+ 
+-add_custom_command(OUTPUT ${LLVM_TOOLS_BINARY_DIR}/clang-deps-launcher.py
+-  DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/clang-deps-launcher.py
+-  COMMAND ${CMAKE_COMMAND} -E copy_if_different
+-          "${CMAKE_CURRENT_SOURCE_DIR}/clang-deps-launcher.py"
+-          "${LLVM_TOOLS_BINARY_DIR}/clang-deps-launcher.py"
+-  COMMENT "Copy clang-deps-launcher.py..."
+-  )
+-
+-add_custom_target(clang-deps-launcher ALL DEPENDS ${LLVM_TOOLS_BINARY_DIR}/clang-deps-launcher.py)
++add_custom_target(clang-deps-launcher ALL DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/clang-deps-launcher.py)
+ install(
+-  FILES ${LLVM_TOOLS_BINARY_DIR}/clang-deps-launcher.py
++  FILES ${CMAKE_CURRENT_SOURCE_DIR}/clang-deps-launcher.py
+   DESTINATION bin
+   PERMISSIONS OWNER_READ OWNER_WRITE OWNER_EXECUTE GROUP_READ GROUP_EXECUTE WORLD_READ WORLD_EXECUTE
+   COMPONENT clang-deps-launcher)
diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/llvm/backport-darwin-triple-parsing.patch b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/llvm/backport-darwin-triple-parsing.patch
new file mode 100644
index 000000000000..e8965369cc56
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/llvm/backport-darwin-triple-parsing.patch
@@ -0,0 +1,19 @@
+diff --git a/lib/TargetParser/Triple.cpp b/lib/TargetParser/Triple.cpp
+index 53922e7586..665e1e1d62 100644
+--- a/lib/TargetParser/Triple.cpp
++++ b/lib/TargetParser/Triple.cpp
+@@ -1398,9 +1398,12 @@
+     } else if (Version.getMajor() < 25) {
+       // darwin20-24 corresponds to macOS 11-15.
+       Version = VersionTuple(11 + Version.getMajor() - 20);
+-    } else {
+-      // darwin25 corresponds with macOS26+.
++    } else if ((Version.getMajor() == 25) || (Version.getMajor() == 26)) {
++      // darwin25-26 corresponds to macOS 26-27.
+       Version = VersionTuple(Version.getMajor() + 1);
++    } else {
++      // Starting with darwin27, it naturally corresponds to the same macOS
++      // version.
+     }
+     break;
+   case MacOSX:
diff --git a/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/llvm/module-cache.patch b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/llvm/module-cache.patch
new file mode 100644
index 000000000000..d140f1eb5587
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/ll/llvmPackages/patches/llvm/module-cache.patch
@@ -0,0 +1,35 @@
+The compiler fails if LLVM modules are enabled and it cannot write its module
+cache. This patch detects and rejects the fake, non-existant $HOME used in Nix
+builds.
+
+We could simply return false in `cache_directory`, but that completely disables
+module caching, and may unnecessarily slow down builds. Instead, let it use a
+a `module-cache` folder at the top of the build.
+
+diff --git a/lib/Support/Unix/Path.inc b/lib/Support/Unix/Path.inc
+index 660b3a6a3fe0..92fad8a72534 100644
+--- a/lib/Support/Unix/Path.inc
++++ b/lib/Support/Unix/Path.inc
+@@ -1431,6 +1431,9 @@ bool user_config_directory(SmallVectorImpl<char> &result) {
+   if (!home_directory(result)) {
+     return false;
+   }
++  if (std::equal(result.begin(), result.end(), "/homeless-shelter")) {
++    return false;
++  }
+   append(result, ".config");
+   return true;
+ }
+@@ -1452,6 +1455,12 @@ bool cache_directory(SmallVectorImpl<char> &result) {
+   if (!home_directory(result)) {
+     return false;
+   }
++  if (const char *NixBuildTop = getenv("NIX_BUILD_TOP")) {
++    result.clear();
++    result.append(NixBuildTop, NixBuildTop + strlen(NixBuildTop));
++    append(result, "module-cache");
++    return true;
++  }
+   append(result, ".cache");
+   return true;
+ }
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 2c63c0851048..5ba460c73672 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -1,2 +1,5 @@
 {
+  "llvm-project": {
+    "hash": "sha256-5Nb8rQmk6onrc4wKW/kT38FsYsWTqMBWtsHYZLA/0Po="
+  }
 }
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 889db69e582d..b19baadfd093 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -1,4 +1,6 @@
 let
+  autoCalledPackages = import ./by-name-overlay.nix ../development/compilers/swift_ng/by-name;
+
   swift_sources_6_2 = builtins.fromJSON (
     builtins.readFile ../development/compilers/swift_ng/sources-6.2.json
   );
@@ -17,8 +19,8 @@ makeScopeWithSplicing' {
   extra = self: {
     swift_sources = swift_sources_6_2;
   };
-  f = self: {
+  f = lib.extends autoCalledPackages (self: {
     stdenv = clangStdenv;
     swift_release = "6.2.4";
-  };
+  });
 }
