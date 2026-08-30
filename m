From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] swiftPackages_ng.swift: add tests
Date: Sun, 30 Aug 2026 03:43:10 +0000
Message-ID: <557896.patch.3a44ae2ba8a6@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/3a44ae2ba8a6d360a8b1502f3bd9a4d63b85095b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Port over cxx-interop-test from the Swift 5.10.1 implementation and
  also add support for testing using Swift from C++;
- Add tests for the repl and scripting;
- Add tests for features that impact macOS such as Swift Differentiation
  (dropped from macOS 26.4) and Foundation Macros; and
- Add tests for Swift Testing to confirm it works.
---
 .../swift_ng/by-name/sw/swift/package.nix     |  5 +++
 .../sw/swift/tests/cxx-interop/package.nix    | 31 ++++++++++++++++++
 .../sw/swift/tests/cxx-interop/src/Makefile   | 11 +++++++
 .../swift/tests/cxx-interop/src/Package.swift | 19 +++++++++++
 .../cxx-interop/src/Sources/SwiftStruct.swift |  9 ++++++
 .../tests/cxx-interop/src/Sources/main.swift  |  3 ++
 .../sw/swift/tests/cxx-interop/src/main.cpp   |  8 +++++
 .../swift/tests/differentiation/package.nix   | 27 ++++++++++++++++
 .../tests/differentiation/src/Package.swift   | 13 ++++++++
 .../differentiation/src/Sources/main.swift    | 10 ++++++
 .../swift/tests/foundation-macros/package.nix | 26 +++++++++++++++
 .../tests/foundation-macros/src/Package.swift | 14 ++++++++
 .../foundation-macros/src/Sources/main.swift  | 14 ++++++++
 .../by-name/sw/swift/tests/repl/package.nix   | 23 +++++++++++++
 .../sw/swift/tests/scripting/package.nix      | 14 ++++++++
 .../sw/swift/tests/scripting/script.swift     | 17 ++++++++++
 .../sw/swift/tests/swift-testing/package.nix  | 32 +++++++++++++++++++
 .../tests/swift-testing/src/Package.swift     | 18 +++++++++++
 .../swift-testing/src/Sources/Hello.swift     |  5 +++
 .../swift-testing/src/Tests/HelloTests.swift  | 14 ++++++++
 20 files changed, 313 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Makefile
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Sources/SwiftStruct.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Sources/main.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/main.cpp
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/src/Sources/main.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/src/Sources/main.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/repl/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/scripting/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/scripting/script.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Sources/Hello.swift
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Tests/HelloTests.swift

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index 8fdd03b0723e..a195f9429a4b 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -2,6 +2,7 @@
   lib,
   apple-sdk_14,
   apple-sdk_26,
+  callPackage,
   llvmPackages,
   llvmPackages_upstream,
   patchelf,
@@ -223,6 +224,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit swiftc swift-driver;
+    tests = lib.packagesFromDirectoryRecursive {
+      inherit callPackage;
+      directory = ./tests;
+    };
   };
 
   meta = {
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/package.nix
new file mode 100644
index 000000000000..3a772f5ac7fa
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  swift,
+  swiftpm,
+}:
+
+stdenv.mkDerivation {
+  name = "swift-test-cxx-interop";
+
+  src = ./src;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  buildPhase = ''
+    swiftpmBuildPhase
+    make
+  '';
+
+  installPhase = ''
+    swift run -c release CxxInteropTest | grep 'Hello, Swift!'
+    ./SwiftToCxxInteropTest | grep 'Hello, C++!'
+    touch "$out"
+  '';
+
+  __structuredAttrs = true;
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Makefile b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Makefile
new file mode 100644
index 000000000000..90139e6b3ef3
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Makefile
@@ -0,0 +1,11 @@
+.PHONY: all
+all: SwiftToCxxInteropTest
+
+SwiftStruct.o Check-SwiftStruct.h: Sources/SwiftStruct.swift
+	swiftc -parse-as-library -emit-clang-header-path Check-SwiftStruct.h -module-name Check -cxx-interoperability-mode=default $^ -c -o SwiftStruct.o
+
+main.o: main.cpp Check-SwiftStruct.h
+	clang++ $< -c -o $@
+
+SwiftToCxxInteropTest: main.o SwiftStruct.o
+	swiftc $^ -o $@
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Package.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Package.swift
new file mode 100644
index 000000000000..2ec53f023be8
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Package.swift
@@ -0,0 +1,19 @@
+// swift-tools-version: 5.10
+
+import PackageDescription
+
+let package = Package(
+    name: "CxxInteropTest",
+    products: [
+        .executable(name: "CxxInteropTest", targets: ["CxxInteropTest"])
+    ],
+    targets: [
+        .executableTarget(
+            name: "CxxInteropTest",
+            path: "Sources",
+            swiftSettings: [
+                .interoperabilityMode(.Cxx)
+            ]
+        )
+    ]
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Sources/SwiftStruct.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Sources/SwiftStruct.swift
new file mode 100644
index 000000000000..cdadd6b97f34
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Sources/SwiftStruct.swift
@@ -0,0 +1,9 @@
+import CxxStdlib
+
+public struct SwiftStruct {
+    public let hello: std.string
+
+    public init(hello: std.string) {
+        self.hello = hello
+    }
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Sources/main.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Sources/main.swift
new file mode 100644
index 000000000000..1e89c7a14867
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/Sources/main.swift
@@ -0,0 +1,3 @@
+let swiftStruct = SwiftStruct(hello: "Hello, Swift!")
+let cxxHello = swiftStruct.hello
+print(String(cxxHello))
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/main.cpp b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/main.cpp
new file mode 100644
index 000000000000..24d12e48c9ca
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/cxx-interop/src/main.cpp
@@ -0,0 +1,8 @@
+#include <iostream>
+
+#include "Check-SwiftStruct.h"
+
+int main() {
+    auto swiftStruct = Check::SwiftStruct::init("Hello, C++!");
+    std::cout << swiftStruct.getHello() << std::endl;
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/package.nix
new file mode 100644
index 000000000000..8b45cc36728f
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/package.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  swift,
+  swiftpm,
+}:
+
+# Test that Swift Differentiation works. This test is particularly important for Darwin because the
+# Swift Differentiation dylib is no longer distributed with macOS (as of 26.4).
+stdenv.mkDerivation {
+  name = "swift-test-differentiation";
+
+  src = ./src;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  installPhase = ''
+    swift run -c release differentiation 4 | grep '8.0'
+    touch "$out"
+  '';
+
+  __structuredAttrs = true;
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/src/Package.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/src/Package.swift
new file mode 100644
index 000000000000..3c1ca846970f
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/src/Package.swift
@@ -0,0 +1,13 @@
+// swift-tools-version: 6.2
+
+import PackageDescription
+
+let package = Package(
+    name: "differentiation",
+    products: [
+        .executable(name: "differentiation", targets: ["differentiation"])
+    ],
+    targets: [
+        .executableTarget(name: "differentiation", path: "Sources")
+    ]
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/src/Sources/main.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/src/Sources/main.swift
new file mode 100644
index 000000000000..74d86fe609cf
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/differentiation/src/Sources/main.swift
@@ -0,0 +1,10 @@
+import _Differentiation
+
+@differentiable(reverse)
+func f(x: Double) -> Double {
+    return x * x
+}
+
+let m = gradient(at: Double(CommandLine.arguments[1])!, of: f)
+
+print(m)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/package.nix
new file mode 100644
index 000000000000..0e22d74b2b2b
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/package.nix
@@ -0,0 +1,26 @@
+{
+  stdenv,
+  swift,
+  swiftpm,
+}:
+
+# The primary goal of this test is to confirm that the foundation macros built with the toolchain work on Darwin.
+stdenv.mkDerivation {
+  name = "swift-test-foundation-macros";
+
+  src = ./src;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  installPhase = ''
+    swift run -c release foundation-macros | grep 'Hello, foundation macros'
+    touch "$out"
+  '';
+
+  __structuredAttrs = true;
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/src/Package.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/src/Package.swift
new file mode 100644
index 000000000000..99cd2a9934cb
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/src/Package.swift
@@ -0,0 +1,14 @@
+// swift-tools-version: 6.2
+
+import PackageDescription
+
+let package = Package(
+    name: "foundation-macros",
+    platforms: [.macOS("14.0")],
+    products: [
+        .executable(name: "foundation-macros", targets: ["foundation-macros"])
+    ],
+    targets: [
+        .executableTarget(name: "foundation-macros", path: "Sources")
+    ]
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/src/Sources/main.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/src/Sources/main.swift
new file mode 100644
index 000000000000..3e2a66c57b9a
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/foundation-macros/src/Sources/main.swift
@@ -0,0 +1,14 @@
+import Foundation
+
+let wordPred = #Predicate<String> { s in s == "foundation" || s == "macros" }
+
+let words = [
+    "foo",
+    "foundation",
+    "macros",
+    "swift",
+    "world",
+]
+let filtered = try! words.filter(wordPred)
+
+print("Hello, \(filtered.joined(separator: " "))")
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/repl/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/repl/package.nix
new file mode 100644
index 000000000000..09353c38fef2
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/repl/package.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  runCommand,
+  swift,
+}:
+
+# Make sure the REPL works. It’s a bit finicky on Linux.
+runCommand "swift-test-repl"
+  {
+    nativeBuildInputs = [ swift ];
+    meta.badPlatforms = [
+      # Darwin can’t run this test because it requires `debugserver`, which is non-free.
+      # Even if it could use `debugserver`, the build user would need debugging access, which it will not have.
+      lib.systems.inspect.patterns.isDarwin
+    ];
+  }
+  ''
+    swift repl <<EOF | grep "Saying: Hello, Nixpkgs!"
+      func say(message: String) { print("Saying: \(message)") }
+      say(message: "Hello, Nixpkgs!")
+    EOF
+    touch "$out"
+  ''
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/scripting/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/scripting/package.nix
new file mode 100644
index 000000000000..db89075321a9
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/scripting/package.nix
@@ -0,0 +1,14 @@
+{
+  runCommand,
+  swift,
+}:
+
+# Make sure that Swift can load shared libraries and modules when used as a script interpreter.
+runCommand "swift-test-scripting"
+  {
+    nativeBuildInputs = [ swift ];
+  }
+  ''
+    swift ${./script.swift} 10 | grep "Hello, 20.0"
+    touch "$out"
+  ''
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/scripting/script.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/scripting/script.swift
new file mode 100644
index 000000000000..2afe3a9d5fed
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/scripting/script.swift
@@ -0,0 +1,17 @@
+// Both Swift Differentiation and Foundation are used to try to construct a test that can fail on both Darwin
+// and Linux when the required libraries are not available.
+
+import Foundation  // Linked separately from the stdlib on Linux.
+import _Differentiation  // Linked from the Swift stdlib even on Darwin.
+
+@differentiable(reverse)
+func f(x: Double) -> Double {
+    return x * x
+}
+
+let m = gradient(at: Double(CommandLine.arguments[1])!, of: f)
+
+let data = Data("Hello, \(m)".utf8)
+let str = String(decoding: data, as: UTF8.self)
+
+print(str)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/package.nix
new file mode 100644
index 000000000000..a320da544018
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  swift,
+  swiftpm,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  name = "swift-test-swift-testing";
+
+  src = ./src;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    touch "$out"
+  '';
+
+  __structuredAttrs = true;
+
+  meta.badPlatforms = [
+    # This test won’t work on Darwin until XCTest is modified to work on Darwin without requiring Xcode.
+    lib.systems.inspect.patterns.isDarwin
+  ];
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Package.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Package.swift
new file mode 100644
index 000000000000..e707f58c6b29
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Package.swift
@@ -0,0 +1,18 @@
+// swift-tools-version: 6.2
+
+import PackageDescription
+
+let package = Package(
+    name: "test-swift-testing",
+    products: [
+        .library(name: "test-swift-testing", type: .dynamic, targets: ["test-swift-testing"])
+    ],
+    targets: [
+        .target(name: "test-swift-testing", path: "Sources"),
+        .testTarget(
+            name: "test-swift-testing-tests",
+            dependencies: ["test-swift-testing"],
+            path: "Tests"
+        ),
+    ]
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Sources/Hello.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Sources/Hello.swift
new file mode 100644
index 000000000000..1fa85f9560f5
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Sources/Hello.swift
@@ -0,0 +1,5 @@
+struct HelloStruct {
+    let message: String
+
+    func sayHello() -> String { "Hello, \(self.message)" }
+}
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Tests/HelloTests.swift b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Tests/HelloTests.swift
new file mode 100644
index 000000000000..c4fa23805b2c
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/tests/swift-testing/src/Tests/HelloTests.swift
@@ -0,0 +1,14 @@
+import Testing
+
+@testable import test_swift_testing
+
+@Suite struct HelloStructTests {
+    @Test func itSaysHello() {
+        let expected = "Hello, Nixpkgs!"
+
+        let s = HelloStruct(message: "Nixpkgs!")
+        let result = s.sayHello()
+
+        #expect(result == expected)
+    }
+}
