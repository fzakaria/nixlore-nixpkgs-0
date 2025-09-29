From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] swiftPackages.swiftpm: fix patches that no longer apply cleanly
Date: Mon, 29 Sep 2025 20:19:58 +0000
Message-ID: <447292.patch.483fd74afca4@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292/commits/483fd74afca44964581725619f9228226d1256c4
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/swiftpm/default.nix       |  2 +-
 .../swiftpm/patches/cmake-disable-rpath.patch |  8 +--
 .../swiftpm/patches/disable-index-store.patch |  6 +--
 .../swiftpm/patches/disable-sandbox.patch     | 12 +++--
 .../swiftpm/patches/disable-xctest.patch      | 31 ++----------
 .../swift/swiftpm/patches/fix-clang-cxx.patch | 49 ++++++++++---------
 .../swiftpm/patches/fix-stdlib-path.patch     |  4 +-
 7 files changed, 50 insertions(+), 62 deletions(-)

diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
index 0c4a36460ca4..0ec4409dddf6 100644
--- a/pkgs/development/compilers/swift/swiftpm/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/default.nix
@@ -58,7 +58,7 @@ let
       substituteInPlace Sources/PackageModel/UserToolchain.swift \
         --replace-fail \
           'librariesPath = applicationPath.parentDirectory' \
-          "librariesPath = AbsolutePath(\"$out\")"
+          "librariesPath = try AbsolutePath(validating: \"$out\")"
 
       # Fix case-sensitivity issues.
       # Upstream PR: https://github.com/apple/swift-package-manager/pull/6500
diff --git a/pkgs/development/compilers/swift/swiftpm/patches/cmake-disable-rpath.patch b/pkgs/development/compilers/swift/swiftpm/patches/cmake-disable-rpath.patch
index 9aeba452f9e8..f5997fa7ce5b 100644
--- a/pkgs/development/compilers/swift/swiftpm/patches/cmake-disable-rpath.patch
+++ b/pkgs/development/compilers/swift/swiftpm/patches/cmake-disable-rpath.patch
@@ -2,10 +2,10 @@ Disable rpath for the bootstrap build with CMake.
 
 --- a/Sources/PackageDescription/CMakeLists.txt
 +++ b/Sources/PackageDescription/CMakeLists.txt
-@@ -31,14 +31,11 @@ if(CMAKE_HOST_SYSTEM_NAME STREQUAL Darwin)
-   set(SWIFT_INTERFACE_PATH ${CMAKE_BINARY_DIR}/pm/ManifestAPI/PackageDescription.swiftinterface)
-   target_compile_options(PackageDescription PUBLIC
-     $<$<COMPILE_LANGUAGE:Swift>:-emit-module-interface-path$<SEMICOLON>${SWIFT_INTERFACE_PATH}>)
+@@ -27,14 +27,11 @@
+   $<$<COMPILE_LANGUAGE:Swift>:-package-description-version$<SEMICOLON>999.0>)
+ 
+ if(CMAKE_HOST_SYSTEM_NAME STREQUAL Darwin)
 -  target_link_options(PackageDescription PRIVATE
 -    "SHELL:-Xlinker -install_name -Xlinker @rpath/libPackageDescription.dylib")
  endif()
diff --git a/pkgs/development/compilers/swift/swiftpm/patches/disable-index-store.patch b/pkgs/development/compilers/swift/swiftpm/patches/disable-index-store.patch
index bef8d43a0dbc..ca701ae32543 100644
--- a/pkgs/development/compilers/swift/swiftpm/patches/disable-index-store.patch
+++ b/pkgs/development/compilers/swift/swiftpm/patches/disable-index-store.patch
@@ -4,9 +4,9 @@ Clang. Make it opt-in by default.
 (It is assumed the `target.type == test` check is for Xcode support, because
 there is no evidence of it in swift-corelibs-xctest.)
 
---- a/Sources/Build/BuildPlan.swift
-+++ b/Sources/Build/BuildPlan.swift
-@@ -103,14 +103,7 @@ extension BuildParameters {
+--- a/Sources/Build/BuildPlan/BuildPlan.swift
++++ b/Sources/Build/BuildPlan/BuildPlan.swift
+@@ -111,14 +111,7 @@
          case .off:
              addIndexStoreArguments = false
          case .auto:
diff --git a/pkgs/development/compilers/swift/swiftpm/patches/disable-sandbox.patch b/pkgs/development/compilers/swift/swiftpm/patches/disable-sandbox.patch
index 0c76d59f9dfb..b83e16e3c78f 100644
--- a/pkgs/development/compilers/swift/swiftpm/patches/disable-sandbox.patch
+++ b/pkgs/development/compilers/swift/swiftpm/patches/disable-sandbox.patch
@@ -2,13 +2,18 @@ Nix may already sandbox the build, in which case sandbox_apply will fail.
 
 --- a/Sources/Basics/Sandbox.swift
 +++ b/Sources/Basics/Sandbox.swift
-@@ -33,12 +33,14 @@ public enum Sandbox {
-         readOnlyDirectories: [AbsolutePath] = []
+@@ -57,6 +57,8 @@
+         allowNetworkConnections: [SandboxNetworkPermission] = []
      ) throws -> [String] {
          #if os(macOS)
 +        let env = ProcessInfo.processInfo.environment
 +        if env["NIX_BUILD_TOP"] == nil || env["IN_NIX_SHELL"] != nil {
-         let profile = try macOSSandboxProfile(strictness: strictness, writableDirectories: writableDirectories, readOnlyDirectories: readOnlyDirectories)
+         let profile = try macOSSandboxProfile(
+             fileSystem: fileSystem,
+             strictness: strictness,
+@@ -65,10 +67,10 @@
+             allowNetworkConnections: allowNetworkConnections
+         )
          return ["/usr/bin/sandbox-exec", "-p", profile] + command
 -        #else
 +        }
@@ -19,3 +24,4 @@ Nix may already sandbox the build, in which case sandbox_apply will fail.
      }
  
      /// Basic strictness level of a sandbox applied to a command line.
+
diff --git a/pkgs/development/compilers/swift/swiftpm/patches/disable-xctest.patch b/pkgs/development/compilers/swift/swiftpm/patches/disable-xctest.patch
index b587393dc2a2..71aca0071e83 100644
--- a/pkgs/development/compilers/swift/swiftpm/patches/disable-xctest.patch
+++ b/pkgs/development/compilers/swift/swiftpm/patches/disable-xctest.patch
@@ -3,35 +3,12 @@ command-line runner available, so disable support.
 
 --- a/Sources/Commands/Utilities/TestingSupport.swift
 +++ b/Sources/Commands/Utilities/TestingSupport.swift
-@@ -72,7 +72,7 @@ enum TestingSupport {
-     /// - Returns: Array of TestSuite
-     static func getTestSuites(fromTestAt path: AbsolutePath, swiftTool: SwiftTool, enableCodeCoverage: Bool, sanitizers: [Sanitizer]) throws -> [TestSuite] {
+@@ -105,7 +105,7 @@
+     ) throws -> [TestSuite] {
          // Run the correct tool.
+         var args = [String]()
 -        #if os(macOS)
 +        #if false
          let data: String = try withTemporaryFile { tempFile in
-             let args = [try Self.xctestHelperPath(swiftTool: swiftTool).pathString, path.pathString, tempFile.path.pathString]
+             args = [try Self.xctestHelperPath(swiftTool: swiftTool).pathString, path.pathString, tempFile.path.pathString]
              var env = try Self.constructTestEnvironment(
---- a/Sources/swiftpm-xctest-helper/main.swift
-+++ b/Sources/swiftpm-xctest-helper/main.swift
-@@ -11,8 +11,11 @@
- //===----------------------------------------------------------------------===//
- 
- #if os(macOS)
--import XCTest
- import func Darwin.C.exit
-+print("Not supported in Nix.")
-+exit(1)
-+#if false
-+import XCTest
- 
- /// A helper tool to get list of tests from a XCTest Bundle on macOS.
- ///
-@@ -134,6 +137,7 @@ do {
-     exit(1)
- }
- 
-+#endif // nix
- #else
- 
- #if os(Windows)
diff --git a/pkgs/development/compilers/swift/swiftpm/patches/fix-clang-cxx.patch b/pkgs/development/compilers/swift/swiftpm/patches/fix-clang-cxx.patch
index 93c43c664ed3..877337924bbe 100644
--- a/pkgs/development/compilers/swift/swiftpm/patches/fix-clang-cxx.patch
+++ b/pkgs/development/compilers/swift/swiftpm/patches/fix-clang-cxx.patch
@@ -2,20 +2,20 @@ Swiftpm may invoke clang, not clang++, to compile C++. Our cc-wrapper also
 doesn't pick up the arguments that enable C++ compilation in this case. Patch
 swiftpm to properly invoke clang++.
 
---- a/Sources/Build/BuildPlan.swift
-+++ b/Sources/Build/BuildPlan.swift
-@@ -2089,7 +2089,7 @@ public class BuildPlan: SPMBuildCore.BuildPlan {
+--- a/Sources/Build/BuildPlan/BuildPlan+Product.swift
++++ b/Sources/Build/BuildPlan/BuildPlan+Product.swift
+@@ -53,7 +53,7 @@
          for target in dependencies.staticTargets {
              if case let target as ClangTarget = target.underlyingTarget, target.isCXX {
-                 if buildParameters.hostTriple.isDarwin() {
+                 if buildParameters.targetTriple.isDarwin() {
 -                    buildProduct.additionalFlags += ["-lc++"]
 +                    buildProduct.additionalFlags += ["-lc++", "-lc++abi"]
-                 } else if buildParameters.hostTriple.isWindows() {
+                 } else if buildParameters.targetTriple.isWindows() {
                      // Don't link any C++ library.
                  } else {
---- a/Sources/Build/LLBuildManifestBuilder.swift
-+++ b/Sources/Build/LLBuildManifestBuilder.swift
-@@ -786,7 +786,7 @@ extension LLBuildManifestBuilder {
+--- a/Sources/Build/BuildManifest/LLBuildManifestBuilder+Clang.swift
++++ b/Sources/Build/BuildManifest/LLBuildManifestBuilder+Clang.swift
+@@ -97,7 +97,7 @@
  
              args += ["-c", path.source.pathString, "-o", path.object.pathString]
  
@@ -46,7 +46,7 @@ swiftpm to properly invoke clang++.
  
      private let environment: EnvironmentVariables
  
-@@ -196,29 +196,31 @@ public final class UserToolchain: Toolchain {
+@@ -262,33 +262,35 @@
      }
  
      /// Returns the path to clang compiler tool.
@@ -59,20 +59,24 @@ swiftpm to properly invoke clang++.
          }
  
          // Check in the environment variable first.
--        if let toolPath = UserToolchain.lookup(variable: "CC", searchPaths: self.envSearchPaths, environment: environment) {
++        let envVar = isCXX ? "CXX" : "CC"
+         if let toolPath = UserToolchain.lookup(
+-            variable: "CC",
++            variable: envVar,
+             searchPaths: self.envSearchPaths,
+             environment: environment
+         ) {
 -            self._clangCompiler = toolPath
-+        let envVar = isCXX ? "CXX" : "CC";
-+        if let toolPath = UserToolchain.lookup(variable: envVar, searchPaths: self.envSearchPaths, environment: environment) {
 +            self._clangCompiler[isCXX] = toolPath
              return toolPath
          }
  
          // Then, check the toolchain.
-+        let tool = isCXX ? "clang++" : "clang";
++        let tool = isCXX ? "clang++" : "clang"
          do {
--            if let toolPath = try? UserToolchain.getTool("clang", binDir: self.destination.toolchainBinDir) {
+-            if let toolPath = try? UserToolchain.getTool("clang", binDirectories: self.swiftSDK.toolset.rootPaths) {
 -                self._clangCompiler = toolPath
-+            if let toolPath = try? UserToolchain.getTool(tool, binDir: self.destination.binDir) {
++            if let toolPath = try? UserToolchain.getTool(tool, binDirectories: self.swiftSDK.toolset.rootPaths) {
 +                self._clangCompiler[isCXX] = toolPath
                  return toolPath
              }
@@ -86,8 +90,9 @@ swiftpm to properly invoke clang++.
          return toolPath
      }
  
---- a/Sources/SPMBuildCore/BuildParameters.swift
-+++ b/Sources/SPMBuildCore/BuildParameters.swift
+
+--- a/Sources/SPMBuildCore/BuildParameters/BuildParameters.swift
++++ b/Sources/SPMBuildCore/BuildParameters/BuildParameters.swift
 @@ -394,7 +394,7 @@ private struct _Toolchain: Encodable {
      public func encode(to encoder: Encoder) throws {
          var container = encoder.container(keyedBy: CodingKeys.self)
@@ -110,12 +115,12 @@ swiftpm to properly invoke clang++.
          settings["LIBRARY_SEARCH_PATHS"] = "$(inherited) \(try buildParameters.toolchain.toolchainLibDir.pathString)"
 --- a/Tests/BuildTests/MockBuildTestHelper.swift
 +++ b/Tests/BuildTests/MockBuildTestHelper.swift
-@@ -23,7 +23,7 @@ struct MockToolchain: PackageModel.Toolchain {
-     #else
-     let extraFlags = BuildFlags(cxxCompilerFlags: ["-lstdc++"])
-     #endif
+@@ -36,7 +36,7 @@
+     let extraFlags = PackageModel.BuildFlags()
+     let installedSwiftPMConfiguration = InstalledSwiftPMConfiguration.default
+ 
 -    func getClangCompiler() throws -> AbsolutePath {
 +    func getClangCompiler(isCXX: Bool) throws -> AbsolutePath {
-         return AbsolutePath(path: "/fake/path/to/clang")
+         return "/fake/path/to/clang"
      }
  
diff --git a/pkgs/development/compilers/swift/swiftpm/patches/fix-stdlib-path.patch b/pkgs/development/compilers/swift/swiftpm/patches/fix-stdlib-path.patch
index 6c9c21cfb98e..68698cafcdf6 100644
--- a/pkgs/development/compilers/swift/swiftpm/patches/fix-stdlib-path.patch
+++ b/pkgs/development/compilers/swift/swiftpm/patches/fix-stdlib-path.patch
@@ -9,7 +9,7 @@ necessary for back-deployment of some features.
      public var macosSwiftStdlib: AbsolutePath {
          get throws {
 +            if swiftCompilerPath.pathString.starts(with: "@storeDir@") {
-+                return AbsolutePath("@swiftLib@/lib/swift/macosx")
++                return try AbsolutePath(validating: "@swiftLib@/lib/swift/macosx")
 +            }
              return try AbsolutePath(validating: "../../lib/swift/macosx", relativeTo: resolveSymlinks(swiftCompilerPath))
          }
@@ -18,7 +18,7 @@ necessary for back-deployment of some features.
      public var toolchainLibDir: AbsolutePath {
          get throws {
 +            if swiftCompilerPath.pathString.starts(with: "@storeDir@") {
-+                return AbsolutePath("@swiftLib@/lib")
++                return try AbsolutePath(validating: "@swiftLib@/lib")
 +            }
              // FIXME: Not sure if it's better to base this off of Swift compiler or our own binary.
              return try AbsolutePath(validating: "../../lib", relativeTo: resolveSymlinks(swiftCompilerPath))
