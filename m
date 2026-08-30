From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] swiftPackages_ng.swiftc: init stage 0 at 6.2.4
Date: Sun, 30 Aug 2026 03:42:31 +0000
Message-ID: <557896.patch.0dfc837eb437@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/0dfc837eb437c8271f9fc32948864359139b82b9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stage 0 Swift compiler is the legacy, C++-based compiler. Its
primary purpose is to build a Swift-based compiler that can be used to
build the stdlib and final Swift compiler. It’s buggy, but there are
patches to work around its limitations.
---
 .../swift_ng/by-name/sw/swiftc/package.nix    | 285 +++++
 ...dlib-flags-from-the-wrapped-compiler.patch | 196 ++++
 ...-and-C-stdlib-paths-in-ClangImporter.patch |  62 ++
 .../patches/0003-cmark-build-revamp.patch     |  58 ++
 .../patches/0004-sil-missing-headers.patch    |  29 +
 .../patches/0005-specify-liblto-path.patch    |  44 +
 .../0006-use-nixpkgs-libdispatch.patch        |  70 ++
 ...ind-the-separate-stdlib-and-framewor.patch |  49 +
 .../0008-revert-optimizer-changes.patch       | 981 ++++++++++++++++++
 ...09-siloptimizer-bootstrap-workaround.patch |  34 +
 .../compilers/swift_ng/sources-6.2.json       |   3 +
 pkgs/top-level/swift-packages.nix             |   5 +
 12 files changed, 1816 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0002-Use-Nixpkgs-C-and-C-stdlib-paths-in-ClangImporter.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0003-cmark-build-revamp.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0004-sil-missing-headers.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0005-specify-liblto-path.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0006-use-nixpkgs-libdispatch.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0008-revert-optimizer-changes.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0009-siloptimizer-bootstrap-workaround.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
new file mode 100644
index 000000000000..f5e04b7f479f
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/package.nix
@@ -0,0 +1,285 @@
+{
+  lib,
+  apple-sdk_14,
+  bootstrapStage,
+  buildSwiftPackages,
+  cmake,
+  darwin,
+  fetchFromGitHub,
+  fetchpatch2,
+  libedit,
+  libffi,
+  libuuid,
+  libxml2,
+  llvmPackages,
+  llvm_libtool,
+  ninja,
+  perl,
+  python3,
+  replaceVars,
+  stdenv,
+  swift-cmark,
+  swift-corelibs-libdispatch,
+  xcbuild,
+  xz,
+  zlib,
+  zstd,
+  swift_release,
+  swift_sources,
+  # This matches _SWIFT_DEFAULT_COMPONENTS, with specific components disabled.
+  swiftComponents ? [
+    "autolink-driver"
+    #    "clang-builtin-headers"
+    #    "clang-resource-dir-symlink"
+    "compiler"
+    "compiler-swift-syntax-lib"
+    #    "dev"
+    "editor-integration"
+    #    "llvm-toolchain-dev-tools"
+    "license"
+    "sdk-overlay"
+    (if stdenv.hostPlatform.isDarwin then "sourcekit-xpc-service" else "sourcekit-inproc")
+    #    "stdlib-experimental"
+    "swift-syntax-lib"
+    #    "testsuite-tools"
+    "toolchain-dev-tools"
+    "toolchain-tools"
+    #    "tools"
+    "back-deployment"
+    "sdk-overlay"
+    "static-mirror-lib"
+    "stdlib"
+    "swift-remote-mirror"
+    "swift-remote-mirror-headers"
+  ],
+}:
+
+let
+  build-sdk = apple-sdk_14;
+
+  swift = buildSwiftPackages.swift;
+
+  inherit (llvmPackages)
+    clang
+    clang-unwrapped
+    llvm
+
+    libclang
+    libllvm
+    ;
+
+  inherit (darwin) sigtool;
+
+  dylibExt = stdenv.hostPlatform.extensions.sharedLibrary;
+
+  swiftComponents' = swiftComponents;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swiftc" + lib.optionalString (bootstrapStage == 0) "-cxx_bootstrap";
+  version = swift_release;
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift";
+    tag = "swift-${swift_release}-RELEASE";
+    inherit (swift_sources.swift) hash;
+  };
+
+  patches = [
+    # ClangImporter needs help finding the location of libc and libc++ (and using it).
+    ./patches/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
+    ./patches/0002-Use-Nixpkgs-C-and-C-stdlib-paths-in-ClangImporter.patch
+    # Backport linking against an external swift-cmark.
+    # From https://github.com/swiftlang/swift/pull/70791.
+    ./patches/0003-cmark-build-revamp.patch
+    # Fix compilation errors when building the SIL module during bootstrap.
+    # error: field has incomplete type 'clang::DeclContext::all_lookups_iterator'
+    # error: field has incomplete type 'clang::DeclContext::ddiag_iterator'
+    ./patches/0004-sil-missing-headers.patch
+    # Use libLTO.dylib from the LLVM built for Swift
+    (replaceVars ./patches/0005-specify-liblto-path.patch {
+      libllvm_path = lib.getLib libllvm;
+    })
+    # Use libdispatch from nixpkgs instead of building it in-tree
+    ./patches/0006-use-nixpkgs-libdispatch.patch
+    # The Swift JIT needs help finding dylibs when they are linked into the toolchain at `$out/lib`.
+    (replaceVars ./patches/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch {
+      swiftPlatform = stdenv.hostPlatform.swift.platform;
+    })
+    # Fix missing <cstdint> when building against libstdc++ 15
+    (fetchpatch2 {
+      url = "https://github.com/swiftlang/swift/commit/a5c727125e952839c373fe47e9f9e359db3d4d38.patch?full_index=1";
+      hash = "sha256-OoTcPyqTzAhkxaRAMeu+hab3yoIDRPq6YzK5hrLk4Jg=";
+    })
+    # Fix missing null-terminator on Linux, which results in a crash in `swift repl`.
+    (fetchpatch2 {
+      url = "https://github.com/swiftlang/swift/commit/cfbe70db5d1e65bed2388f97ee52f65719c812b3.patch?full_index=1";
+      hash = "sha256-XxdP3Qs2YfT20d5E216cOQy+fUgYQpwMDWSyl77NQHw=";
+    })
+    # Revert optimizer changes that cause the C++-based bootstrap compiler to be unable to compile functions with
+    # infinite loops that return from the loop. This doesn’t affect the later stages, so it’s applied conditionally.
+    # https://github.com/swiftlang/swift/pull/79186
+    ./patches/0008-revert-optimizer-changes.patch
+    # Work around a compiler crash by partially reverting https://github.com/swiftlang/swift/pull/80920.
+    ./patches/0009-siloptimizer-bootstrap-workaround.patch
+  ];
+
+  postPatch = ''
+    # Swift doesn’t really _need_ LLVM’s build folder. It only needs to find a built LLVM, which we can provide.
+    substituteInPlace cmake/modules/SwiftSharedCMakeConfig.cmake \
+      --replace-fail "precondition_translate_flag(LLVM_BUILD_LIBRARY_DIR LLVM_LIBRARY_DIR)" ""
+
+    # Fix the path to LLVM’s CMake modules.
+    substituteInPlace lib/Basic/CMakeLists.txt \
+      --replace-fail \''${LLVM_MAIN_SRC_DIR}/cmake/modules ${lib.escapeShellArg (lib.getDev libllvm)}/lib/cmake/llvm
+
+    # Find `features.json` in Clang’s $out not LLVM’s.
+    substituteInPlace lib/Option/CMakeLists.txt \
+      --replace-fail \''${LLVM_BINARY_DIR} ${lib.escapeShellArg (lib.getBin clang-unwrapped)}
+
+    # Make sure Swift can find Clang’s resource dir during the build.
+    substituteInPlace stdlib/public/SwiftShims/swift/shims/CMakeLists.txt \
+      --replace-fail \
+        'set(clang_headers_location "''${LLVM_LIBRARY_OUTPUT_INTDIR}/clang/''${CLANG_VERSION${lib.optionalString (lib.versionAtLeast finalAttrs.version "6.0") "_MAJOR"}}")' \
+        'set(clang_headers_location "${lib.getBin clang}/resource-root")'
+
+    # Use absolute path references for `dlopen`.
+    substituteInPlace stdlib/public/RuntimeModule/Compression.swift \
+      --replace-fail liblzma${dylibExt} ${lib.escapeShellArg (lib.getLib xz)}/lib/liblzma${dylibExt} \
+      --replace-fail libz${dylibExt} ${lib.escapeShellArg (lib.getLib zlib)}/lib/libz${dylibExt} \
+      --replace-fail libzstd${dylibExt} ${lib.escapeShellArg (lib.getLib zstd)}/lib/libzstd${dylibExt}
+
+    # Make sure Swift uses the external macro plugin server built with the compiler.
+    substituteInPlace lib/Driver/DarwinToolChains.cpp \
+      --replace-fail 'basePath, "usr", "bin", "swift-plugin-server"' "\"$out/bin/swift-plugin-server\""
+
+    # Only build the runtime for aarch64-darwin. Universal builds aren’t really supported in nixpkgs,
+    # and the dylibs in the SDK aren’t built as universal. Use `grep` to assert the change was made.
+    sed -i cmake/modules/SwiftConfigureSDK.cmake \
+      -e 's/^\( *\)remove_sdk_unsupported_archs(.*$/\1set(SWIFT_SDK_''${prefix}_ARCHITECTURES "arm64")/'
+    grep -q 'set(SWIFT_SDK_''${prefix}_ARCHITECTURES "arm64")' cmake/modules/SwiftConfigureSDK.cmake
+  '';
+
+  dontFixCmake = true;
+
+  cmakeFlags = [
+    # The bootstrap is managed via Nix instead of upstream’s bootstrap-specific bootstrapping modes.
+    (lib.cmakeFeature "BOOTSTRAPPING_MODE" "HOSTTOOLS")
+    (lib.cmakeOptionType "list" "SWIFT_INSTALL_COMPONENTS" (lib.concatStringsSep ";" swiftComponents'))
+    # Needs to be disabled in stage 0 to enable the C++ bootstrap.
+    (lib.cmakeBool "SWIFT_ENABLE_SWIFT_IN_SWIFT" (bootstrapStage > 0))
+    # Swift installs its dylibs to `$lib/lib/swift/host` instead of `$lib/lib`.
+    (lib.cmakeFeature "CMAKE_INSTALL_NAME_DIR" "${placeholder "out"}/lib/swift/host")
+    # Make Swift use Clang from nixpkgs instead of building its own.
+    (lib.cmakeBool "SWIFT_PREBUILT_CLANG" true)
+    (lib.cmakeFeature "SWIFT_NATIVE_CLANG_TOOLS_PATH" "${lib.getBin clang}/bin")
+    (lib.cmakeFeature "SWIFT_NATIVE_LLVM_TOOLS_PATH" "${lib.getBin llvm}/bin")
+    # Swift expects to find these relative to `$src`, but it only actually needs their final build products.
+    # Instead of being built in the Swift derivation, they’re built separately. This tells CMake how to find them.
+    (lib.cmakeFeature "Clang_DIR" "${lib.getDev libclang}/lib/cmake/clang")
+    (lib.cmakeFeature "LLVM_DIR" "${lib.getDev libllvm}/lib/cmake/llvm")
+    (lib.cmakeFeature "cmark-gfm_DIR" "${swift-cmark.out}/lib/cmake")
+    # Swift defaults to 10.13, which is too old. Set the deployment target to the minimum supported in nixpkgs.
+    (lib.cmakeFeature "SWIFT_DARWIN_DEPLOYMENT_VERSION_OSX" stdenv.hostPlatform.darwinMinVersion)
+    (lib.cmakeFeature "SWIFT_HOST_TRIPLE" stdenv.hostPlatform.swift.triple)
+    # Tests should only be built when building a regular compiler. The bootstrap compiler is not functional enough.
+    (lib.cmakeBool "SWIFT_INCLUDE_TESTS" false)
+  ];
+
+  env = {
+    # Swift uses `<arch>-apple.macosx` triples instead of `<arch>-apple-darwin`, which causes tons of warnings.
+    NIX_CC_WRAPPER_SUPPRESS_TARGET_WARNING = true;
+    NIX_CFLAGS_COMPILE = toString (
+      # Swift compiles some of its stdlib for older deployment targets without using availability checks.
+      [ "-Wno-error=unguarded-availability" ]
+    );
+  };
+
+  preConfigure =
+    # Swift 6.2 needs to weakly link against `swift_coroFrameAlloc`, which is only in the 26.0 SDK.
+    # Unfortunately, the 26.0 SDK uses unguarded macros, so the C++ bootstrap compiler has to use the 14.4 SDK.
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      if [ $NIX_APPLE_SDK_VERSION -lt 260000 ]; then
+        NIX_LDFLAGS+=" -undefined dynamic_lookup"
+      fi
+    '';
+
+  postConfigure =
+    # Make sure `swift` can locate the C and C++ standard library relative to `swift` binary in `bin`.
+    ''
+      ln -s ${lib.escapeShellArg (lib.getExe' clang "clang")} bin/clang
+    '';
+
+  strictDeps = true;
+
+  ninjaFlags = swiftComponents';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    perl # For pod2man
+    python3
+    swift
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    llvm_libtool
+    sigtool
+    xcbuild
+  ];
+
+  buildInputs = [
+    libedit
+    libffi
+    libllvm
+    libxml2
+    swift-cmark.out
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ build-sdk ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libuuid
+    swift-corelibs-libdispatch
+  ];
+
+  postInstall =
+    # Swift 6 installs private Swift Syntax dylibs to $lib/lib/swift/host/compiler, which `CMAKE_INSTALL_NAME_DIR`
+    # mangles to the wrong paths.
+    # Fix up the install names of all the dylibs generated by the build process. fixupDarwinDylibNames doesn’t work.
+    ''
+      while IFS= read -d "" dylib; do
+        dylib_name=$(basename "$dylib")
+        echo "$dylib: fixing dylib"
+        install_name_tool "$dylib" -id "$dylib"
+      done < <(find "''${!outputLib}/lib/swift/host/compiler" -name '*.dylib' -print0)
+      readarray -t -d "" args < <(
+        find "''${!outputLib}/lib/swift/host/compiler" -name '*.dylib' \
+          -printf "-change\0''${!outputLib}/lib/swift/host/%f\0%p\0"
+      )
+      while IFS= read -d "" exe; do
+        if [[ "$exe" != *.a ]] && LC_ALL=C isMachO "$exe"; then
+          res=$(install_name_tool "$exe" "''${args[@]}" 2>&1)
+          if [[ "$res" =~ invalidate ]]; then codesign -s - -f "$exe"; fi
+        fi
+      done < <(find "$out" -type f -print0)
+    '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Swift Programming Language";
+    homepage = "https://github.com/swiftlang/swift";
+    mainProgram = "swiftc";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
new file mode 100644
index 000000000000..7f8aacde44a1
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0001-Read-C-and-C-stdlib-flags-from-the-wrapped-compiler.patch
@@ -0,0 +1,196 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 4 Jan 2026 14:37:05 -0500
+Subject: [PATCH 01/10] Read C and C++ stdlib flags from the wrapped compiler
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+On most platforms supported by Nixpkgs, the C and C++ standard libraries
+are located separately and are not part of the sysroot, but Swift’s
+ClangImporter assumes they are part of the sysroot by default.
+
+While it is possible to create a sysroot for use with Swift, this has
+negative affects on every package that wants to use Swift and compile
+C++ code. The C++ library must be removed from the standard platform
+configuration, which makes adding Swift as a dependency too disruptive.
+---
+ include/swift/ClangImporter/ClangImporter.h |  3 +-
+ lib/ClangImporter/ClangImporter.cpp         |  8 ++++
+ lib/ClangImporter/ClangIncludePaths.cpp     | 18 ++++++--
+ lib/ClangImporter/ClangIncludePaths.h       | 51 +++++++++++++++++++++
+ lib/Frontend/CompilerInvocation.cpp         |  2 +-
+ 5 files changed, 76 insertions(+), 6 deletions(-)
+
+diff --git a/include/swift/ClangImporter/ClangImporter.h b/include/swift/ClangImporter/ClangImporter.h
+index 274c659d54c..d478fbbccec 100644
+--- a/include/swift/ClangImporter/ClangImporter.h
++++ b/include/swift/ClangImporter/ClangImporter.h
+@@ -231,7 +231,8 @@ public:
+   static llvm::opt::InputArgList
+   createClangArgs(const ClangImporterOptions &ClangImporterOpts,
+                   const SearchPathOptions &SearchPathOpts,
+-                  clang::driver::Driver &clangDriver);
++                  clang::driver::Driver &clangDriver,
++                  bool enableCXXInterop);
+ 
+   ClangImporter(const ClangImporter &) = delete;
+   ClangImporter(ClangImporter &&) = delete;
+diff --git a/lib/ClangImporter/ClangImporter.cpp b/lib/ClangImporter/ClangImporter.cpp
+index 47361b38a0f..1b50ea3ab44 100644
+--- a/lib/ClangImporter/ClangImporter.cpp
++++ b/lib/ClangImporter/ClangImporter.cpp
+@@ -564,7 +564,15 @@ void importer::getNormalInvocationArguments(
+     });
+   }
+ 
++  // Ensure libc is available. The C standard library is separate from the sysroot
++  // on most platforms in Nixpkgs. (Darwin is a prominent exception.)
++  addFlagsFromNixCC(invocationArgStrs, "libc-cflags");
++  
+   if (LangOpts.EnableCXXInterop) {
++    // Ensure the libc++ headers are available. The C++ standard library is separate
++    // from the sysroot on most platforms in Nixpkgs.
++    addFlagsFromNixCC(invocationArgStrs, "libcxx-cxxflags");
++
+     if (auto path = getCxxShimModuleMapPath(searchPathOpts, LangOpts, triple)) {
+       invocationArgStrs.push_back((Twine("-fmodule-map-file=") + *path).str());
+     }
+diff --git a/lib/ClangImporter/ClangIncludePaths.cpp b/lib/ClangImporter/ClangIncludePaths.cpp
+index 948b99876f0..b46ec2980f0 100644
+--- a/lib/ClangImporter/ClangIncludePaths.cpp
++++ b/lib/ClangImporter/ClangIncludePaths.cpp
+@@ -178,12 +178,22 @@ static std::optional<Path> findFirstIncludeDir(
+ llvm::opt::InputArgList
+ ClangImporter::createClangArgs(const ClangImporterOptions &ClangImporterOpts,
+                                const SearchPathOptions &SearchPathOpts,
+-                               clang::driver::Driver &clangDriver) {
++                               clang::driver::Driver &clangDriver,
++                               bool enableCXXInterop) {
+   // Flags passed to Swift with `-Xcc` might affect include paths.
+   std::vector<const char *> clangArgs;
+   for (const auto &each : ClangImporterOpts.ExtraArgs) {
+     clangArgs.push_back(each.c_str());
+   }
++
++  // Ensure libc is available. The C standard library is separate from the sysroot
++  // on most platforms in Nixpkgs. (Darwin is a prominent exception.)
++  addFlagsFromNixCC(clangArgs, "libc-cflags");
++  
++  if (enableCXXInterop) {
++    addFlagsFromNixCC(clangArgs, "libcxx-cxxflags");
++  }
++
+   llvm::opt::InputArgList clangDriverArgs =
+       parseClangDriverArgs(clangDriver, clangArgs);
+   // If an SDK path was explicitly passed to Swift, make sure to pass it to
+@@ -207,7 +217,7 @@ getLibcFileMapping(const ASTContext &ctx, StringRef modulemapFileName,
+   auto [clangDriver, clangDiagEngine] = ClangImporter::createClangDriver(
+       ctx.LangOpts, ctx.ClangImporterOpts, vfs);
+   auto clangDriverArgs = ClangImporter::createClangArgs(
+-      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver);
++      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver, ctx.LangOpts.EnableCXXInterop);
+ 
+   llvm::opt::ArgStringList includeArgStrings;
+   const auto &clangToolchain =
+@@ -286,7 +296,7 @@ static void getLibStdCxxFileMapping(
+   auto [clangDriver, clangDiagEngine] = ClangImporter::createClangDriver(
+       ctx.LangOpts, ctx.ClangImporterOpts, vfs);
+   auto clangDriverArgs = ClangImporter::createClangArgs(
+-      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver);
++      ctx.ClangImporterOpts, ctx.SearchPathOpts, clangDriver, ctx.LangOpts.EnableCXXInterop);
+ 
+   llvm::opt::ArgStringList stdlibArgStrings;
+   const auto &clangToolchain =
+@@ -467,7 +477,7 @@ void GetWindowsFileMappings(
+   auto [Driver, clangDiagEngine] = ClangImporter::createClangDriver(
+       Context.LangOpts, Context.ClangImporterOpts, driverVFS);
+   const llvm::opt::InputArgList Args = ClangImporter::createClangArgs(
+-      Context.ClangImporterOpts, Context.SearchPathOpts, Driver);
++      Context.ClangImporterOpts, Context.SearchPathOpts, Driver, Context.LangOpts.EnableCXXInterop);
+   const clang::driver::ToolChain &ToolChain = Driver.getToolChain(Args, Triple);
+   llvm::vfs::FileSystem &VFS = ToolChain.getVFS();
+ 
+diff --git a/lib/ClangImporter/ClangIncludePaths.h b/lib/ClangImporter/ClangIncludePaths.h
+index 7f08397fa7d..69be98357d9 100644
+--- a/lib/ClangImporter/ClangIncludePaths.h
++++ b/lib/ClangImporter/ClangIncludePaths.h
+@@ -14,6 +14,8 @@
+ #define SWIFT_CLANG_INCLUDE_PATHS_H
+ 
+ #include "swift/AST/ASTContext.h"
++#include "llvm/ADT/StringRef.h"
++#include "llvm/Support/CommandLine.h"
+ 
+ namespace swift {
+ 
+@@ -23,4 +25,53 @@ getCxxShimModuleMapPath(SearchPathOptions &opts, const LangOptions &langOpts,
+ 
+ } // namespace swift
+ 
++template<typename T>
++void addFlagsFromNixCC(std::vector<T> &invocationArgStrs, const char* flagFile) {
++  auto swiftPath = llvm::sys::fs::getMainExecutable(nullptr, nullptr);
++
++  if (swiftPath != "") {
++    llvm::BumpPtrAllocator allocator;
++    llvm::StringSaver saver(allocator);
++    
++    // Read `flagFile` from Clang’s `nix-support` folder by finding it relative to the store
++    // location of `clang`, which is expected to be adjacent to Swift in `$out/bin`.
++    llvm::SmallString<256> clangPath = llvm::StringRef(swiftPath);
++    llvm::sys::path::remove_filename(clangPath);
++    llvm::sys::path::append(clangPath, "clang");
++    
++    llvm::SmallString<256> path;
++   
++    // This shouldn’t happen, but if `real_path` fails to resolve `clang`, give up.
++    if (llvm::sys::fs::real_path(clangPath, path, /*expand_tilde*/ true)) { return; }
++
++    llvm::sys::path::remove_filename(path);
++    llvm::sys::path::remove_filename(path);
++    llvm::sys::path::append(path, "nix-support", flagFile);
++
++    // Treat `flagFile` as a response file for Clang. Because Clang expects response
++    // files to be expanded already at this point, it has to be expanded manually.
++    if (auto buffer = llvm::vfs::getRealFileSystem()->getBufferForFile(path)) {
++      auto contents = (*buffer)->getMemBufferRef().getBuffer();
++      llvm::SmallVector<const char*> args;
++#if _WIN32
++      llvm::cl::TokenizeWindowsCommandLineNoCopy(contents, saver, args);
++#else
++      llvm::cl::TokenizeGNUCommandLine(contents, saver, args);
++#endif
++      for (auto arg : args) {
++        auto arg_str = [&arg = arg]() constexpr {
++          if constexpr (std::is_same<T, const char *>::value) {
++            // This leaks, but there doesn’t seem to be a better way.
++            auto len = std::strlen(arg) + 1;
++            return std::strncpy(new char[len], arg, len);
++          } else {
++            return arg;
++          }
++        }();
++        invocationArgStrs.push_back(arg_str);
++      }
++    }
++  }
++}
++
+ #endif // SWIFT_CLANG_INCLUDE_PATHS_H
+diff --git a/lib/Frontend/CompilerInvocation.cpp b/lib/Frontend/CompilerInvocation.cpp
+index ed413f2be91..f866b49ba3a 100644
+--- a/lib/Frontend/CompilerInvocation.cpp
++++ b/lib/Frontend/CompilerInvocation.cpp
+@@ -401,7 +401,7 @@ void CompilerInvocation::computeCXXStdlibOptions() {
+     auto [clangDriver, clangDiagEngine] =
+         ClangImporter::createClangDriver(LangOpts, ClangImporterOpts);
+     auto clangDriverArgs = ClangImporter::createClangArgs(
+-        ClangImporterOpts, SearchPathOpts, clangDriver);
++        ClangImporterOpts, SearchPathOpts, clangDriver, LangOpts.EnableCXXInterop);
+     auto &clangToolchain =
+         clangDriver.getToolChain(clangDriverArgs, LangOpts.Target);
+     auto cxxStdlibKind = clangToolchain.GetCXXStdlibType(clangDriverArgs);
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0002-Use-Nixpkgs-C-and-C-stdlib-paths-in-ClangImporter.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0002-Use-Nixpkgs-C-and-C-stdlib-paths-in-ClangImporter.patch
new file mode 100644
index 000000000000..65f9552f0a0f
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0002-Use-Nixpkgs-C-and-C-stdlib-paths-in-ClangImporter.patch
@@ -0,0 +1,62 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 4 Jan 2026 14:37:05 -0500
+Subject: [PATCH 02/10] Use Nixpkgs C and C++ stdlib paths in ClangImporter
+
+This code injects an LLVM modulemap for glibc and libstdc++ by
+overriding specific VFS paths. In order to do that, it needs to know the
+actual locations of glibc and libstdc++, but it only searches `-sysroot`
+and fails. Here we patch it to also consider `-idirafter` and `-isystem`
+as added by cc-wrapper.
+---
+ lib/ClangImporter/ClangIncludePaths.cpp | 13 +++++++++++--
+ 1 file changed, 11 insertions(+), 2 deletions(-)
+
+diff --git a/lib/ClangImporter/ClangIncludePaths.cpp b/lib/ClangImporter/ClangIncludePaths.cpp
+index b46ec2980f0..9099b3066ab 100644
+--- a/lib/ClangImporter/ClangIncludePaths.cpp
++++ b/lib/ClangImporter/ClangIncludePaths.cpp
+@@ -144,6 +144,7 @@ ClangImporter::createClangDriver(
+ /// \return a path without dots (`../`, './').
+ static std::optional<Path> findFirstIncludeDir(
+     const llvm::opt::InputArgList &args,
++    const llvm::opt::ArgList &DriverArgs,
+     const ArrayRef<const char *> expectedFileNames,
+     const llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem> &vfs) {
+   // C++ stdlib paths are added as `-internal-isystem`.
+@@ -153,6 +154,14 @@ static std::optional<Path> findFirstIncludeDir(
+   llvm::append_range(includeDirs,
+                      args.getAllArgValues(
+                          clang::driver::options::OPT_internal_externc_isystem));
++  // Nix adds the C stdlib include path using `-idirafter`.
++  llvm::append_range(includeDirs,
++                     DriverArgs.getAllArgValues(
++                         clang::driver::options::OPT_idirafter));
++  // Nix adds the C++ stdlib include path using `-cxx-isystem`.
++  llvm::append_range(includeDirs,
++                     DriverArgs.getAllArgValues(
++                         clang::driver::options::OPT_cxx_isystem));
+ 
+   for (const auto &includeDir : includeDirs) {
+     Path dir(includeDir);
+@@ -231,7 +240,7 @@ getLibcFileMapping(const ASTContext &ctx, StringRef modulemapFileName,
+   // modulemap are present.
+   Path libcDir;
+   if (auto dir = findFirstIncludeDir(
+-          parsedIncludeArgs, {"inttypes.h", "unistd.h", "stdint.h"}, vfs)) {
++          parsedIncludeArgs, clangDriverArgs, {"inttypes.h", "unistd.h", "stdint.h"}, vfs)) {
+     libcDir = dir.value();
+   } else {
+     if (!suppressDiagnostic)
+@@ -312,7 +321,7 @@ static void getLibStdCxxFileMapping(
+     return;
+ 
+   Path cxxStdlibDir;
+-  if (auto dir = findFirstIncludeDir(parsedStdlibArgs,
++  if (auto dir = findFirstIncludeDir(parsedStdlibArgs, clangDriverArgs,
+                                      {"cstdlib", "string", "vector"}, vfs)) {
+     cxxStdlibDir = dir.value();
+   } else {
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0003-cmark-build-revamp.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0003-cmark-build-revamp.patch
new file mode 100644
index 000000000000..2d43885b8bdb
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0003-cmark-build-revamp.patch
@@ -0,0 +1,58 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 4 Jan 2026 14:38:01 -0500
+Subject: [PATCH 03/10] cmark-build-revamp
+
+---
+ cmake/modules/SwiftSharedCMakeConfig.cmake | 28 ----------------------
+ 1 file changed, 28 deletions(-)
+
+diff --git a/cmake/modules/SwiftSharedCMakeConfig.cmake b/cmake/modules/SwiftSharedCMakeConfig.cmake
+index ff552d65a90..3bbd6a13262 100644
+--- a/cmake/modules/SwiftSharedCMakeConfig.cmake
++++ b/cmake/modules/SwiftSharedCMakeConfig.cmake
+@@ -198,33 +198,6 @@ macro(swift_common_standalone_build_config_clang product)
+   include_directories(${CLANG_INCLUDE_DIRS})
+ endmacro()
+ 
+-macro(swift_common_standalone_build_config_cmark product)
+-  set(${product}_PATH_TO_CMARK_SOURCE "${${product}_PATH_TO_CMARK_SOURCE}"
+-    CACHE PATH "Path to CMark source code.")
+-  set(${product}_PATH_TO_CMARK_BUILD "${${product}_PATH_TO_CMARK_BUILD}"
+-    CACHE PATH "Path to the directory where CMark was built.")
+-  set(${product}_CMARK_LIBRARY_DIR "${${product}_CMARK_LIBRARY_DIR}" CACHE PATH
+-    "Path to the directory where CMark was installed.")
+-  get_filename_component(PATH_TO_CMARK_BUILD "${${product}_PATH_TO_CMARK_BUILD}"
+-    ABSOLUTE)
+-  get_filename_component(CMARK_MAIN_SRC_DIR "${${product}_PATH_TO_CMARK_SOURCE}"
+-    ABSOLUTE)
+-  get_filename_component(CMARK_LIBRARY_DIR "${${product}_CMARK_LIBRARY_DIR}"
+-    ABSOLUTE)
+-
+-  set(CMARK_MAIN_INCLUDE_DIR "${CMARK_MAIN_SRC_DIR}/src/include")
+-  set(CMARK_BUILD_INCLUDE_DIR "${PATH_TO_CMARK_BUILD}/src")
+-
+-  file(TO_CMAKE_PATH "${CMARK_MAIN_INCLUDE_DIR}" CMARK_MAIN_INCLUDE_DIR)
+-  file(TO_CMAKE_PATH "${CMARK_BUILD_INCLUDE_DIR}" CMARK_BUILD_INCLUDE_DIR)
+-
+-  include_directories("${CMARK_MAIN_INCLUDE_DIR}"
+-                      "${CMARK_BUILD_INCLUDE_DIR}")
+-
+-  include(${PATH_TO_CMARK_BUILD}/src/cmarkTargets.cmake)
+-  add_definitions(-DCMARK_STATIC_DEFINE)
+-endmacro()
+-
+ # Common cmake project config for standalone builds.
+ #
+ # Parameters:
+@@ -235,7 +208,6 @@ macro(swift_common_standalone_build_config product)
+   swift_common_standalone_build_config_llvm(${product})
+   if(SWIFT_INCLUDE_TOOLS)
+     swift_common_standalone_build_config_clang(${product})
+-    swift_common_standalone_build_config_cmark(${product})
+   endif()
+ 
+   # Enable groups for IDE generators (Xcode and MSVC).
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0004-sil-missing-headers.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0004-sil-missing-headers.patch
new file mode 100644
index 000000000000..12e9e1df17a9
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0004-sil-missing-headers.patch
@@ -0,0 +1,29 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 4 Jan 2026 14:46:08 -0500
+Subject: [PATCH 04/10] sil-missing-headers
+
+Fix compilation errors when building the SIL module during bootstrap.
+
+    error: field has incomplete type 'clang::DeclContext::all_lookups_iterator'
+    error: field has incomplete type 'clang::DeclContext::ddiag_iterator'
+---
+ include/swift/AST/ASTBridging.h | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/include/swift/AST/ASTBridging.h b/include/swift/AST/ASTBridging.h
+index 115d6849866..deeb500e3b3 100644
+--- a/include/swift/AST/ASTBridging.h
++++ b/include/swift/AST/ASTBridging.h
+@@ -24,6 +24,8 @@
+ #ifdef USED_IN_CPP_SOURCE
+ #include "swift/AST/Attr.h"
+ #include "swift/AST/Decl.h"
++#include "clang/AST/DeclLookups.h"
++#include "clang/AST/DependentDiagnostic.h"
+ #endif
+ 
+ SWIFT_BEGIN_NULLABILITY_ANNOTATIONS
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0005-specify-liblto-path.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0005-specify-liblto-path.patch
new file mode 100644
index 000000000000..fab4599628c1
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0005-specify-liblto-path.patch
@@ -0,0 +1,44 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 4 Jan 2026 14:47:06 -0500
+Subject: [PATCH 05/10] specify-liblto-path
+
+---
+ cmake/modules/UnixCompileRules.cmake | 2 +-
+ lib/Driver/DarwinToolChains.cpp      | 7 ++-----
+ 2 files changed, 3 insertions(+), 6 deletions(-)
+
+diff --git a/cmake/modules/UnixCompileRules.cmake b/cmake/modules/UnixCompileRules.cmake
+index 06a597b5ebb..e9086801408 100644
+--- a/cmake/modules/UnixCompileRules.cmake
++++ b/cmake/modules/UnixCompileRules.cmake
+@@ -18,7 +18,7 @@ set(CMAKE_CXX_ARCHIVE_FINISH "")
+ # just-built bitcode format. So let's instead ask ar/ranlib/libtool to use the
+ # just-built libLTO.dylib from the toolchain that we're using to build.
+ if(APPLE AND SWIFT_NATIVE_CLANG_TOOLS_PATH)
+-  set(liblto_path "${SWIFT_NATIVE_CLANG_TOOLS_PATH}/../lib/libLTO.dylib")
++  set(liblto_path "@libllvm_path@/lib/libLTO.dylib")
+ 
+   set(CMAKE_C_ARCHIVE_CREATE "${CMAKE_COMMAND} -E env LIBLTO_PATH=${liblto_path} <CMAKE_AR> crs <TARGET> <LINK_FLAGS> <OBJECTS>")
+   set(CMAKE_C_ARCHIVE_APPEND "${CMAKE_COMMAND} -E env LIBLTO_PATH=${liblto_path} <CMAKE_AR> qs <TARGET> <LINK_FLAGS> <OBJECTS>")
+diff --git a/lib/Driver/DarwinToolChains.cpp b/lib/Driver/DarwinToolChains.cpp
+index 7d4d7d61071..832c2dffde3 100644
+--- a/lib/Driver/DarwinToolChains.cpp
++++ b/lib/Driver/DarwinToolChains.cpp
+@@ -270,11 +270,8 @@ void toolchains::Darwin::addLTOLibArgs(ArgStringList &Arguments,
+     Arguments.push_back("-lto_library");
+     Arguments.push_back(context.Args.MakeArgString(context.OI.LibLTOPath));
+   } else {
+-    // Check for relative libLTO.dylib. This would be the expected behavior in an
+-    // Xcode toolchain.
+-    StringRef P = llvm::sys::path::parent_path(getDriver().getSwiftProgramPath());
+-    llvm::SmallString<128> LibLTOPath(P);
+-    llvm::sys::path::remove_filename(LibLTOPath); // Remove '/bin'
++    // Use the LTO dylib from the LLVM built for Swift.
++    llvm::SmallString<128> LibLTOPath("@libllvm_path@");
+     llvm::sys::path::append(LibLTOPath, "lib");
+     llvm::sys::path::append(LibLTOPath, "libLTO.dylib");
+     if (llvm::sys::fs::exists(LibLTOPath)) {
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0006-use-nixpkgs-libdispatch.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0006-use-nixpkgs-libdispatch.patch
new file mode 100644
index 000000000000..60712b733a5d
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0006-use-nixpkgs-libdispatch.patch
@@ -0,0 +1,70 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 13 Feb 2026 20:51:47 -0500
+Subject: [PATCH 06/10] use-nixpkgs-libdispatch
+
+---
+ CMakeLists.txt                           | 10 ++--------
+ stdlib/cmake/modules/StdlibOptions.cmake |  3 ---
+ stdlib/public/Concurrency/CMakeLists.txt |  3 ---
+ 3 files changed, 2 insertions(+), 14 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e4cbfb844e0..c6ea0234823 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -853,12 +853,6 @@ if(SWIFT_ENABLE_DISPATCH AND NOT CMAKE_SYSTEM_NAME STREQUAL "Darwin")
+   if(SWIFT_INCLUDE_TOOLS AND SWIFT_BUILD_SOURCEKIT)
+     set(SWIFT_BUILD_HOST_DISPATCH TRUE)
+   endif()
+-
+-  if(SWIFT_BUILD_HOST_DISPATCH)
+-    if(NOT EXISTS "${SWIFT_PATH_TO_LIBDISPATCH_SOURCE}")
+-      message(SEND_ERROR "SourceKit requires libdispatch on non-Darwin hosts.  Please specify SWIFT_PATH_TO_LIBDISPATCH_SOURCE")
+-    endif()
+-  endif()
+ endif()
+ 
+ file(STRINGS "utils/availability-macros.def" SWIFT_STDLIB_AVAILABILITY_DEFINITIONS)
+@@ -1492,8 +1486,8 @@ if (LLVM_ENABLE_DOXYGEN)
+   message(STATUS "Doxygen: enabled")
+ endif()
+ 
+-if(SWIFT_ENABLE_DISPATCH)
+-  include(Libdispatch)
++if(SWIFT_ENABLE_DISPATCH AND NOT CMAKE_SYSTEM_NAME STREQUAL "Darwin")
++  find_package(dispatch)
+ endif()
+ 
+ # Add all of the subdirectories, where we actually do work.
+diff --git a/stdlib/cmake/modules/StdlibOptions.cmake b/stdlib/cmake/modules/StdlibOptions.cmake
+index 24d1b836211..b3a105180ce 100644
+--- a/stdlib/cmake/modules/StdlibOptions.cmake
++++ b/stdlib/cmake/modules/StdlibOptions.cmake
+@@ -221,9 +221,6 @@ if (SWIFT_ENABLE_EXPERIMENTAL_CONCURRENCY)
+ 
+    if (SWIFT_ENABLE_DISPATCH)
+      set(SWIFT_CONCURRENCY_USES_DISPATCH TRUE)
+-     if (NOT CMAKE_SYSTEM_NAME STREQUAL "Darwin" AND NOT EXISTS "${SWIFT_PATH_TO_LIBDISPATCH_SOURCE}")
+-       message(SEND_ERROR "Concurrency requires libdispatch on non-Darwin hosts.  Please specify SWIFT_PATH_TO_LIBDISPATCH_SOURCE")
+-     endif()
+    endif()
+ 
+   if(SWIFT_CONCURRENCY_USES_DISPATCH)
+diff --git a/stdlib/public/Concurrency/CMakeLists.txt b/stdlib/public/Concurrency/CMakeLists.txt
+index d3a5011058c..fb037e40bbb 100644
+--- a/stdlib/public/Concurrency/CMakeLists.txt
++++ b/stdlib/public/Concurrency/CMakeLists.txt
+@@ -25,9 +25,6 @@ set(swift_concurrency_incorporate_object_libraries_so swiftThreading)
+ 
+ if("${SWIFT_CONCURRENCY_GLOBAL_EXECUTOR}" STREQUAL "dispatch")
+   if(NOT CMAKE_SYSTEM_NAME STREQUAL "Darwin")
+-    include_directories(AFTER
+-                          ${SWIFT_PATH_TO_LIBDISPATCH_SOURCE})
+-
+     # FIXME: we can't rely on libdispatch having been built for the
+     # target at this point in the process.  Currently, we're relying
+     # on soft-linking.
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch
new file mode 100644
index 000000000000..afc2e5b470a4
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0007-Help-Swift-JIT-find-the-separate-stdlib-and-framewor.patch
@@ -0,0 +1,49 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 15 Jul 2026 00:02:16 -0400
+Subject: [PATCH 07/10] Help Swift JIT find the separate stdlib and frameworks
+
+This is needed because the stdlib and several frameworks are all built
+separately then symlinked into the final Swift toolchain.
+---
+ lib/Immediate/Immediate.cpp | 17 +++++++++++++++++
+ 1 file changed, 17 insertions(+)
+
+diff --git a/lib/Immediate/Immediate.cpp b/lib/Immediate/Immediate.cpp
+index 7d24b0d473e..bfd8ae3a129 100644
+--- a/lib/Immediate/Immediate.cpp
++++ b/lib/Immediate/Immediate.cpp
+@@ -45,6 +45,8 @@
+ #include "llvm/Support/Path.h"
+ #include "llvm/Transforms/IPO.h"
+ 
++#include <filesystem>
++
+ // TODO: Replace pass manager
+ //       Removed in: d623b2f95fd559901f008a0588dddd0949a8db01
+ /* #include "llvm/Transforms/IPO/PassManagerBuilder.h" */
+@@ -83,6 +85,21 @@ static void *loadRuntimeLib(StringRef sharedLibName,
+   for (auto &runtimeLibPath : runtimeLibPaths) {
+     if (void *handle = loadRuntimeLibAtPath(sharedLibName, runtimeLibPath))
+       return handle;
++    else {
++      // Runtime libraries may also be located in `lib` for `lib/swift/<platform>`.
++      std::filesystem::path libPath = runtimeLibPath;
++      
++      if (libPath.filename() != "@swiftPlatform@")
++        continue;
++      libPath = libPath.parent_path();
++      
++      if (libPath.filename() != "swift")
++        continue;
++      libPath = libPath.parent_path();
++      
++      if (void *handle = loadRuntimeLibAtPath(sharedLibName, libPath.string()))
++        return handle;
++    }
+   }
+   return nullptr;
+ }
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0008-revert-optimizer-changes.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0008-revert-optimizer-changes.patch
new file mode 100644
index 000000000000..07000cf9ec55
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0008-revert-optimizer-changes.patch
@@ -0,0 +1,981 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 4 Jan 2026 14:40:44 -0500
+Subject: [PATCH 08/10] revert-optimizer-changes
+
+We need to restore several optimizations that were removed to Swift
+because otherwise the C++-only bootstrap driver will crash when building
+Swift Compiler Driver and its dependencies for early-swift-driver.
+---
+ .../swift/SILOptimizer/PassManager/Passes.def |   2 +
+ .../swift/SILOptimizer/Utils/InstOptUtils.h   |   5 +
+ .../Mandatory/PredictableMemOpt.cpp           | 820 ++++++++++++++++++
+ lib/SILOptimizer/PassManager/PassPipeline.cpp |   2 +-
+ 4 files changed, 828 insertions(+), 1 deletion(-)
+
+diff --git a/include/swift/SILOptimizer/PassManager/Passes.def b/include/swift/SILOptimizer/PassManager/Passes.def
+index c9a500bbb66..b97790ba1f3 100644
+--- a/include/swift/SILOptimizer/PassManager/Passes.def
++++ b/include/swift/SILOptimizer/PassManager/Passes.def
+@@ -381,6 +381,8 @@ LEGACY_PASS(PerformanceConstantPropagation, "performance-constant-propagation",
+      "Constant Propagation for Performance without Diagnostics")
+ LEGACY_PASS(PerformanceDiagnostics, "performance-diagnostics",
+      "Constant Propagation for Performance without Diagnostics")
++LEGACY_PASS(PredictableMemoryAccessOptimizations, "predictable-memaccess-opts",
++     "Predictable Memory Access Optimizations for Diagnostics")
+ LEGACY_PASS(PredictableDeadAllocationElimination, "predictable-deadalloc-elim",
+      "Eliminate dead temporary allocations after diagnostics")
+ LEGACY_PASS(RedundantPhiElimination, "redundant-phi-elimination",
+diff --git a/include/swift/SILOptimizer/Utils/InstOptUtils.h b/include/swift/SILOptimizer/Utils/InstOptUtils.h
+index d48e78938da..71805e93abf 100644
+--- a/include/swift/SILOptimizer/Utils/InstOptUtils.h
++++ b/include/swift/SILOptimizer/Utils/InstOptUtils.h
+@@ -592,6 +592,11 @@ bool tryEliminateOnlyOwnershipUsedForwardingInst(
+ IntegerLiteralInst *optimizeBuiltinCanBeObjCClass(BuiltinInst *bi,
+                                                   SILBuilder &builder);
+ 
++/// Performs "predictable" memory access optimizations.
++///
++/// See the PredictableMemoryAccessOptimizations pass.
++bool optimizeMemoryAccesses(SILFunction *fn);
++
+ /// Performs "predictable" dead allocation optimizations.
+ ///
+ /// See the PredictableDeadAllocationElimination pass.
+diff --git a/lib/SILOptimizer/Mandatory/PredictableMemOpt.cpp b/lib/SILOptimizer/Mandatory/PredictableMemOpt.cpp
+index 20e0211c91b..8f57ce653c0 100644
+--- a/lib/SILOptimizer/Mandatory/PredictableMemOpt.cpp
++++ b/lib/SILOptimizer/Mandatory/PredictableMemOpt.cpp
+@@ -41,6 +41,7 @@ using namespace swift;
+ static llvm::cl::opt<bool> EnableAggressiveExpansionBlocking(
+   "enable-aggressive-expansion-blocking", llvm::cl::init(false));
+ 
++STATISTIC(NumLoadPromoted, "Number of loads promoted");
+ STATISTIC(NumLoadTakePromoted, "Number of load takes promoted");
+ STATISTIC(NumDestroyAddrPromoted, "Number of destroy_addrs promoted");
+ STATISTIC(NumAllocRemoved, "Number of allocations completely removed");
+@@ -496,6 +497,12 @@ struct AvailableValueDataflowFixup: AvailableValueFixup {
+   // Clears insertedInsts.
+   void verifyOwnership(DeadEndBlocks &deBlocks);
+ 
++  // Fix ownership of inserted instructions and delete dead instructions.
++  //
++  // Clears insertedInsts.
++  void fixupOwnership(InstructionDeleter &deleter,
++                      DeadEndBlocks &deBlocks);
++
+   // Deletes all insertedInsts without fixing ownership.
+   // Clears insertedInsts.
+   void deleteInsertedInsts(InstructionDeleter &deleter);
+@@ -542,6 +549,32 @@ void AvailableValueDataflowFixup::verifyOwnership(DeadEndBlocks &deBlocks) {
+   insertedInsts.clear();
+ }
+ 
++// In OptimizationMode::PreserveAlloc, delete any inserted instructions that are
++// still dead and fix ownership of any live inserted copies or casts
++// (mark_dependence).
++void AvailableValueDataflowFixup::fixupOwnership(InstructionDeleter &deleter,
++                                                 DeadEndBlocks &deBlocks) {
++  for (auto *inst : insertedInsts) {
++    if (inst->isDeleted())
++      continue;
++    
++    deleter.deleteIfDead(inst);
++  }
++  auto *function = const_cast<SILFunction *>(deBlocks.getFunction());
++  OSSALifetimeCompletion completion(function, /*DomInfo*/ nullptr, deBlocks);
++  for (auto *inst : insertedInsts) {
++    if (inst->isDeleted())
++      continue;
++
++    // If any inserted instruction was not removed, complete its lifetime.
++    for (auto result : inst->getResults()) {
++      completion.completeOSSALifetime(
++        result, OSSALifetimeCompletion::Boundary::Liveness);
++    }
++  }
++  insertedInsts.clear();
++}
++
+ void AvailableValueDataflowFixup::
+ deleteInsertedInsts(InstructionDeleter  &deleter) {
+   for (auto *inst : insertedInsts) {
+@@ -561,6 +594,11 @@ struct AvailableValueAggregationFixup: AvailableValueFixup {
+   /// The list of phi nodes inserted by the SSA updater.
+   SmallVector<SILPhiArgument *, 16> insertedPhiNodes;
+ 
++  /// A set of copy_values whose lifetime we balanced while inserting phi
++  /// nodes. This means that these copy_value must be skipped in
++  /// addMissingDestroysForCopiedValues.
++  SmallPtrSet<CopyValueInst *, 16> copyValueProcessedWithPhiNodes;
++
+   AvailableValueAggregationFixup(DeadEndBlocks &deadEndBlocks)
+     : deadEndBlocks(deadEndBlocks) {}
+ 
+@@ -572,12 +610,29 @@ struct AvailableValueAggregationFixup: AvailableValueFixup {
+                        SILInstruction *availableAtInst,
+                        bool isFullyAvailable);
+ 
++  /// Call this after mergeSingleValueCopies() or mergeAggregateCopies().
++  void fixupOwnership(SILInstruction *load, SILValue newVal) {
++    addHandOffCopyDestroysForPhis(load, newVal);
++
++    // TODO: use OwnershipLifetimeCompletion instead.
++    addMissingDestroysForCopiedValues(load, newVal);
++    
++    insertedInsts.clear();
++    insertedPhiNodes.clear();
++    copyValueProcessedWithPhiNodes.clear();
++  }
++
+ private:
+   /// As a result of us using the SSA updater, insert hand off copy/destroys at
+   /// each phi and make sure that intermediate phis do not leak by inserting
+   /// destroys along paths that go through the intermediate phi that do not also
+   /// go through the.
+   void addHandOffCopyDestroysForPhis(SILInstruction *load, SILValue newVal);
++
++  /// If as a result of us copying values, we may have unconsumed destroys, find
++  /// the appropriate location and place the values there. Only used when
++  /// ownership is enabled.
++  void addMissingDestroysForCopiedValues(SILInstruction *load, SILValue newVal);
+ };
+ 
+ // For OptimizationMode::PreserveAlloc, insert copies at the available value's
+@@ -663,6 +718,406 @@ SILValue AvailableValueAggregationFixup::mergeCopies(
+     .emitCopyValueOperation(availableAtInst->getLoc(), result);
+ }
+ 
++
++namespace {
++
++class PhiNodeCopyCleanupInserter {
++  llvm::SmallMapVector<SILValue, unsigned, 8> incomingValues;
++
++  /// Map from index -> (incomingValueIndex, copy).
++  ///
++  /// We are going to stable_sort this array using the indices of
++  /// incomingValueIndex. This will ensure that we always visit in
++  /// insertion order our incoming values (since the indices we are
++  /// sorting by are the count of incoming values we have seen so far
++  /// when we see the incoming value) and maintain the internal
++  /// insertion sort within our range as well. This ensures that we
++  /// visit our incoming values in visitation order and that within
++  /// their own values, also visit them in visitation order with
++  /// respect to each other.
++  SmallFrozenMultiMap<unsigned, SingleValueInstruction *, 16> copiesToCleanup;
++
++  /// The lifetime frontier that we use to compute lifetime endpoints
++  /// when emitting cleanups.
++  ValueLifetimeAnalysis::Frontier lifetimeFrontier;
++
++public:
++  PhiNodeCopyCleanupInserter() = default;
++
++  void trackNewCleanup(SILValue incomingValue, CopyValueInst *copy) {
++    auto entry = std::make_pair(incomingValue, incomingValues.size());
++    auto iter = incomingValues.insert(entry);
++    // If we did not succeed, then iter.first.second is the index of
++    // incoming value. Otherwise, it will be nextIndex.
++    copiesToCleanup.insert(iter.first->second, copy);
++  }
++
++  void emit(DeadEndBlocks &deadEndBlocks) &&;
++};
++
++} // end anonymous namespace
++
++static SILInstruction *
++getNonPhiBlockIncomingValueDef(SILValue incomingValue,
++                               SingleValueInstruction *phiCopy) {
++  assert(isa<CopyValueInst>(phiCopy));
++  auto *phiBlock = phiCopy->getParent();
++  if (phiBlock == incomingValue->getParentBlock()) {
++    return nullptr;
++  }
++
++  if (auto *cvi = dyn_cast<CopyValueInst>(incomingValue)) {
++    return cvi;
++  }
++
++  assert(isa<SILPhiArgument>(incomingValue));
++
++  // Otherwise, our copy_value may not be post-dominated by our phi. To
++  // work around that, we need to insert destroys along the other
++  // paths. So set base to the first instruction in our argument's block,
++  // so we can insert destroys for our base.
++  return &*incomingValue->getParentBlock()->begin();
++}
++
++static bool
++terminatorHasAnyKnownPhis(TermInst *ti,
++                          ArrayRef<SILPhiArgument *> insertedPhiNodesSorted) {
++  for (auto succArgList : ti->getSuccessorBlockArgumentLists()) {
++    if (llvm::any_of(succArgList, [&](SILArgument *arg) {
++          return binary_search(insertedPhiNodesSorted,
++                               cast<SILPhiArgument>(arg));
++        })) {
++      return true;
++    }
++  }
++
++  return false;
++}
++
++void PhiNodeCopyCleanupInserter::emit(DeadEndBlocks &deadEndBlocks) && {
++  // READ THIS: We are being very careful here to avoid allowing for
++  // non-determinism to enter here.
++  //
++  // 1. First we create a list of indices of our phi node data. Then we use a
++  //    stable sort those indices into the order in which our phi node cleanups
++  //    would be in if we compared just using incomingValues. We use a stable
++  //    sort here to ensure that within the same "cohort" of values, our order
++  //    is insertion order.
++  //
++  // 2. We go through the list of phiNodeCleanupStates in insertion order. We
++  //    also maintain a set of already visited base values. When we visit the
++  //    first phiNodeCleanupState for a specific phi, we process the phi
++  //    then. This ensures that we always process the phis in insertion order as
++  //    well.
++  copiesToCleanup.setFrozen();
++
++  for (auto keyValue : copiesToCleanup.getRange()) {
++    unsigned incomingValueIndex = keyValue.first;
++    auto copies = keyValue.second;
++
++    SILValue incomingValue =
++        std::next(incomingValues.begin(), incomingValueIndex)->first;
++    SingleValueInstruction *phiCopy = copies.front();
++    auto *insertPt = getNonPhiBlockIncomingValueDef(incomingValue, phiCopy);
++    auto loc = RegularLocation::getAutoGeneratedLocation();
++
++    // Before we do anything, see if we have a single cleanup state. In such a
++    // case, we could have that we have a phi node as an incoming value and a
++    // copy_value in that same block. In such a case, we want to just insert the
++    // copy and continue. This means that
++    // cleanupState.getNonPhiBlockIncomingValueDef() should always return a
++    // non-null value in the code below.
++    if (copies.size() == 1 && isa<SILArgument>(incomingValue) && !insertPt) {
++      SILBasicBlock *phiBlock = phiCopy->getParent();
++      SILBuilderWithScope builder(phiBlock->getTerminator());
++      builder.createDestroyValue(loc, incomingValue);
++      continue;
++    }
++
++    // Otherwise, we know that we have for this incomingValue, multiple
++    // potential insert pts that we need to handle at the same time with our
++    // lifetime query. Lifetime extend our base over these copy_value uses.
++    assert(lifetimeFrontier.empty());
++    auto *def = getNonPhiBlockIncomingValueDef(incomingValue, phiCopy);
++    assert(def && "Should never have a nullptr here since we handled all of "
++                  "the single block cases earlier");
++    ValueLifetimeAnalysis analysis(def, copies);
++    bool foundCriticalEdges = !analysis.computeFrontier(
++        lifetimeFrontier, ValueLifetimeAnalysis::DontModifyCFG, &deadEndBlocks);
++    (void)foundCriticalEdges;
++    assert(!foundCriticalEdges);
++
++    while (!lifetimeFrontier.empty()) {
++      auto *insertPoint = lifetimeFrontier.pop_back_val();
++      SILBuilderWithScope builder(insertPoint);
++      builder.createDestroyValue(loc, incomingValue);
++    }
++  }
++}
++
++void AvailableValueAggregationFixup::addHandOffCopyDestroysForPhis(
++    SILInstruction *load, SILValue newVal) {
++  assert(isa<LoadBorrowInst>(load) || isa<LoadInst>(load));
++
++  if (insertedPhiNodes.empty())
++    return;
++
++  SmallVector<SILBasicBlock *, 8> leakingBlocks;
++  SmallVector<std::pair<SILBasicBlock *, SILValue>, 8> incomingValues;
++  auto loc = RegularLocation::getAutoGeneratedLocation();
++
++#ifndef NDEBUG
++  LLVM_DEBUG(llvm::dbgs() << "Inserted Phis!\n");
++  for (auto *phi : insertedPhiNodes) {
++    LLVM_DEBUG(llvm::dbgs() << "Phi: " << *phi);
++  }
++#endif
++
++  // Before we begin, identify the offset for all phis that are intermediate
++  // phis inserted by the SSA updater. We are taking advantage of the fact that
++  // the SSA updater just constructs the web without knowledge of ownership. So
++  // if a phi node is only used by another phi node that we inserted, then we
++  // have an intermediate phi node.
++  //
++  // TODO: There should be a better way of doing this than doing a copy + sort.
++  SmallVector<SILPhiArgument *, 32> insertedPhiNodesSorted;
++  llvm::copy(insertedPhiNodes, std::back_inserter(insertedPhiNodesSorted));
++  llvm::sort(insertedPhiNodesSorted);
++
++  SmallBitVector intermediatePhiOffsets(insertedPhiNodes.size());
++  for (unsigned i : indices(insertedPhiNodes)) {
++    if (TermInst *termInst =
++            insertedPhiNodes[i]->getSingleUserOfType<TermInst>()) {
++      // Only set the value if we find termInst has a successor with a phi node
++      // in our insertedPhiNodes.
++      if (terminatorHasAnyKnownPhis(termInst, insertedPhiNodesSorted)) {
++        intermediatePhiOffsets.set(i);
++      }
++    }
++  }
++
++  // First go through all of our phi nodes doing the following:
++  //
++  // 1. If any of the phi node have a copy_value as an operand, we know that the
++  //    copy_value does not dominate our final definition since otherwise the
++  //    SSA updater would not have inserted a phi node here. In such a case
++  //    since we may not have that the copy_value is post-dominated by the phi,
++  //    we need to insert a copy_value at the phi to allow for post-domination
++  //    and then use the ValueLifetimeChecker to determine the rest of the
++  //    frontier for the base value.
++  //
++  // 2. If our phi node is used by another phi node, we run into a similar
++  //    problem where we could have that our original phi node does not dominate
++  //    our final definition (since the SSA updater would not have inserted the
++  //    phi) and may not be strongly control dependent on our phi. To work
++  //    around this problem, we insert at the phi a copy_value to allow for the
++  //    phi to post_dominate its copy and then extend the lifetime of the phied
++  //    value over that copy.
++  //
++  // As an extra complication to this, when we insert compensating releases for
++  // any copy_values from (1), we need to insert the destroy_value on "base
++  // values" (either a copy_value or the first instruction of a phi argument's
++  // block) /after/ we have found all of the base_values to ensure that if the
++  // same base value is used by multiple phis, we do not insert too many destroy
++  // value.
++  //
++  // NOTE: At first glance one may think that such a problem could not occur
++  // with phi nodes as well. Sadly if we allow for double backedge loops, it is
++  // possible (there may be more cases).
++  PhiNodeCopyCleanupInserter cleanupInserter;
++
++  for (unsigned i : indices(insertedPhiNodes)) {
++    auto *phi = insertedPhiNodes[i];
++
++    // If our phi is not owned, continue. No fixes are needed.
++    if (phi->getOwnershipKind() != OwnershipKind::Owned)
++      continue;
++
++    LLVM_DEBUG(llvm::dbgs() << "Visiting inserted phi: " << *phi);
++    // Otherwise, we have a copy_value that may not be strongly control
++    // equivalent with our phi node. In such a case, we need to use
++    // ValueLifetimeAnalysis to lifetime extend the copy such that we can
++    // produce a new copy_value at the phi. We insert destroys along the
++    // frontier.
++    leakingBlocks.clear();
++    incomingValues.clear();
++
++    phi->getIncomingPhiValues(incomingValues);
++    unsigned phiIndex = phi->getIndex();
++    for (auto pair : incomingValues) {
++      SILValue value = pair.second;
++
++      // If we had a non-trivial type with non-owned ownership, we will not see
++      // a copy_value, so skip them here.
++      if (value->getOwnershipKind() != OwnershipKind::Owned)
++        continue;
++
++      // Otherwise, value should be from a copy_value or a phi node.
++      assert(isa<CopyValueInst>(value) || isa<SILPhiArgument>(value));
++
++      // If we have a copy_value, remove it from the inserted insts set so we
++      // skip it when we start processing insertedInstrs.
++      if (auto *cvi = dyn_cast<CopyValueInst>(value)) {
++        copyValueProcessedWithPhiNodes.insert(cvi);
++
++        // Then check if our termInst is in the same block as our copy_value. In
++        // such a case, we can just use the copy_value as our phi's value
++        // without needing to worry about any issues around control equivalence.
++        if (pair.first == cvi->getParent())
++          continue;
++      } else {
++        assert(isa<SILPhiArgument>(value));
++      }
++
++      // Otherwise, insert a copy_value instruction right before the phi. We use
++      // that for our actual phi.
++      auto *termInst = pair.first->getTerminator();
++      SILBuilderWithScope builder(termInst);
++      CopyValueInst *phiCopy = builder.createCopyValue(loc, value);
++      termInst->setOperand(phiIndex, phiCopy);
++
++      // Now that we know our base, phi, phiCopy for this specific incoming
++      // value, append it to the phiNodeCleanupState so we can insert
++      // destroy_values late after we visit all insertedPhiNodes.
++      cleanupInserter.trackNewCleanup(value, phiCopy);
++    }
++
++    // Then see if our phi is an intermediate phi. If it is an intermediate phi,
++    // we know that this is not the phi node that is post-dominated by the
++    // load_borrow and that we will lifetime extend it via the child
++    // phi. Instead, we need to just ensure that our phi arg does not leak onto
++    // its set of post-dominating paths, subtracting from that set the path
++    // through our terminator use.
++    if (intermediatePhiOffsets[i]) {
++      continue;
++    }
++
++    // If we reach this point, then we know that we are a phi node that actually
++    // dominates our user so we need to lifetime extend it over the
++    // load_borrow. Thus insert copy_value along the incoming edges and then
++    // lifetime extend the phi node over the load_borrow.
++    //
++    // The linear lifetime checker doesn't care if the passed in load is
++    // actually a user of our copy_value. What we care about is that the load is
++    // guaranteed to be in the block where we have reformed the tuple in a
++    // consuming manner. This means if we add it as the consuming use of the
++    // copy, we can find the leaking places if any exist.
++    //
++    // Then perform the linear lifetime check. If we succeed, continue. We have
++    // no further work to do.
++    auto *loadOperand = &load->getAllOperands()[0];
++    LinearLifetimeChecker checker(&deadEndBlocks);
++    bool consumedInLoop = checker.completeConsumingUseSet(
++        phi, loadOperand, [&](SILBasicBlock::iterator iter) {
++          SILBuilderWithScope builder(iter);
++          builder.emitDestroyValueOperation(loc, phi);
++        });
++
++    // Ok, we found some leaking blocks and potentially that our load is
++    // "consumed" inside a different loop in the loop nest from cvi. If we are
++    // consumed in the loop, then our visit should have inserted all of the
++    // necessary destroys for us by inserting the destroys on the loop
++    // boundaries. So, continue.
++    //
++    // NOTE: This includes cases where due to an infinite loop, we did not
++    // insert /any/ destroys since the loop has no boundary in a certain sense.
++    if (consumedInLoop) {
++      continue;
++    }
++
++    // Otherwise, we need to insert one last destroy after the load for our phi.
++    auto next = std::next(load->getIterator());
++    SILBuilderWithScope builder(next);
++    builder.emitDestroyValueOperation(
++        RegularLocation::getAutoGeneratedLocation(), phi);
++  }
++
++  // Alright! In summary, we just lifetime extended all of our phis,
++  // lifetime extended them to the load block, and inserted phi copies
++  // at all of our intermediate phi nodes. Now we need to cleanup and
++  // insert all of the compensating destroy_value that we need.
++  std::move(cleanupInserter).emit(deadEndBlocks);
++
++  // Clear the phi node array now that we are done.
++  insertedPhiNodes.clear();
++}
++
++// TODO: use standard lifetime completion
++void AvailableValueAggregationFixup::addMissingDestroysForCopiedValues(
++    SILInstruction *load, SILValue newVal) {
++  assert(load->getFunction()->hasOwnership() &&
++         "We assume this is only called if we have ownership");
++
++  SmallVector<SILBasicBlock *, 8> leakingBlocks;
++  auto loc = RegularLocation::getAutoGeneratedLocation();
++
++  for (auto *inst : insertedInsts) {
++    // Otherwise, see if this is a load [copy]. It if it a load [copy], then we
++    // know that the load [copy] must be in the load block meaning we can just
++    // put a destroy_value /after/ the load_borrow to ensure that the value
++    // lives long enough for us to copy_value it or a derived value for the
++    // begin_borrow.
++    if (auto *li = dyn_cast<LoadInst>(inst)) {
++      if (li->getOwnershipQualifier() == LoadOwnershipQualifier::Copy) {
++        assert(li->getParent() == load->getParent());
++        auto next = std::next(load->getIterator());
++        SILBuilderWithScope builder(next);
++        builder.emitDestroyValueOperation(
++            RegularLocation::getAutoGeneratedLocation(), li);
++        continue;
++      }
++    }
++
++    // Our copy_value may have been unset above if it was used by a phi
++    // (implying it does not dominate our final user).
++    auto *cvi = dyn_cast<CopyValueInst>(inst);
++    if (!cvi)
++      continue;
++
++    // If we already handled this copy_value above when handling phi nodes, just
++    // continue.
++    if (copyValueProcessedWithPhiNodes.count(cvi))
++      continue;
++
++    // Clear our state.
++    leakingBlocks.clear();
++
++    // The linear lifetime checker doesn't care if the passed in load is
++    // actually a user of our copy_value. What we care about is that the load is
++    // guaranteed to be in the block where we have reformed the tuple in a
++    // consuming manner. This means if we add it as the consuming use of the
++    // copy, we can find the leaking places if any exist.
++    //
++    // Then perform the linear lifetime check. If we succeed, continue. We have
++    // no further work to do.
++    auto *loadOperand = &load->getAllOperands()[0];
++    LinearLifetimeChecker checker(&deadEndBlocks);
++    bool consumedInLoop = checker.completeConsumingUseSet(
++        cvi, loadOperand, [&](SILBasicBlock::iterator iter) {
++          SILBuilderWithScope builder(iter);
++          builder.emitDestroyValueOperation(loc, cvi);
++        });
++
++    // Ok, we found some leaking blocks and potentially that our load is
++    // "consumed" inside a different loop in the loop nest from cvi. If we are
++    // consumed in the loop, then our visit should have inserted all of the
++    // necessary destroys for us by inserting the destroys on the loop
++    // boundaries. So, continue.
++    //
++    // NOTE: This includes cases where due to an infinite loop, we did not
++    // insert /any/ destroys since the loop has no boundary in a certain sense.
++    if (consumedInLoop) {
++      continue;
++    }
++
++    // Otherwise, we need to insert one last destroy after the load for our phi.
++    auto next = std::next(load->getIterator());
++    SILBuilderWithScope builder(next);
++    builder.emitDestroyValueOperation(
++        RegularLocation::getAutoGeneratedLocation(), cvi);
++  }
++}
++
+ //===----------------------------------------------------------------------===//
+ //                        Available Value Aggregation
+ //===----------------------------------------------------------------------===//
+@@ -735,6 +1190,15 @@ public:
+     return expectedOwnership == AvailableValueExpectedOwnership::Copy;
+   }
+ 
++  /// Given a load_borrow that we have aggregated a new value for, fixup the
++  /// reference counts of the intermediate copies and phis to ensure that all
++  /// forwarding operations in the CFG are strongly control equivalent (i.e. run
++  /// the same number of times).
++  void fixupOwnership(SILInstruction *load, SILValue newVal) {
++    assert(isa<LoadBorrowInst>(load) || isa<LoadInst>(load));
++    ownershipFixup.fixupOwnership(load, newVal);
++  }
++
+ private:
+   SILValue aggregateFullyAvailableValue(SILType loadTy, unsigned firstElt);
+   SILValue aggregateTupleSubElts(TupleType *tt, SILType loadTy,
+@@ -1071,6 +1535,11 @@ public:
+     ownershipFixup.verifyOwnership(deBlocks);
+   }
+   
++  void fixupOwnership(InstructionDeleter &deleter,
++                      DeadEndBlocks &deBlocks) {
++    ownershipFixup.fixupOwnership(deleter, deBlocks);
++  }
++
+   void deleteInsertedInsts(InstructionDeleter &deleter) {
+     ownershipFixup.deleteInsertedInsts(deleter);
+   }
+@@ -1788,6 +2257,10 @@ bool AvailableValueDataflowContext::hasEscapedAt(SILInstruction *I) {
+   return HasAnyEscape;
+ }
+ 
++//===----------------------------------------------------------------------===//
++//                               Optimize loads
++//===----------------------------------------------------------------------===//
++
+ static SILType getMemoryType(AllocationInst *memory) {
+   // Compute the type of the memory object.
+   if (auto *abi = dyn_cast<AllocBoxInst>(memory)) {
+@@ -1801,6 +2274,286 @@ static SILType getMemoryType(AllocationInst *memory) {
+   return cast<AllocStackInst>(memory)->getElementType();
+ }
+ 
++namespace {
++
++/// This performs load promotion and deletes synthesized allocations if all
++/// loads can be removed.
++class OptimizeAllocLoads {
++
++  SILModule &Module;
++
++  /// This is either an alloc_box or alloc_stack instruction.
++  AllocationInst *TheMemory;
++
++  /// This is the SILType of the memory object.
++  SILType MemoryType;
++
++  /// The number of primitive subelements across all elements of this memory
++  /// value.
++  unsigned NumMemorySubElements;
++
++  SmallVectorImpl<PMOMemoryUse> &Uses;
++
++  InstructionDeleter &deleter;
++
++  DeadEndBlocks &deadEndBlocks;
++
++  /// A structure that we use to compute our available values.
++  AvailableValueDataflowContext DataflowContext;
++
++public:
++  OptimizeAllocLoads(AllocationInst *memory,
++                     SmallVectorImpl<PMOMemoryUse> &uses,
++                     DeadEndBlocks &deadEndBlocks,
++                     InstructionDeleter &deleter)
++      : Module(memory->getModule()), TheMemory(memory),
++        MemoryType(getMemoryType(memory)),
++        NumMemorySubElements(getNumSubElements(
++            MemoryType, *memory->getFunction(),
++            TypeExpansionContext(*memory->getFunction()))),
++        Uses(uses), deleter(deleter), deadEndBlocks(deadEndBlocks),
++        DataflowContext(TheMemory, NumMemorySubElements,
++                        OptimizationMode::PreserveAlloc, uses,
++                        deleter, deadEndBlocks) {}
++
++  bool optimize();
++
++private:
++  bool optimizeLoadUse(SILInstruction *inst);
++  bool promoteLoadCopy(LoadInst *li);
++  bool promoteLoadBorrow(LoadBorrowInst *lbi);
++  bool promoteCopyAddr(CopyAddrInst *cai);
++};
++
++} // end anonymous namespace
++
++/// If we are able to optimize \p Inst, return the source address that
++/// instruction is loading from. If we can not optimize \p Inst, then just
++/// return an empty SILValue.
++static SILValue tryFindSrcAddrForLoad(SILInstruction *i) {
++  // We can always promote a load_borrow.
++  if (auto *lbi = dyn_cast<LoadBorrowInst>(i))
++    return lbi->getOperand();
++
++  // We only handle load [copy], load [trivial], load and copy_addr right
++  // now. Notably we do not support load [take] when promoting loads.
++  if (auto *li = dyn_cast<LoadInst>(i))
++    if (li->getOwnershipQualifier() != LoadOwnershipQualifier::Take)
++      return li->getOperand();
++
++  // If this is a CopyAddr, verify that the element type is loadable.  If not,
++  // we can't explode to a load.
++  auto *cai = dyn_cast<CopyAddrInst>(i);
++  if (!cai || !cai->getSrc()->getType().isLoadable(*cai->getFunction()))
++    return SILValue();
++  return cai->getSrc();
++}
++
++/// At this point, we know that this element satisfies the definitive init
++/// requirements, so we can try to promote loads to enable SSA-based dataflow
++/// analysis.  We know that accesses to this element only access this element,
++/// cross element accesses have been scalarized.
++///
++/// This returns true if the load has been removed from the program.
++bool OptimizeAllocLoads::promoteLoadCopy(LoadInst *li) {
++  // Note that we intentionally don't support forwarding of weak pointers,
++  // because the underlying value may drop be deallocated at any time.  We would
++  // have to prove that something in this function is holding the weak value
++  // live across the promoted region and that isn't desired for a stable
++  // diagnostics pass this like one.
++
++  // First attempt to find a source addr for our "load" instruction. If we fail
++  // to find a valid value, just return.
++  SILValue srcAddr = tryFindSrcAddrForLoad(li);
++  if (!srcAddr)
++    return false;
++
++  SmallVector<AvailableValue, 8> availableValues;
++  auto loadInfo = DataflowContext.computeAvailableValues(srcAddr, li, availableValues);
++  if (!loadInfo.has_value())
++    return false;
++
++  // Aggregate together all of the subelements into something that has the same
++  // type as the load did, and emit smaller loads for any subelements that were
++  // not available. We are "propagating" a +1 available value from the store
++  // points.
++  AvailableValueAggregator agg(li, availableValues, Uses, deadEndBlocks,
++                               AvailableValueExpectedOwnership::Copy);
++  SILValue newVal = agg.aggregateValues(loadInfo->loadType, li->getOperand(),
++                                        loadInfo->firstElt);
++
++  LLVM_DEBUG(llvm::dbgs() << "  *** Promoting load: " << *li);
++  LLVM_DEBUG(llvm::dbgs() << "      To value: " << *newVal);
++  ++NumLoadPromoted;
++
++  // If we inserted any copies, we created the copies at our stores. We know
++  // that in our load block, we will reform the aggregate as appropriate at the
++  // load implying that the value /must/ be fully consumed. If we promoted a +0
++  // value, we created dominating destroys along those paths. Thus any leaking
++  // blocks that we may have can be found by performing a linear lifetime check
++  // over all copies that we found using the load as the "consuming uses" (just
++  // for the purposes of identifying the consuming block).
++  agg.fixupOwnership(li, newVal);
++
++  // Now that we have fixed up all of our missing destroys, insert the copy
++  // value for our actual load, in case the load was in an inner loop, and RAUW.
++  newVal = SILBuilderWithScope(li).emitCopyValueOperation(li->getLoc(), newVal);
++
++  li->replaceAllUsesWith(newVal);
++
++  SILValue addr = li->getOperand();
++  deleter.forceDelete(li);
++  if (auto *addrI = addr->getDefiningInstruction())
++    deleter.deleteIfDead(addrI);
++  return true;
++}
++
++bool OptimizeAllocLoads::promoteCopyAddr(CopyAddrInst *cai) {
++  // Note that we intentionally don't support forwarding of weak pointers,
++  // because the underlying value may drop be deallocated at any time.  We would
++  // have to prove that something in this function is holding the weak value
++  // live across the promoted region and that isn't desired for a stable
++  // diagnostics pass this like one.
++
++  // First attempt to find a source addr for our "load" instruction. If we fail
++  // to find a valid value, just return.
++  SILValue srcAddr = tryFindSrcAddrForLoad(cai);
++  if (!srcAddr)
++    return false;
++
++  SmallVector<AvailableValue, 8> availableValues;
++  auto result = DataflowContext.computeAvailableValues(srcAddr, cai,
++                                                       availableValues);
++  if (!result.has_value())
++    return false;
++
++  // Ok, we have some available values.  If we have a copy_addr, explode it now,
++  // exposing the load operation within it.  Subsequent optimization passes will
++  // see the load and propagate the available values into it.
++  DataflowContext.explodeCopyAddr(cai);
++
++  // This is removing the copy_addr, but explodeCopyAddr takes care of
++  // removing the instruction from Uses for us, so we return false.
++  return false;
++}
++
++/// At this point, we know that this element satisfies the definitive init
++/// requirements, so we can try to promote loads to enable SSA-based dataflow
++/// analysis.  We know that accesses to this element only access this element,
++/// cross element accesses have been scalarized.
++///
++/// This returns true if the load has been removed from the program.
++bool OptimizeAllocLoads::promoteLoadBorrow(LoadBorrowInst *lbi) {
++  // Note that we intentionally don't support forwarding of weak pointers,
++  // because the underlying value may drop be deallocated at any time.  We would
++  // have to prove that something in this function is holding the weak value
++  // live across the promoted region and that isn't desired for a stable
++  // diagnostics pass this like one.
++
++  // First attempt to find a source addr for our "load" instruction. If we fail
++  // to find a valid value, just return.
++  SILValue srcAddr = tryFindSrcAddrForLoad(lbi);
++  if (!srcAddr)
++    return false;
++
++  SmallVector<AvailableValue, 8> availableValues;
++  auto loadInfo = DataflowContext.computeAvailableValues(srcAddr, lbi,
++                                                         availableValues);
++  if (!loadInfo.has_value())
++    return false;
++
++  // Bail if the load_borrow has reborrows. In this case it's not so easy to
++  // find the insertion points for the destroys.
++  if (!lbi->getUsersOfType<BranchInst>().empty()) {
++    return false;
++  }
++
++  ++NumLoadPromoted;
++
++  // Aggregate together all of the subelements into something that has the same
++  // type as the load did, and emit smaller loads for any subelements that were
++  // not available. We are "propagating" a +1 available value from the store
++  // points.
++  AvailableValueAggregator agg(lbi, availableValues, Uses, deadEndBlocks,
++                               AvailableValueExpectedOwnership::Borrow);
++  SILValue newVal = agg.aggregateValues(loadInfo->loadType, lbi->getOperand(),
++                                        loadInfo->firstElt);
++
++  LLVM_DEBUG(llvm::dbgs() << "  *** Promoting load: " << *lbi);
++  LLVM_DEBUG(llvm::dbgs() << "      To value: " << *newVal);
++
++  // If we inserted any copies, we created the copies at our
++  // stores. We know that in our load block, we will reform the
++  // aggregate as appropriate, will borrow the value there and give us
++  // a whole pristine new value. Now in this routine, we go through
++  // all of the copies and phis that we inserted and ensure that:
++  //
++  // 1. Phis are always strongly control equivalent to the copies that
++  //    produced their incoming values.
++  //
++  // 2. All intermediate copies are properly lifetime extended to the
++  //    load block and all leaking blocks are filled in as appropriate
++  //    with destroy_values.
++  agg.fixupOwnership(lbi, newVal);
++
++  // Now that we have fixed up the lifetimes of all of our incoming copies so
++  // that they are alive over the load point, copy, borrow newVal and insert
++  // destroy_value after the end_borrow and then RAUW.
++  SILBuilderWithScope builder(lbi);
++  SILValue copiedVal = builder.emitCopyValueOperation(lbi->getLoc(), newVal);
++  newVal = builder.createBeginBorrow(lbi->getLoc(), copiedVal);
++
++  for (auto *ebi : lbi->getUsersOfType<EndBorrowInst>()) {
++    auto next = std::next(ebi->getIterator());
++    SILBuilderWithScope(next).emitDestroyValueOperation(ebi->getLoc(),
++                                                        copiedVal);
++  }
++
++  lbi->replaceAllUsesWith(newVal);
++
++  SILValue addr = lbi->getOperand();
++  deleter.forceDelete(lbi);
++  if (auto *addrI = addr->getDefiningInstruction())
++    deleter.deleteIfDead(addrI);
++  return true;
++}
++
++bool OptimizeAllocLoads::optimize() {
++  bool changed = false;
++
++  // If we've successfully checked all of the definitive initialization
++  // requirements, try to promote loads.  This can explode copy_addrs, so the
++  // use list may change size.
++  for (unsigned i = 0; i != Uses.size(); ++i) {
++    auto &use = Uses[i];
++    // Ignore entries for instructions that got expanded along the way.
++    if (use.Inst && use.Kind == PMOUseKind::Load) {
++      if (optimizeLoadUse(use.Inst)) {
++        changed = true;
++        Uses[i].Inst = nullptr; // remove entry if load got deleted.
++      }
++    }
++  }
++  return changed;
++}
++
++bool OptimizeAllocLoads::optimizeLoadUse(SILInstruction *inst) {
++  // After replacing load uses with promoted values, fixup ownership for copies
++  // or casts inserted during dataflow.
++  SWIFT_DEFER { DataflowContext.fixupOwnership(deleter, deadEndBlocks); };
++
++  if (auto *cai = dyn_cast<CopyAddrInst>(inst))
++    return promoteCopyAddr(cai);
++
++  if (auto *lbi = dyn_cast<LoadBorrowInst>(inst))
++    return promoteLoadBorrow(lbi);
++
++  if (auto *li = dyn_cast<LoadInst>(inst))
++    return promoteLoadCopy(li);
++
++  return false;
++}
++
+ //===----------------------------------------------------------------------===//
+ //                         Optimize dead allocation:
+ //                         Fully promote each access
+@@ -2453,6 +3206,49 @@ static AllocationInst *getOptimizableAllocation(SILInstruction *i) {
+   return alloc;
+ }
+ 
++bool swift::optimizeMemoryAccesses(SILFunction *fn) {
++  if (!fn->hasOwnership()) {
++    return false;
++  }
++
++  bool changed = false;
++  DeadEndBlocks deadEndBlocks(fn);
++  InstructionDeleter deleter;
++  for (auto &bb : *fn) {
++    for (SILInstruction &inst : bb.deletableInstructions()) {
++      // First see if i is an allocation that we can optimize. If not, skip it.
++      AllocationInst *alloc = getOptimizableAllocation(&inst);
++      if (!alloc) {
++        continue;
++      }
++
++      LLVM_DEBUG(llvm::dbgs()
++                 << "*** PMO Optimize Memory Accesses looking at: " << *alloc);
++      PMOMemoryObjectInfo memInfo(alloc);
++
++      // Set up the datastructure used to collect the uses of the allocation.
++      SmallVector<PMOMemoryUse, 16> uses;
++
++      // Walk the use list of the pointer, collecting them. If we are not able
++      // to optimize, skip this value. *NOTE* We may still scalarize values
++      // inside the value.
++      if (!collectPMOElementUsesFrom(memInfo, uses)) {
++        // Avoid advancing this iterator until after collectPMOElementUsesFrom()
++        // runs. It creates and deletes instructions other than alloc.
++        continue;
++      }
++      OptimizeAllocLoads optimizeAllocLoads(alloc, uses, deadEndBlocks,
++                                            deleter);
++      changed |= optimizeAllocLoads.optimize();
++
++      // Move onto the next instruction. We know this is safe since we do not
++      // eliminate allocations here.
++    }
++  }
++
++  return changed;
++}
++
+ bool swift::eliminateDeadAllocations(SILFunction *fn, DominanceInfo *domInfo) {
+   if (!fn->hasOwnership()) {
+     return false;
+@@ -2498,6 +3294,26 @@ bool swift::eliminateDeadAllocations(SILFunction *fn, DominanceInfo *domInfo) {
+ 
+ namespace {
+ 
++class PredictableMemoryAccessOptimizations : public SILFunctionTransform {
++  /// The entry point to the transformation.
++  ///
++  /// FIXME: This pass should not need to rerun on deserialized
++  /// functions. Nothing should have changed in the upstream pipeline after
++  /// deserialization. However, rerunning does improve some benchmarks. This
++  /// either indicates that this pass missing some opportunities the first time,
++  /// or has a pass order dependency on other early passes.
++  void run() override {
++    auto *func = getFunction();
++    if (!func->hasOwnership())
++      return;
++
++    LLVM_DEBUG(llvm::dbgs() << "Looking at: " << func->getName() << "\n");
++    // TODO: Can we invalidate here just instructions?
++    if (optimizeMemoryAccesses(func))
++      invalidateAnalysis(SILAnalysis::InvalidationKind::FunctionBody);
++  }
++};
++
+ class PredictableDeadAllocationElimination : public SILFunctionTransform {
+   void run() override {
+     auto *func = getFunction();
+@@ -2516,6 +3332,10 @@ class PredictableDeadAllocationElimination : public SILFunctionTransform {
+ 
+ } // end anonymous namespace
+ 
++SILTransform *swift::createPredictableMemoryAccessOptimizations() {
++  return new PredictableMemoryAccessOptimizations();
++}
++
+ SILTransform *swift::createPredictableDeadAllocationElimination() {
+   return new PredictableDeadAllocationElimination();
+ }
+diff --git a/lib/SILOptimizer/PassManager/PassPipeline.cpp b/lib/SILOptimizer/PassManager/PassPipeline.cpp
+index 92a084c2df5..620718451e7 100644
+--- a/lib/SILOptimizer/PassManager/PassPipeline.cpp
++++ b/lib/SILOptimizer/PassManager/PassPipeline.cpp
+@@ -206,7 +206,7 @@ static void addMandatoryDiagnosticOptPipeline(SILPassPipelinePlan &P) {
+ 
+   // Promote loads as necessary to ensure we have enough SSA formation to emit
+   // SSA based diagnostics.
+-  P.addMandatoryRedundantLoadElimination();
++  P.addPredictableMemoryAccessOptimizations();
+ 
+   // This phase performs optimizations necessary for correct interoperation of
+   // Swift os log APIs with C os_log ABIs.
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0009-siloptimizer-bootstrap-workaround.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0009-siloptimizer-bootstrap-workaround.patch
new file mode 100644
index 000000000000..3b7f4705ff24
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swiftc/patches/0009-siloptimizer-bootstrap-workaround.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 4 Jan 2026 14:44:49 -0500
+Subject: [PATCH 09/10] siloptimizer-bootstrap-workaround
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Restore the SimplifyCFG optimization when bootstrapping. Even though
+it’s buggy, it’s needed to build later stages of the bootstrap.
+---
+ lib/SILOptimizer/Transforms/SimplifyCFG.cpp | 6 ------
+ 1 file changed, 6 deletions(-)
+
+diff --git a/lib/SILOptimizer/Transforms/SimplifyCFG.cpp b/lib/SILOptimizer/Transforms/SimplifyCFG.cpp
+index f4781b4ca5c..ef99a41d864 100644
+--- a/lib/SILOptimizer/Transforms/SimplifyCFG.cpp
++++ b/lib/SILOptimizer/Transforms/SimplifyCFG.cpp
+@@ -3322,12 +3322,6 @@ static bool splitBBArguments(SILFunction &Fn) {
+ }
+ 
+ bool SimplifyCFG::run() {
+-#ifndef SWIFT_ENABLE_SWIFT_IN_SWIFT
+-  // This pass results in verification failures when Swift sources are not
+-  // enabled.
+-  LLVM_DEBUG(llvm::dbgs() << "SimplifyCFG disabled in C++-only Swift compiler\n");
+-  return false;
+-#endif //!SWIFT_ENABLE_SWIFT_IN_SWIFT
+   LLVM_DEBUG(llvm::dbgs() << "### Run SimplifyCFG on " << Fn.getName() << '\n');
+ 
+   // Disable some expensive optimizations if the function is huge.
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 46e9a46b54d8..1f9d1d5bca63 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -2,6 +2,9 @@
   "llvm-project": {
     "hash": "sha256-5Nb8rQmk6onrc4wKW/kT38FsYsWTqMBWtsHYZLA/0Po="
   },
+  "swift": {
+    "hash": "sha256-apbBe/TMzq0+1XLkaTOj5NaYzLQ81i+vU+O7VSEJrKo="
+  },
   "swift-corelibs-libdispatch": {
     "hash": "sha256-Tu2G9FAP4q1xgM1n9q17T6VrqJ3tv8RezyUex38yNds="
   }
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index f6d3cbd235d8..f719950fd84f 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -13,6 +13,7 @@ in
   llvmPackages,
   makeScopeWithSplicing',
   stdenvNoCC,
+  swiftPackages_ng,
   otherSplices ? generateSplicesForMkScope "swiftPackages_ng",
 }:
 
@@ -32,6 +33,10 @@ makeScopeWithSplicing' {
       };
     in
     {
+      bootstrapStage = 0;
+
+      buildSwiftPackages = swiftPackages_ng.overrideScope (_: _: { swift = null; });
+
       inherit llvm_libtool;
 
       llvmPackages_upstream = llvmPackages;
