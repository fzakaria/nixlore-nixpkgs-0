From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftpm: fix Swift Testing on Darwin
Date: Mon, 12 Oct 2026 16:37:15 +0000
Message-ID: <573273.patch.904628dc14a7@nixpkgs.nixlore.dev>
In-Reply-To: <573273@nixpkgs.nixlore.dev>
References: <573273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573273/commits/904628dc14a7c68fa70bd3afb11741d50623c500
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift/by-name/sw/swiftpm/package.nix      |  4 ++
 .../patches/0012-darwin-testing-helper.patch  | 29 +++++++++
 .../swiftpm/tests/swift-testing/package.nix   | 61 +++++++++++++++++++
 .../tests/swift-testing/src/Package.swift     |  8 +++
 .../swift-testing/src/Tests/SmokeTests.swift  |  5 ++
 5 files changed, 107 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-darwin-testing-helper.patch
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/package.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/src/Tests/SmokeTests.swift

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
index 3f879b94da5e..b41423eb8544 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
@@ -90,6 +90,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/swiftlang/swift-package-manager/commit/e1910f814cc1be40c709c3987a29488b9bee2f92.patch?full_index=1";
       hash = "sha256-4Ew/cKlk+Zn8cIQvh0jQy4Fz+xGYBYwch4+SBu1nKpI=";
     })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Include the Darwin testing helper in the CMake-built package.
+    ./patches/0012-darwin-testing-helper.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-darwin-testing-helper.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-darwin-testing-helper.patch
new file mode 100644
index 000000000000..dcf6db96301d
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0012-darwin-testing-helper.patch
@@ -0,0 +1,29 @@
+Build and install the Darwin testing helper for the CMake-based package.
+
+Upstream supports CMake builds on macOS only for bootstrapping. Nixpkgs
+distributes the CMake-built tools, so include the helper required to run
+Swift Testing tests.
+
+https://github.com/swiftlang/swift-package-manager/issues/10600
+
+--- a/Sources/CMakeLists.txt
++++ b/Sources/CMakeLists.txt
+@@ -49,3 +49,7 @@
+ add_subdirectory(XCBuildSupport)
+ add_subdirectory(SwiftBuildSupport)
+ add_subdirectory(tsan_utils)
++
++if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
++  add_subdirectory(swiftpm-testing-helper)
++endif()
+--- /dev/null
++++ b/Sources/swiftpm-testing-helper/CMakeLists.txt
+@@ -0,0 +1,8 @@
++add_executable(swiftpm-testing-helper
++  Entrypoint.swift)
++
++target_compile_options(swiftpm-testing-helper PRIVATE
++  -parse-as-library)
++
++install(TARGETS swiftpm-testing-helper
++  RUNTIME DESTINATION "${CMAKE_INSTALL_LIBEXECDIR}/swift/pm")
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/package.nix
new file mode 100644
index 000000000000..3d93c865f69b
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  swift,
+  swiftpm,
+}:
+
+stdenv.mkDerivation {
+  name = "test-swiftpm-swift-testing";
+  src = ./src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
+
+  postPatch = ''
+    substituteInPlace Package.swift \
+      --replace-fail '@darwinMinVersion@' '${stdenv.hostPlatform.darwinMinVersion}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    flagsArray=()
+    concatTo flagsArray swiftpmFlags swiftpmFlagsArray
+    testFlags=(
+      --disable-sandbox --disable-xctest
+      -j "$NIX_BUILD_CORES"
+      -Xswiftc -module-cache-path -Xswiftc "$NIX_BUILD_TOP/module-cache"
+      "''${flagsArray[@]}"
+    )
+
+    # No custom toolset: SwiftPM must locate its installed helper itself.
+    swift test "''${testFlags[@]}" > success.log 2>&1 || { cat success.log; exit 1; }
+    grep -F 'Test run with 1 test' success.log
+
+    # Verify that the helper also propagates a failing test's exit status.
+    substituteInPlace Tests/SmokeTests.swift --replace-fail '2 + 2 == 4' '2 + 2 == 5'
+    if swift test "''${testFlags[@]}" > failure.log 2>&1; then
+      cat failure.log
+      echo "Swift Testing unexpectedly accepted a failing test" >&2
+      exit 1
+    fi
+    grep -F 'Expectation failed' failure.log
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    cp success.log failure.log "$out/"
+    runHook postInstall
+  '';
+
+  meta.platforms = lib.platforms.darwin;
+}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/src/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/src/Package.swift
new file mode 100644
index 000000000000..1bc45efbb121
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/src/Package.swift
@@ -0,0 +1,8 @@
+// swift-tools-version: 6.2
+import PackageDescription
+
+let package = Package(
+    name: "SwiftTestingSmokeTest",
+    platforms: [.macOS("@darwinMinVersion@")],
+    targets: [.testTarget(name: "SmokeTests", path: "Tests")]
+)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/src/Tests/SmokeTests.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/src/Tests/SmokeTests.swift
new file mode 100644
index 000000000000..571084b007ee
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpm/tests/swift-testing/src/Tests/SmokeTests.swift
@@ -0,0 +1,5 @@
+import Testing
+
+@Test func smokeTest() {
+    #expect(2 + 2 == 4)
+}
