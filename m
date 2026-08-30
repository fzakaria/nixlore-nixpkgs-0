From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] swiftPackages_ng.swift-driver: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:48 +0000
Message-ID: <557896.patch.364546886666@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/3645468866661b9475edaad95de3d082428142e8
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftDriverConfig.cmake             |   5 +
 .../by-name/sw/swift-driver/package.nix       | 125 ++++++++++++++++++
 .../patches/0001-gnu-install-dirs.patch       |  56 ++++++++
 ...PM-products-when-building-with-CMake.patch |  59 +++++++++
 .../0003-Search-PATH-for-subcommands.patch    |  40 ++++++
 ...-the-repl-find-the-stdlib-in-Nixpkgs.patch |  30 +++++
 .../tests/not-in-toolchain/package.nix        |  18 +++
 .../tests/swift-not-on-path/package.nix       |  10 ++
 .../compilers/swift_ng/sources-6.2.json       |   3 +
 9 files changed, 346 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/files/SwiftDriverConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0001-gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0002-Match-SwiftPM-products-when-building-with-CMake.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0003-Search-PATH-for-subcommands.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/tests/not-in-toolchain/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/tests/swift-not-on-path/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/files/SwiftDriverConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/files/SwiftDriverConfig.cmake
new file mode 100644
index 000000000000..02cc584e3d9e
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/files/SwiftDriverConfig.cmake
@@ -0,0 +1,5 @@
+add_library(SwiftDriver @buildType@ IMPORTED)
+set_target_properties(SwiftDriver PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftDriver${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+    INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/package.nix
new file mode 100644
index 000000000000..683e923f374d
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  callPackage,
+  cmake,
+  fetchFromGitHub,
+  llvm_libtool,
+  ninja,
+  stdenv,
+  swift-argument-parser,
+  swift-corelibs-libdispatch,
+  swift-foundation,
+  swift-llbuild,
+  swift-minimal,
+  swift-tools-support-core,
+  swift_release,
+  swift_sources,
+}:
+
+let
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+  # Swift Driver requires Dispatch and Foundation.
+  swift = swift-minimal.override { inherit swift-corelibs-libdispatch swift-foundation; };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-driver";
+  version = swift_release;
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-driver";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.swift-driver) hash;
+  };
+
+  patches = [
+    ./patches/0001-gnu-install-dirs.patch
+    # Adjust the built libraries to match the way SwiftPM would build the Swift Compiler Driver.
+    ./patches/0002-Match-SwiftPM-products-when-building-with-CMake.patch
+    # Align Swift Driver’s subcommand lookup behavior with the legacy/C++ frontend. Nixpkgs needs this because it
+    # builds and installs SwiftPM separately from the rest of the Swift toolchain. Otherwise, `swift build` will fail.
+    ./patches/0003-Search-PATH-for-subcommands.patch
+    # The stdlib is located at the top-level `lib` folder in the toolchain in Nixpkgs. Help `swift repl` find it there.
+    ./patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch
+  ];
+
+  strictDeps = true;
+
+  preConfigure = ''
+    appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
+    appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    swift
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvm_libtool ];
+
+  buildInputs = [
+    swift-argument-parser
+    swift-llbuild
+    swift-tools-support-core
+  ];
+
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+
+  postInstall = ''
+    mkdir -p "''${!outputDev}/lib/swift/${swiftPlatform}" "''${!outputLib}/lib"
+
+    # Install the SwiftOptions static library (needed by Swift Build).
+    cp -v lib/libSwiftOptions.a "''${!outputLib}/lib"
+
+    # Install the swiftmodule.
+    cp -v swift/*.swiftmodule "''${!outputDev}/lib/swift/${swiftPlatform}"
+
+    # Install CMake config file for the Swift Compiler Driver library.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftDriver"
+    substitute ${./files/SwiftDriverConfig.cmake} "''${!outputDev}/lib/cmake/SwiftDriver/SwiftDriverConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@dev@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${swiftPlatform}
+  ''
+  # For some reason, these rpaths get dropped during installation phase on Linux.
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    for f in "$out/bin/"* "$lib/lib/"*; do
+      if isELF "$f"; then
+        patchelf --add-rpath ${
+          lib.escapeShellArg (
+            lib.makeLibraryPath [
+              swift-argument-parser
+              swift-tools-support-core
+              swift-llbuild
+            ]
+          )
+        } "$f"
+        patchelf --force-rpath "$f" # Otherwise, libswiftSynchronization.so won’t be found.
+      fi
+    done
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.tests = lib.packagesFromDirectoryRecursive {
+    inherit callPackage;
+    directory = ./tests;
+  };
+
+  meta = {
+    mainProgram = "swift-driver";
+    homepage = "https://github.com/swiftlang/swift-driver";
+    description = "Swift compiler driver written in Swift";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..c9dc0c73c8ac
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0001-gnu-install-dirs.patch
@@ -0,0 +1,56 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 7 Sep 2026 19:24:07 -0400
+Subject: [PATCH 1/4] gnu-install-dirs
+
+---
+ Sources/SwiftDriver/CMakeLists.txt          | 6 +++---
+ Sources/SwiftDriverExecution/CMakeLists.txt | 6 +++---
+ Sources/SwiftOptions/CMakeLists.txt         | 6 +++---
+ 3 files changed, 9 insertions(+), 9 deletions(-)
+
+diff --git a/Sources/SwiftDriver/CMakeLists.txt b/Sources/SwiftDriver/CMakeLists.txt
+index d6594845..fb30f2bf 100644
+--- a/Sources/SwiftDriver/CMakeLists.txt
++++ b/Sources/SwiftDriver/CMakeLists.txt
+@@ -140,6 +140,6 @@ set_target_properties(SwiftDriver PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})
+ 
+ install(TARGETS SwiftDriver
+-  ARCHIVE DESTINATION lib
+-  LIBRARY DESTINATION lib
+-  RUNTIME DESTINATION bin)
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
+diff --git a/Sources/SwiftDriverExecution/CMakeLists.txt b/Sources/SwiftDriverExecution/CMakeLists.txt
+index c42a4dec..91c9bc12 100644
+--- a/Sources/SwiftDriverExecution/CMakeLists.txt
++++ b/Sources/SwiftDriverExecution/CMakeLists.txt
+@@ -26,6 +26,6 @@ set_target_properties(SwiftDriverExecution PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})
+ 
+ install(TARGETS SwiftDriverExecution
+-  ARCHIVE DESTINATION lib
+-  LIBRARY DESTINATION lib
+-  RUNTIME DESTINATION bin)
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
+diff --git a/Sources/SwiftOptions/CMakeLists.txt b/Sources/SwiftOptions/CMakeLists.txt
+index c6262682..d4dbbcc3 100644
+--- a/Sources/SwiftOptions/CMakeLists.txt
++++ b/Sources/SwiftOptions/CMakeLists.txt
+@@ -25,6 +25,6 @@ set_target_properties(SwiftOptions PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})
+ 
+ install(TARGETS SwiftOptions
+-  ARCHIVE DESTINATION lib
+-  LIBRARY DESTINATION lib
+-  RUNTIME DESTINATION bin)
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0002-Match-SwiftPM-products-when-building-with-CMake.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0002-Match-SwiftPM-products-when-building-with-CMake.patch
new file mode 100644
index 000000000000..5260a2d00025
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0002-Match-SwiftPM-products-when-building-with-CMake.patch
@@ -0,0 +1,59 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 7 Sep 2026 19:24:08 -0400
+Subject: [PATCH 2/4] Match SwiftPM products when building with CMake
+
+Adjust the built libraries to match the way SwiftPM would build the
+Swift Compiler Driver.
+---
+ Sources/SwiftDriverExecution/CMakeLists.txt | 7 +------
+ Sources/SwiftOptions/CMakeLists.txt         | 7 +------
+ 2 files changed, 2 insertions(+), 12 deletions(-)
+
+diff --git a/Sources/SwiftDriverExecution/CMakeLists.txt b/Sources/SwiftDriverExecution/CMakeLists.txt
+index 91c9bc12..17adca61 100644
+--- a/Sources/SwiftDriverExecution/CMakeLists.txt
++++ b/Sources/SwiftDriverExecution/CMakeLists.txt
+@@ -6,7 +6,7 @@
+ # See http://swift.org/LICENSE.txt for license information
+ # See http://swift.org/CONTRIBUTORS.txt for Swift project authors
+ 
+-add_library(SwiftDriverExecution
++add_library(SwiftDriverExecution STATIC
+   llbuild.swift
+   MultiJobExecutor.swift
+   SwiftDriverExecutor.swift)
+@@ -24,8 +24,3 @@ set_property(GLOBAL APPEND PROPERTY SWIFTDRIVER_EXPORTS SwiftDriverExecution)
+ # NOTE: workaround for CMake not setting up include flags yet
+ set_target_properties(SwiftDriverExecution PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})
+-
+-install(TARGETS SwiftDriverExecution
+-  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
+-  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
+-  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
+diff --git a/Sources/SwiftOptions/CMakeLists.txt b/Sources/SwiftOptions/CMakeLists.txt
+index d4dbbcc3..4dea39d6 100644
+--- a/Sources/SwiftOptions/CMakeLists.txt
++++ b/Sources/SwiftOptions/CMakeLists.txt
+@@ -6,7 +6,7 @@
+ # See http://swift.org/LICENSE.txt for license information
+ # See http://swift.org/CONTRIBUTORS.txt for Swift project authors
+ 
+-add_library(SwiftOptions
++add_library(SwiftOptions STATIC
+   DriverKind.swift
+   Option.swift
+   OptionTable.swift
+@@ -23,8 +23,3 @@ set_property(GLOBAL APPEND PROPERTY SWIFTDRIVER_EXPORTS SwiftOptions)
+ # NOTE: workaround for CMake not setting up include flags yet
+ set_target_properties(SwiftOptions PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})
+-
+-install(TARGETS SwiftOptions
+-  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
+-  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
+-  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}")
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0003-Search-PATH-for-subcommands.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0003-Search-PATH-for-subcommands.patch
new file mode 100644
index 000000000000..d2abcc88a979
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0003-Search-PATH-for-subcommands.patch
@@ -0,0 +1,40 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 7 Sep 2026 19:24:08 -0400
+Subject: [PATCH 3/4] Search PATH for subcommands
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+This aligns Swift Driver with the legacy/C++ frontend’s behavior when
+searching for subcommands.
+---
+ Sources/swift-driver/main.swift | 9 +++------
+ 1 file changed, 3 insertions(+), 6 deletions(-)
+
+diff --git a/Sources/swift-driver/main.swift b/Sources/swift-driver/main.swift
+index d34ee811..ea3f5607 100644
+--- a/Sources/swift-driver/main.swift
++++ b/Sources/swift-driver/main.swift
+@@ -120,15 +120,12 @@ do {
+   if case .subcommand(let subcommand) = mode {
+     // We are running as a subcommand, try to find the subcommand adjacent to the executable we are running as.
+     // If we didn't find the tool there, let the OS search for it.
+-    let subcommandPath: AbsolutePath?
+-    if let executablePath = Process.findExecutable(CommandLine.arguments[0]) {
++    let executablePath = try Process.findExecutable(ProcessInfo.processInfo.arguments[0]).map {
+       // Attempt to resolve the executable symlink in order to be able to
+       // resolve compiler-adjacent library locations.
+-      subcommandPath = try TSCBasic.resolveSymlinks(executablePath).parentDirectory.appending(component: subcommand)
+-    } else {
+-      subcommandPath = Process.findExecutable(subcommand)
++      try TSCBasic.resolveSymlinks($0).parentDirectory
+     }
+-
++    let subcommandPath = Process.findExecutable(subcommand, workingDirectory: executablePath)
+     guard let subcommandPath = subcommandPath,
+           localFileSystem.exists(subcommandPath) else {
+       throw Driver.Error.unknownOrMissingSubcommand(subcommand, nil)
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch
new file mode 100644
index 000000000000..eab86d85e61d
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/patches/0004-Help-the-repl-find-the-stdlib-in-Nixpkgs.patch
@@ -0,0 +1,30 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 7 Sep 2026 19:24:08 -0400
+Subject: [PATCH 4/4] Help the repl find the stdlib in Nixpkgs
+
+The stdlib is located at `lib` instead of `lib/swift/<platform>`, but
+`swift repl` only searches the latter for it.
+---
+ Sources/SwiftDriver/Jobs/ReplJob.swift | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/Sources/SwiftDriver/Jobs/ReplJob.swift b/Sources/SwiftDriver/Jobs/ReplJob.swift
+index e7ff7999..d3f75ff2 100644
+--- a/Sources/SwiftDriver/Jobs/ReplJob.swift
++++ b/Sources/SwiftDriver/Jobs/ReplJob.swift
+@@ -25,6 +25,11 @@ extension Driver {
+     )
+     try commandLine.appendAll(.framework, .L, from: &parsedOptions)
+ 
++    // Nixpkgs puts Swift libraries in `lib` instead of `lib/swift/<platform>`. Help `swift repl` find the stdlib there.
++    let toolchainPath = try toolchain.resolvedTool(.swiftCompiler).path.parentDirectory.parentDirectory
++    let libPath = toolchainPath.appending(component: "lib")
++    commandLine.append(contentsOf: [.flag("-L"), .path(.absolute(libPath))])
++
+     // Squash important frontend options into a single argument for LLDB.
+     let lldbCommandLine: [Job.ArgTemplate] = [.squashedArgumentList(option: "--repl=", args: commandLine)]
+     return Job(
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/tests/not-in-toolchain/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/tests/not-in-toolchain/package.nix
new file mode 100644
index 000000000000..8c90fc510197
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/tests/not-in-toolchain/package.nix
@@ -0,0 +1,18 @@
+{
+  runCommand,
+  swift,
+  swiftpm,
+  swift_release,
+}:
+
+runCommand "swift-driver-test-not-in-toolchain"
+  {
+    nativeBuildInputs = [
+      swift
+      swiftpm
+    ];
+  }
+  ''
+    swift package --version | grep "Swift Package Manager - Swift ${swift_release}"
+    touch "$out"
+  ''
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/tests/swift-not-on-path/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/tests/swift-not-on-path/package.nix
new file mode 100644
index 000000000000..bebce0932044
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-driver/tests/swift-not-on-path/package.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  runCommand,
+  swift,
+}:
+
+runCommand "swift-driver-test-swift-not-on-path" { } ''
+  PATH= ${lib.getExe swift} help --help | grep "USAGE: swift-help"
+  touch "$out"
+''
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index c913713fd7a3..87d0e53f4e5a 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -11,6 +11,9 @@
   "swift-corelibs-libdispatch": {
     "hash": "sha256-Tu2G9FAP4q1xgM1n9q17T6VrqJ3tv8RezyUex38yNds="
   },
+  "swift-driver": {
+    "hash": "sha256-CZYqUadpAsAUnCTZElobZS9nlMfCuHiMnac3o0k7hnI="
+  },
   "swift-experimental-string-processing": {
     "hash": "sha256-WtLLqdvYTmLWSS5q42b8yXFrJcC+dUy4uTuCeIflRFs="
   },
