From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swiftpmUnpackHook: register local packages transitively
Date: Fri, 20 Nov 2026 17:01:13 +0000
Message-ID: <590919.patch.b405d9cd7550@nixpkgs.nixlore.dev>
In-Reply-To: <590919@nixpkgs.nixlore.dev>
References: <590919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590919/commits/b405d9cd7550e7211ffbf33a2f4aa3d2762f301a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../sw/swiftpmUnpackHook/setup-hook.sh        | 22 +++++++---
 .../tests/nested-local-packages/package.nix   | 42 +++++++++++++++++++
 .../src/Local/Inner/Package.swift             | 15 +++++++
 .../src/Local/Inner/Sources/Inner.swift       |  5 +++
 .../src/Local/Outer/Package.swift             | 15 +++++++
 .../src/Local/Outer/Sources/Outer.swift       |  5 +++
 .../src/Package.resolved                      | 14 +++++++
 .../nested-local-packages/src/Package.swift   | 14 +++++++
 .../src/Sources/main.swift                    |  3 ++
 9 files changed, 129 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/package.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Inner/Package.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Inner/Sources/Inner.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Outer/Package.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Outer/Sources/Outer.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Package.resolved
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Sources/main.swift

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
index 021ec35e8513..4cdeb0a0aa1a 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
@@ -1,18 +1,28 @@
 # shellcheck shell=bash
 
+swiftpmDumpLocalPackages() {
+    local manifest dependency
+    manifest=$(swift package --disable-sandbox dump-package --package-path "$1")
+    echo "$manifest"
+    @jq@ --raw-output '.dependencies[] | select(.fileSystem) | .fileSystem[].path' <<< "$manifest" | while read -r dependency; do
+        swiftpmDumpLocalPackages "$dependency"
+    done
+}
+
 swiftpmUnpackDeps() {
     if [ -n "$swiftpmDeps" ]; then
        echo "Unpacking SwiftPM dependencies"
 
        # Set up `workspace-state.json`. Local packages must be added now, or SwiftPM will try to fetch their dependencies.
        mkdir -p "$NIX_BUILD_TOP/$sourceRoot/.build"
-       @jq@ -s --sort-keys --arg build "$NIX_BUILD_TOP/$sourceRoot/.build" '
+       @jq@ --sort-keys --arg build "$NIX_BUILD_TOP/$sourceRoot/.build" \
+         --slurpfile manifests <(swiftpmDumpLocalPackages "$NIX_BUILD_TOP/$sourceRoot") '
            {
                "object": {
-                   "artifacts": (.[0] | .object.artifacts | map(.path = $build + "/" + .path)),
+                   "artifacts": (.object.artifacts | map(.path = $build + "/" + .path)),
                    "dependencies": (
-                       (.[0] | .object.dependencies)
-                       + [ .[1] | .dependencies[] | select(.fileSystem) | .[][] |
+                       .object.dependencies
+                       + ([ $manifests[] | .dependencies[] | select(.fileSystem) | .[][] |
                            {
                                "basedOn": null,
                                "packageRef": {
@@ -27,13 +37,13 @@ swiftpmUnpackDeps() {
                                },
                                "subpath": .identity
                            }
-                       ]
+                       ] | unique_by(.packageRef.identity))
                    ),
                "prebuilts": [ ],
            },
            "version": 7
          }
-       ' "$swiftpmDeps/workspace-state.json" <(swift package --disable-sandbox dump-package --package-path "$NIX_BUILD_TOP/$sourceRoot") \
+       ' "$swiftpmDeps/workspace-state.json" \
          > "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json~"
        mv "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json~" "$NIX_BUILD_TOP/$sourceRoot/.build/workspace-state.json"
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/package.nix
new file mode 100644
index 000000000000..d20eb8c4592a
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  swift,
+  swiftpm,
+  fetchSwiftPMDeps,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "test-swiftpm-nested-local-packages";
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
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) src;
+    name = finalAttrs.name;
+    hash = "sha256-6ZfXw/Qod2aQk3ZYSTyORUi0DAJcat3dqnZb9oPn/sA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin"
+    cp "$(swiftpmBinPath)/nested" "$out/bin/"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    [ "$("$out/bin/nested")" = "1.2.3" ]
+    runHook postInstallCheck
+  '';
+
+  meta.platforms = lib.platforms.all;
+})
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Inner/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Inner/Package.swift
new file mode 100644
index 000000000000..33aaca7b7b4e
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Inner/Package.swift
@@ -0,0 +1,15 @@
+// swift-tools-version: 5.9
+import PackageDescription
+
+let package = Package(
+    name: "Inner",
+    products: [.library(name: "Inner", targets: ["Inner"])],
+    dependencies: [.package(url: "https://github.com/mrackwitz/Version.git", exact: "0.8.0")],
+    targets: [
+        .target(
+            name: "Inner",
+            dependencies: [.product(name: "Version", package: "Version")],
+            path: "Sources"
+        )
+    ]
+)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Inner/Sources/Inner.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Inner/Sources/Inner.swift
new file mode 100644
index 000000000000..04b6b1ffc2b6
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Inner/Sources/Inner.swift
@@ -0,0 +1,5 @@
+import Version
+
+public func innerVersion() -> String {
+    Version(major: 1, minor: 2, patch: 3).description
+}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Outer/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Outer/Package.swift
new file mode 100644
index 000000000000..86008fb94783
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Outer/Package.swift
@@ -0,0 +1,15 @@
+// swift-tools-version: 5.9
+import PackageDescription
+
+let package = Package(
+    name: "Outer",
+    products: [.library(name: "Outer", targets: ["Outer"])],
+    dependencies: [.package(path: "../Inner")],
+    targets: [
+        .target(
+            name: "Outer",
+            dependencies: [.product(name: "Inner", package: "Inner")],
+            path: "Sources"
+        )
+    ]
+)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Outer/Sources/Outer.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Outer/Sources/Outer.swift
new file mode 100644
index 000000000000..6eae17de923f
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Local/Outer/Sources/Outer.swift
@@ -0,0 +1,5 @@
+import Inner
+
+public func outerVersion() -> String {
+    innerVersion()
+}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Package.resolved b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Package.resolved
new file mode 100644
index 000000000000..e762da8a5204
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Package.resolved
@@ -0,0 +1,14 @@
+{
+  "pins" : [
+    {
+      "identity" : "version",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/mrackwitz/Version.git",
+      "state" : {
+        "revision" : "fd4b0eb5756aa7f1c33977fb626cf37d2140a3a0",
+        "version" : "0.8.0"
+      }
+    }
+  ],
+  "version" : 2
+}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Package.swift
new file mode 100644
index 000000000000..18dc12b2ae92
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Package.swift
@@ -0,0 +1,14 @@
+// swift-tools-version: 5.9
+import PackageDescription
+
+let package = Package(
+    name: "Nested",
+    dependencies: [.package(path: "Local/Outer")],
+    targets: [
+        .executableTarget(
+            name: "nested",
+            dependencies: [.product(name: "Outer", package: "Outer")],
+            path: "Sources"
+        )
+    ]
+)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Sources/main.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Sources/main.swift
new file mode 100644
index 000000000000..8f758b538de6
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/nested-local-packages/src/Sources/main.swift
@@ -0,0 +1,3 @@
+import Outer
+
+print(outerVersion())
