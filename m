From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fetchSwiftPMDeps: vendor binary targets
Date: Fri, 20 Nov 2026 17:01:12 +0000
Message-ID: <590919.patch.af5305720dd8@nixpkgs.nixlore.dev>
In-Reply-To: <590919@nixpkgs.nixlore.dev>
References: <590919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590919/commits/af5305720dd8ab09e3d3df67609ed52d60941cd1
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 doc/languages-frameworks/swift.section.md     |  2 +-
 .../by-name/fe/fetchSwiftPMDeps/package.nix   | 13 ++++-
 .../pr/prefetch-swiftpm-deps/package.nix      | 19 ++++++-
 .../prefetch-swiftpm-deps.sh                  | 53 +++++++++++++++++++
 .../by-name/sw/swiftpmUnpackHook/package.nix  |  5 ++
 .../sw/swiftpmUnpackHook/setup-hook.sh        |  9 +++-
 .../tests/binary-targets/package.nix          | 44 +++++++++++++++
 .../tests/binary-targets/src/Package.resolved | 14 +++++
 .../tests/binary-targets/src/Package.swift    | 18 +++++++
 .../src/Sources/BinaryTargets.swift           |  1 +
 10 files changed, 172 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/package.nix
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Package.resolved
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Package.swift
 create mode 100644 pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Sources/BinaryTargets.swift

diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index d0caef99fc56..42111e3b04bc 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -64,7 +64,7 @@ While `swiftpm2nix` is not deprecated, using `fetchSwiftPMDeps` is preferred bec
 
 ### Packaging with `fetchSwiftPMDeps` {#ssec-swift-packaging-with-fetch-swiftpm-deps}
 
-Swift provides a fetcher that will download all of your dependencies based on the `Package.resolved` shipped by your package.
+Swift provides a fetcher that will download all of your dependencies, and the XCFramework binary targets they declare, based on the `Package.resolved` shipped by your package.
 If your package does not ship one, you will have to generate it yourself and provide it with your package.
 Otherwise, set `swiftpmDeps` as follows:
 
diff --git a/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix b/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
index 80f05b6f7951..ea86ba4d4fd5 100644
--- a/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
+++ b/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
@@ -7,6 +7,7 @@
   prefetch-swiftpm-deps,
   runCommand,
   stdenvNoCC,
+  swift,
 }:
 
 {
@@ -38,6 +39,8 @@ let
         jq
         prefetch-swiftpm-deps
       ]
+      # prefetch-swiftpm-deps runs `swift package dump-package`, which needs the SDK on Darwin
+      ++ lib.optional stdenvNoCC.hostPlatform.isDarwin swift
       ++ nativeBuildInputs;
 
       buildPhase = ''
@@ -73,12 +76,18 @@ runCommand "${name}-vendor"
   ''
     mkdir -p "$out"
 
+    artifacts='[ ]'
+    if [ -d "$vendorStaging/artifacts" ]; then
+      artifacts=$(jq --slurp . < "$vendorStaging/artifacts.jsonl")
+      ln -s "$vendorStaging/artifacts" "$out/artifacts"
+    fi
+
     # SwiftPM uses workspace-state.json to determine whether it needs to fetch dependencies.
     # Generate it to prevent that from happening.
-    jq --compact-output --sort-keys '
+    jq --compact-output --sort-keys --argjson artifacts "$artifacts" '
         {
             "object": {
-                "artifacts": [ ],
+                "artifacts": $artifacts,
                 "dependencies": [ .pins[] |
                     {
                         "basedOn": {
diff --git a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix
index fcace73c8413..f44d6ece06d2 100644
--- a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix
+++ b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/package.nix
@@ -1,8 +1,17 @@
 {
+  lib,
+  stdenv,
+  binutils,
   coreutils,
+  curl,
+  findutils,
+  gnugrep,
   jq,
   nix,
   nix-prefetch-git,
+  swift,
+  swiftpm,
+  unzip,
   writeShellApplication,
 }:
 
@@ -10,9 +19,17 @@ writeShellApplication {
   name = "prefetch-swiftpm-deps";
   runtimeInputs = [
     coreutils
+    curl
+    findutils
+    gnugrep
     jq
     nix
     nix-prefetch-git
-  ];
+    swift
+    swiftpm
+    unzip
+  ]
+  # SwiftPM needs ar on Linux
+  ++ lib.optional stdenv.hostPlatform.isLinux binutils;
   text = builtins.readFile ./prefetch-swiftpm-deps.sh;
 }
diff --git a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
index 9b5543707ba5..2882364c6a1a 100644
--- a/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
+++ b/pkgs/development/compilers/swift/by-name/pr/prefetch-swiftpm-deps/prefetch-swiftpm-deps.sh
@@ -42,9 +42,62 @@ if [ -n "$(jq --raw-output '.pins[] | select(.kind != "remoteSourceControl")' <
   exit 1
 fi
 
+fetchBinaryTargets() {
+  local name=$1 location=$2 identity=$3
+  local scratch target url checksum dir xcframework
+  scratch=$(mktemp -d)
+
+  HOME=$scratch swift-package --disable-sandbox --package-path "$dest/Packages/$name" --scratch-path "$scratch/build" dump-package \
+    | jq --raw-output '.targets[] | select(.type == "binary" and .url) | "\(.name) \(.url) \(.checksum)"' \
+    > "$scratch/targets"
+
+  while read -r target url checksum; do
+    dir=$dest/artifacts/$name/$target
+    curl --fail --silent --show-error --location --retry 3 --output "$scratch/$target.zip" "$url"
+    echo "$checksum  $scratch/$target.zip" | sha256sum --check --quiet
+    mkdir -p "$dir"
+    unzip -q "$scratch/$target.zip" -d "$dir"
+    rm -rf "$dir/__MACOSX"
+
+    xcframework=$(find "$dir" -mindepth 1 -maxdepth 1 -name '*.xcframework' -printf '%f')
+    if [ -z "$xcframework" ]; then
+      echo "$name: binary target $target is not an XCFramework, which fetchSwiftPMDeps does not support" >&2
+      exit 1
+    fi
+
+    jq --null-input --compact-output --sort-keys \
+      --arg name "$name" --arg location "$location" --arg identity "$identity" \
+      --arg target "$target" --arg url "$url" --arg checksum "$checksum" \
+      --arg path "artifacts/$name/$target/$xcframework" '
+        {
+            "kind": { "xcframework": { } },
+            "packageRef": {
+                "identity": $name,
+                "kind": "remoteSourceControl",
+                "location": $location,
+                "name": $identity
+            },
+            "path": $path,
+            "source": {
+                "checksum": $checksum,
+                "type": "remote",
+                "url": $url
+            },
+            "targetName": $target
+        }
+      ' >> "$dest/artifacts.jsonl"
+  done < "$scratch/targets"
+
+  rm -rf "$scratch"
+}
+
 jq --raw-output0 '.pins[] | select(.kind == "remoteSourceControl")' < "$stagingResolved" | while IFS= read -r -d "" pin; do
   url=$(jq --raw-output '.location' <<< "$pin")
   name=$(basename "$url" .git)
   rev=$(jq --raw-output '.state.revision' <<< "$pin")
   nix-prefetch-git --builder --quiet --fetch-submodules --url "$url" --rev "$rev" --out "$dest/Packages/$name"
+
+  if grep -q binaryTarget "$dest/Packages/$name/Package.swift"; then
+    fetchBinaryTargets "$name" "$url" "$(jq --raw-output '.identity' <<< "$pin")"
+  fi
 done
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/package.nix
index e3c19f343b7e..146cd4440c99 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   jq,
   makeSetupHook,
   swiftpm,
@@ -10,4 +11,8 @@ makeSetupHook {
   substitutions = {
     jq = lib.getExe jq;
   };
+  passthru.tests = lib.packagesFromDirectoryRecursive {
+    inherit callPackage;
+    directory = ./tests;
+  };
 } ./setup-hook.sh
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
index f0190dfc2cef..021ec35e8513 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/setup-hook.sh
@@ -6,10 +6,10 @@ swiftpmUnpackDeps() {
 
        # Set up `workspace-state.json`. Local packages must be added now, or SwiftPM will try to fetch their dependencies.
        mkdir -p "$NIX_BUILD_TOP/$sourceRoot/.build"
-       @jq@ -s --sort-keys '
+       @jq@ -s --sort-keys --arg build "$NIX_BUILD_TOP/$sourceRoot/.build" '
            {
                "object": {
-                   "artifacts": [ ],
+                   "artifacts": (.[0] | .object.artifacts | map(.path = $build + "/" + .path)),
                    "dependencies": (
                        (.[0] | .object.dependencies)
                        + [ .[1] | .dependencies[] | select(.fileSystem) | .[][] |
@@ -39,6 +39,11 @@ swiftpmUnpackDeps() {
 
        # The closest thing to vendoring SwiftPM supports is setting up a dependencies as edited at `Packages`.
        ln -s "$swiftpmDeps/Packages" "$NIX_BUILD_TOP/$sourceRoot/Packages"
+
+       # SwiftPM writes to `.build/artifacts`
+       if [ -d "$swiftpmDeps/artifacts" ]; then
+           cp -rL --no-preserve=mode "$swiftpmDeps/artifacts" "$NIX_BUILD_TOP/$sourceRoot/.build/artifacts"
+       fi
     fi
 }
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/package.nix
new file mode 100644
index 000000000000..08e73996543d
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  swift,
+  swiftpm,
+  fetchSwiftPMDeps,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "test-swiftpm-binary-targets";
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
+    hash = "sha256-ZODLY/KSUt0WvIFR3whpezV+Z5BtBM4mehPTlZDCKMg=";
+  };
+
+  # Capacitor can't be built without the iOS SDK, so only resolve
+  buildPhase = ''
+    runHook preBuild
+    swift package --disable-sandbox resolve
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out"
+    for target in Capacitor Cordova; do
+      cp ".build/artifacts/capacitor-swift-pm/$target/$target.xcframework/Info.plist" "$out/$target.plist"
+    done
+    runHook postInstall
+  '';
+
+  meta.platforms = lib.platforms.all;
+})
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Package.resolved b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Package.resolved
new file mode 100644
index 000000000000..d0e3661f3c28
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Package.resolved
@@ -0,0 +1,14 @@
+{
+  "pins" : [
+    {
+      "identity" : "capacitor-swift-pm",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/ionic-team/capacitor-swift-pm.git",
+      "state" : {
+        "revision" : "9b9fb0af76b2b653f6e9b999f658adc132b9ab4c",
+        "version" : "8.4.2"
+      }
+    }
+  ],
+  "version" : 2
+}
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Package.swift
new file mode 100644
index 000000000000..db969e707c67
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Package.swift
@@ -0,0 +1,18 @@
+// swift-tools-version: 5.9
+import PackageDescription
+
+let package = Package(
+    name: "BinaryTargets",
+    platforms: [.iOS(.v15)],
+    dependencies: [.package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", exact: "8.4.2")],
+    targets: [
+        .target(
+            name: "BinaryTargets",
+            dependencies: [
+                .product(name: "Capacitor", package: "capacitor-swift-pm"),
+                .product(name: "Cordova", package: "capacitor-swift-pm"),
+            ],
+            path: "Sources"
+        )
+    ]
+)
diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Sources/BinaryTargets.swift b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Sources/BinaryTargets.swift
new file mode 100644
index 000000000000..1112223c91dd
--- /dev/null
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftpmUnpackHook/tests/binary-targets/src/Sources/BinaryTargets.swift
@@ -0,0 +1 @@
+import Capacitor
