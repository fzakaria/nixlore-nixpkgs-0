From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-desktop: 1.7.27 -> 1.7.29
Date: Tue, 06 Oct 2026 10:52:27 +0000
Message-ID: <569544.r5427272497@nixpkgs.nixlore.dev>
In-Reply-To: <569544@nixpkgs.nixlore.dev>
References: <569544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569544#pullrequestreview-5427272497
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for you time and effort.

Its prefered if we use `onnxruntime` from nixpkgs even if its outdated. See my comment about why.  

May I request the following changes:

```diff
diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 6b74236e1a27..5b4098a4a649 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -7,7 +7,6 @@
   copyDesktopItems,
   fetchFromGitHub,
   fetchNpmDeps,
-  fetchurl,
   makeDesktopItem,
   rustPlatform,
 
@@ -17,9 +16,9 @@
   ffmpeg,
   imagemagick,
   makeWrapper,
+  onnxruntime,
   rustc,
   vips,
-  vulkan-loader,
 
   wasm-bindgen-cli_0_2_125,
   wasm-pack,
@@ -45,39 +44,6 @@ let
 
   electron = electron_42;
 
-  # ente-photos-napi needs ONNX Runtime API 28, so use the build pinned in
-  # desktop/scripts/ort.js (nixpkgs' onnxruntime is older).
-  ortVersion = "1.28.1-r1";
-  ortPlatforms = {
-    x86_64-linux = {
-      arch = "x64";
-      asset = "onnxruntime-webgpu-linux-x64-${ortVersion}.tar.gz";
-      hash = "sha256-lOVTNiFOiR6fZIkB8MgV8RPRU0zsroLs75w4KM1z1PQ=";
-    };
-    aarch64-linux = {
-      arch = "arm64";
-      asset = "onnxruntime-webgpu-linux-arm64-${ortVersion}.tar.gz";
-      hash = "sha256-Lrcc7VDha04tSrILkkJ21Q0SNBeWKn2HSgzbfwFxxj0=";
-    };
-    x86_64-darwin = {
-      arch = "x64";
-      asset = "onnxruntime-coreml-macos-x64-${ortVersion}.tar.gz";
-      hash = "sha256-jJbahWg0O1q0luk9ESpdYSbAHl3MTmcZIZqmeK1qviU=";
-    };
-    aarch64-darwin = {
-      arch = "arm64";
-      asset = "onnxruntime-coreml-macos-arm64-${ortVersion}.tar.gz";
-      hash = "sha256-EokKhx0OZY3QZL4Yf6Y9J8a2kuaflNR1BTL9j00XnB4=";
-    };
-  };
-  ortPlatform =
-    ortPlatforms.${stdenv.hostPlatform.system}
-      or (throw "ente-desktop: unsupported system ${stdenv.hostPlatform.system}");
-  onnxruntime = fetchurl {
-    url = "https://github.com/ente/ort-packaging/releases/download/ort-${ortVersion}/${ortPlatform.asset}";
-    inherit (ortPlatform) hash;
-  };
-
   resourcesDir =
     if stdenv.hostPlatform.isDarwin then
       "$out/Applications/ente.app/Contents/Resources"
@@ -155,19 +121,18 @@ buildNpmPackage (finalAttrs: {
     (lib.getLib stdenv.cc.cc) # for onnxruntime
   ];
 
-  # onnxruntime loads its execution providers from its own directory, and the
-  # WebGPU execution provider loads Vulkan at runtime
-  appendRunpaths = lib.optionals stdenv.hostPlatform.isLinux [
-    "$ORIGIN"
-    "${lib.getLib vulkan-loader}/lib"
-  ];
-
   # Path to vips, the N-API addon and onnxruntime (otherwise it looks within
   # the electron derivation)
   postPatch = ''
     substituteInPlace src/main/services/image.ts src/main/services/ml-native.ts src/main.ts \
       --replace-fail "process.resourcesPath" "\"${resourcesDir}\""
 
+    substituteInPlace src/main/services/ml-native.ts \
+      --replace-fail "onnxRuntimeLibraryName()" "\"libonnxruntime.so\"" \
+
+    substituteInPlace tsconfig.json \
+      --replace-fail "\"noUnusedLocals\": true," "\"noUnusedLocals\": false,"
+
     # The Rust workspace lives outside the `desktop` sourceRoot
     chmod -R u+w ../rust
 
@@ -198,8 +163,8 @@ buildNpmPackage (finalAttrs: {
     mkdir -p build/napi
     cp rust-bindings/*.node build/napi/
 
-    mkdir -p build/onnxruntime/${ortPlatform.arch}
-    tar -xf ${onnxruntime} -C build/onnxruntime/${ortPlatform.arch}
+    mkdir -p build/onnxruntime/${stdenv.hostPlatform.system}
+    cp -r ${onnxruntime}/lib build/onnxruntime/${stdenv.hostPlatform.system}
   '';
 
   npmBuildScript = "build-main";
@@ -291,6 +256,6 @@ buildNpmPackage (finalAttrs: {
       Br1ght0ne
       wrench-exile-legacy
     ];
-    platforms = lib.attrNames ortPlatforms;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
```
