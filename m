From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] swipeaerospace: build with SwiftPM
Date: Fri, 09 Oct 2026 13:00:01 +0000
Message-ID: <572115.patch.e7582b7c6d64@nixpkgs.nixlore.dev>
In-Reply-To: <572115@nixpkgs.nixlore.dev>
References: <572115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572115/commits/e7582b7c6d6488d337500ce996ec5471710245eb
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swipeaerospace/Package.resolved        |  23 +++
 pkgs/by-name/sw/swipeaerospace/Package.swift  |  26 +++
 pkgs/by-name/sw/swipeaerospace/package.nix    | 172 +++---------------
 3 files changed, 71 insertions(+), 150 deletions(-)
 create mode 100644 pkgs/by-name/sw/swipeaerospace/Package.resolved
 create mode 100644 pkgs/by-name/sw/swipeaerospace/Package.swift

diff --git a/pkgs/by-name/sw/swipeaerospace/Package.resolved b/pkgs/by-name/sw/swipeaerospace/Package.resolved
new file mode 100644
index 000000000000..793f62125326
--- /dev/null
+++ b/pkgs/by-name/sw/swipeaerospace/Package.resolved
@@ -0,0 +1,23 @@
+{
+  "pins" : [
+    {
+      "identity" : "bluesocket",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/Kitura/BlueSocket.git",
+      "state" : {
+        "revision" : "7b23a867008e0027bfd6f4d398d44720707bc8ca",
+        "version" : "2.0.4"
+      }
+    },
+    {
+      "identity" : "tomlkit",
+      "kind" : "remoteSourceControl",
+      "location" : "https://github.com/LebJe/TOMLKit.git",
+      "state" : {
+        "revision" : "62d8240de34e3a56b31c1034b623f730b39ce631",
+        "version" : "0.5.6"
+      }
+    }
+  ],
+  "version" : 2
+}
diff --git a/pkgs/by-name/sw/swipeaerospace/Package.swift b/pkgs/by-name/sw/swipeaerospace/Package.swift
new file mode 100644
index 000000000000..b7cbfca7ab6b
--- /dev/null
+++ b/pkgs/by-name/sw/swipeaerospace/Package.swift
@@ -0,0 +1,26 @@
+// swift-tools-version: 5.9
+import PackageDescription
+
+// Upstream only defines tests; this manifest builds the app without Xcode.
+let package = Package(
+    name: "SwipeAeroSpace",
+    platforms: [.macOS("13.5")],
+    products: [
+        .executable(name: "SwipeAeroSpace", targets: ["SwipeAeroSpace"]),
+    ],
+    dependencies: [
+        .package(url: "https://github.com/LebJe/TOMLKit.git", .upToNextMinor(from: "0.5.0")),
+        .package(url: "https://github.com/Kitura/BlueSocket.git", from: "2.0.4"),
+    ],
+    targets: [
+        .executableTarget(
+            name: "SwipeAeroSpace",
+            dependencies: [
+                .product(name: "Socket", package: "BlueSocket"),
+                .product(name: "TOMLKit", package: "TOMLKit"),
+            ],
+            path: "SwipeAeroSpace",
+            exclude: ["Assets.xcassets", "Preview Content", "SwipeAeroSpace.entitlements"]
+        ),
+    ]
+)
diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index e931a8cde099..4e203765b0d4 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -2,121 +2,14 @@
   actool,
   darwin,
   fetchFromGitHub,
+  fetchSwiftPMDeps,
   lib,
-  nix-update-script,
   stdenv,
   swift,
+  swiftpm,
 }:
 
 let
-  blueSocket = stdenv.mkDerivation (finalAttrs: {
-    pname = "blue-socket";
-    version = "2.0.4";
-
-    strictDeps = true;
-    __structuredAttrs = true;
-
-    src = fetchFromGitHub {
-      owner = "Kitura";
-      repo = "BlueSocket";
-      tag = finalAttrs.version;
-      hash = "sha256-Bru14uTGvmAeRLjbFYhWKfRjQcj5cZzp9jzyg5o7EHs=";
-    };
-
-    nativeBuildInputs = [
-      swift
-      darwin.autoSignDarwinBinariesHook
-    ];
-
-    dontConfigure = true;
-
-    buildPhase = ''
-      runHook preBuild
-
-      buildDir="$PWD/build"
-      mkdir -p "$buildDir"
-
-      swiftc \
-        -target ${stdenv.hostPlatform.darwinArch}-apple-macosx13.5 \
-        -O \
-        -swift-version 5 \
-        -emit-library \
-        -emit-module \
-        -module-name Socket \
-        -emit-module-path "$buildDir/Socket.swiftmodule" \
-        -Xlinker -install_name -Xlinker "$out/lib/libSocket.dylib" \
-        Sources/Socket/*.swift \
-        -o "$buildDir/libSocket.dylib"
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out/lib/swift/macosx"
-      cp build/libSocket.dylib "$out/lib"
-      cp build/Socket.* "$out/lib/swift/macosx"
-
-      runHook postInstall
-    '';
-  });
-
-  tomlKit = stdenv.mkDerivation (finalAttrs: {
-    pname = "tomlkit";
-    version = "0.5.6";
-
-    src = fetchFromGitHub {
-      owner = "LebJe";
-      repo = "TOMLKit";
-      tag = finalAttrs.version;
-      hash = "sha256-vQkGqOjBi6WYOSeA7r5w/E6YzPWMHJz2hIYMLrsFums=";
-    };
-
-    strictDeps = true;
-    __structuredAttrs = true;
-    nativeBuildInputs = [
-      swift
-      darwin.autoSignDarwinBinariesHook
-    ];
-    dontConfigure = true;
-
-    buildPhase = ''
-      runHook preBuild
-
-      mkdir -p build
-      for source in Sources/CTOML/Sources/*.cpp; do
-        $CXX -O2 -std=c++17 -mmacosx-version-min=13.5 -DTOML_EXCEPTIONS=1 -I Sources/CTOML/include \
-          -c "$source" -o "build/$(basename "$source" .cpp).o"
-      done
-
-      swiftFiles=()
-      while IFS= read -r -d "" f; do
-        swiftFiles+=("$f")
-      done < <(find Sources/TOMLKit -name '*.swift' -print0)
-
-      swiftc -O -swift-version 5 -emit-library -emit-module \
-        -target ${stdenv.hostPlatform.darwinArch}-apple-macosx13.5 \
-        -module-name TOMLKit -emit-module-path build/TOMLKit.swiftmodule \
-        -I Sources/CTOML/include \
-        -Xlinker -install_name -Xlinker "$out/lib/libTOMLKit.dylib" \
-        "''${swiftFiles[@]}" build/*.o -lc++ -o build/libTOMLKit.dylib
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p "$out/lib/swift/macosx" "$out/include"
-      cp build/libTOMLKit.dylib "$out/lib"
-      cp build/TOMLKit.* "$out/lib/swift/macosx"
-      cp -R Sources/CTOML/include/CTOML "$out/include"
-
-      runHook postInstall
-    '';
-  });
-
   infoPlist =
     version:
     lib.generators.toPlist { escape = true; } {
@@ -152,59 +45,40 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CfdoHNE/lJ9md0Xm6Pio9P3coTgQtEoIwZ/uOeHeEgI=";
   };
 
+  # The upstream lock file lacks BlueSocket, which our application target adds.
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    postPatch = ''
+      cp ${./Package.resolved} Package.resolved
+    '';
+    hash = "sha256-srbj9NXd7QKt8jGmLnNKf7tMoVjLk4Uv0eclunz1Pjo=";
+  };
+
   nativeBuildInputs = [
     swift
+    swiftpm
     actool
     darwin.autoSignDarwinBinariesHook
   ];
 
-  buildInputs = [
-    blueSocket
-    tomlKit
-  ];
-
-  dontConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    buildDir="$PWD/build"
-    mkdir -p "$buildDir"
-
-    swiftFiles=()
-    while IFS= read -r -d "" f; do
-      swiftFiles+=("$f")
-    done < <(find SwipeAeroSpace -name '*.swift' -print0)
-
-    swiftc \
-      -target ${stdenv.hostPlatform.darwinArch}-apple-macosx13.5 \
-      -I${lib.getDev blueSocket}/lib/swift/${stdenv.hostPlatform.swift.platform} \
-      -I${tomlKit}/lib/swift/${stdenv.hostPlatform.swift.platform} \
-      -I${tomlKit}/include \
-      -O \
-      -swift-version 5 \
-      -parse-as-library \
-      -module-name SwipeAeroSpace \
-      -Xlinker -platform_version -Xlinker macos -Xlinker 13.5 -Xlinker 26.0 \
-      -framework AppKit \
-      -framework Cocoa \
-      -framework SwiftUI \
-      -framework ServiceManagement \
-      -lSocket \
-      -lTOMLKit \
-      "''${swiftFiles[@]}" \
-      -o "$buildDir/SwipeAeroSpace"
-
-    runHook postBuild
+  postPatch = ''
+    # Upstream only provides a test harness; use our manifest to build the app.
+    cp ${./Package.swift} Package.swift
+    cp ${./Package.resolved} Package.resolved
   '';
 
+  swiftpmFlags = [
+    "--product"
+    "SwipeAeroSpace"
+  ];
+
   installPhase = ''
     runHook preInstall
 
     app="$out/Applications/SwipeAeroSpace.app"
     mkdir -p "$app/Contents/"{MacOS,Resources}
 
-    cp build/SwipeAeroSpace "$app/Contents/MacOS/SwipeAeroSpace"
+    cp "$(swiftpmBinPath)/SwipeAeroSpace" "$app/Contents/MacOS/SwipeAeroSpace"
     printf '%s' ${lib.escapeShellArg (infoPlist finalAttrs.version)} > "$app/Contents/Info.plist"
     printf 'APPL????' > "$app/Contents/PkgInfo"
 
@@ -218,8 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Switch AeroSpace workspaces by swiping";
     homepage = "https://github.com/MediosZ/SwipeAeroSpace";
