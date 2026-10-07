From: "Alexey Abel" <dev@abelonline>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ente-desktop: 1.7.27 -> 1.7.29
Date: Wed, 07 Oct 2026 02:15:24 +0000
Message-ID: <571150.patch.3f13341477da@nixpkgs.nixlore.dev>
In-Reply-To: <571150@nixpkgs.nixlore.dev>
References: <571150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571150/commits/3f13341477da788f615b004b36cde47f62f33149
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Upstream replaced onnxruntime-node with a Rust N-API addon. Build
  the addon and its TypeScript declarations using the vendored Cargo
  workspace and Nix toolchain, retaining upstream's staging scripts.
- The addon requires ONNX Runtime API 28, while nixpkgs provides
  ONNX Runtime 1.27.1. Fetch the runtime pinned by desktop/scripts/ort.js,
  with WebGPU support on Linux and CoreML support on macOS.
- ONNX Runtime loads execution-provider libraries dynamically, and
  its WebGPU provider loads Vulkan. Add $ORIGIN and the Vulkan loader's
  library directory to the runtime search paths.
- Upstream's macOS scripts build and stage both architectures.
  Limit them to the host architecture and restrict meta.platforms
  to the supported ONNX Runtime targets.

https://github.com/ente/photos-desktop/releases/tag/v1.7.29

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/en/ente-desktop/package.nix | 88 +++++++++++++++++++++---
 1 file changed, 79 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index e172c3f548b8..16e5d0d3ce32 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -4,11 +4,16 @@
 
   autoPatchelfHook,
   buildNpmPackage,
+  cargo,
+  cmake,
   copyDesktopItems,
   fetchFromGitHub,
   fetchNpmDeps,
+  fetchurl,
   makeDesktopItem,
+  pkg-config,
   rustPlatform,
+  rustc,
 
   electron_42,
   ente-web,
@@ -16,13 +21,14 @@
   imagemagick,
   makeWrapper,
   vips,
+  vulkan-loader,
 
   wasm-bindgen-cli_0_2_125,
 
   nix-update-script,
 }:
 let
-  version = "1.7.27";
+  version = "1.7.29";
 
   src = fetchFromGitHub {
     owner = "ente";
@@ -35,11 +41,30 @@ let
     ];
 
     tag = "photos-desktop-v${version}";
-    hash = "sha256-H6ac1xcoQsxftREukIHpcYc8lFxnvmyxS9xNcr8H3/U=";
+    hash = "sha256-/9qsChxnRQ0KGEuLL6hxDcyYkhLs9sKG+fbE6ZMSp4I=";
   };
 
   electron = electron_42;
 
+  inherit (stdenv.hostPlatform.node) arch;
+
+  # The N-API addon requires ONNX Runtime API 28, newer than nixpkgs provides.
+  # Upstream's build enables WebGPU on Linux and CoreML on macOS.
+  # Match the version, archive names and hashes in desktop/scripts/ort.js.
+  onnxruntimeVersion = "1.28.1-r1";
+  onnxruntimePlatform = if stdenv.hostPlatform.isDarwin then "coreml-macos" else "webgpu-linux";
+  onnxruntimeArchiveName = "onnxruntime-${onnxruntimePlatform}-${arch}-${onnxruntimeVersion}.tar.gz";
+  onnxruntime = fetchurl {
+    url = "https://github.com/ente/ort-packaging/releases/download/ort-${onnxruntimeVersion}/${onnxruntimeArchiveName}";
+    hash =
+      {
+        x86_64-linux = "sha256-lOVTNiFOiR6fZIkB8MgV8RPRU0zsroLs75w4KM1z1PQ=";
+        aarch64-linux = "sha256-Lrcc7VDha04tSrILkkJ21Q0SNBeWKn2HSgzbfwFxxj0=";
+        aarch64-darwin = "sha256-EokKhx0OZY3QZL4Yf6Y9J8a2kuaflNR1BTL9j00XnB4=";
+      }
+      .${stdenv.hostPlatform.system};
+  };
+
   resourcesDir =
     if stdenv.hostPlatform.isDarwin then
       "$out/Applications/ente.app/Contents/Resources"
@@ -50,14 +75,14 @@ let
     inherit src;
     name = "ente-desktop-web-cargo-deps";
     sourceRoot = "${src.name}/rust";
-    hash = "sha256-RWemVZmH/NAQ+yDv2jwLhpHZpcp8BK3lZ4GjHMVLGLA=";
+    hash = "sha256-+QXvWN4RiWkcQ8tNTqwrVle+KmJ7Pol470EprqoV1Pg=";
   };
 
   webNpmDeps = fetchNpmDeps {
     inherit src;
     name = "ente-desktop-web-npm-deps";
     sourceRoot = "${src.name}/web";
-    hash = "sha256-iSqxANhb/DC/57Ltw4F9YKjTlJaAeZG3K4NrUN/+omA=";
+    hash = "sha256-VaWrXfJ3yCxyl+JSKhPnVnuLvIrstdIbllnLZ94K650=";
   };
 
   webApp =
@@ -80,11 +105,21 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/desktop";
 
-  npmDepsHash = "sha256-qhimZHLD6mTUomZylLCyWWwPPi/m0VgjkMXGu2Wdkis=";
+  npmDepsHash = "sha256-9ROnHGq/2q7fLo2eVghgCDqEcethtQYyC6Cffp4R0aE=";
+
+  cargoDeps = webCargoDeps;
+  cargoRoot = "../rust";
+  dontUseCmakeConfigure = true;
 
   nativeBuildInputs = [
+    cargo
+    cmake
     imagemagick
     makeWrapper
+    pkg-config
+    rustc
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     autoPatchelfHook # for onnxruntime
@@ -95,10 +130,29 @@ buildNpmPackage (finalAttrs: {
     (lib.getLib stdenv.cc.cc) # for onnxruntime
   ];
 
-  # Path to vips (otherwise it looks within the electron derivation)
+  # ONNX Runtime loads execution providers from its own directory.
+  # The WebGPU provider loads the Vulkan loader at runtime.
+  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
+    "$ORIGIN"
+    "${lib.getLib vulkan-loader}/lib"
+  ];
+
+  # The Linux wrapper runs nixpkgs' Electron. Override its process.resourcesPath
+  # so it finds this package's bundled resources.
   postPatch = ''
-    substituteInPlace src/main/services/image.ts src/main.ts \
+    chmod -R u+w ../rust
+
+    substituteInPlace src/main/services/image.ts src/main/services/ml-native.ts src/main.ts \
       --replace-fail "process.resourcesPath" "\"${resourcesDir}\""
+
+    # Use the Nix toolchain instead of napi-cli's downloaded cross compiler.
+    substituteInPlace scripts/napi.js \
+      --replace-fail '["--use-napi-cross"]' '[]'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Build only for the host architecture instead of both macOS architectures.
+    substituteInPlace scripts/napi.js scripts/ort.js \
+      --replace-fail 'platform == "darwin" ? ["arm64", "x64"] : [arch]' '[arch]'
   '';
 
   preConfigure = ''
@@ -106,6 +160,12 @@ buildNpmPackage (finalAttrs: {
 
     cp -R ${electron.dist} ./electron_dist
     chmod -R u+w ./electron_dist
+
+    mkdir -p node_modules/.cache/ente-onnxruntime/${arch}
+    tar -xzf ${onnxruntime} -C node_modules/.cache/ente-onnxruntime/${arch}
+    # scripts/ort.js compares this stamp verbatim before staging the runtime.
+    # It must contain the archive name without a trailing newline.
+    printf '%s' '${onnxruntimeArchiveName}' > node_modules/.cache/ente-onnxruntime/${arch}/.ente-ort-stamp
   '';
 
   npmBuildScript = "build-main";
@@ -113,6 +173,7 @@ buildNpmPackage (finalAttrs: {
   npmBuildFlags = [
     "--"
     "--dir"
+    "--${arch}"
     "--c.electronDist=./electron_dist"
     "--c.electronVersion=${electron.version}"
   ]
@@ -189,14 +250,23 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "Desktop (Electron) client for Ente Photos";
     homepage = "https://ente.io/";
-    changelog = "https://github.com/ente-io/photos-desktop/releases";
+    changelog = "https://github.com/ente/photos-desktop/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode # Upstream's ONNX Runtime distribution.
+    ];
+    mainProgram = "ente-desktop";
     maintainers = with lib.maintainers; [
       pinpox
       yuka
       Br1ght0ne
       wrench-exile-legacy
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
   };
 })
