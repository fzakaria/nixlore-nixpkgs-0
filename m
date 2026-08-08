From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sat, 08 Aug 2026 19:04:42 +0000
Message-ID: <550244.r4889151916@nixpkgs.nixlore.dev>
In-Reply-To: <550244@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#pullrequestreview-4889151916
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for packaging this, I was looking into trying it. I reviewed and tested the build for Darwin, as-is it does not work, please see suggestions (tested in a Linux container as well)

I wish we could build these zeromq binaries from source, I explored it and it might not be that bad, wdyt?:

patch
```patch
diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
index d0aeb046ef43..9f51b9ce2f34 100644
--- a/pkgs/by-name/pr/prime-agent/package.nix
+++ b/pkgs/by-name/pr/prime-agent/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   buildNpmPackage,
+  cmake,
   fetchFromGitHub,
+  fetchzip,
   autoPatchelfHook,
   bash,
   cairo,
@@ -19,6 +21,7 @@
   uv,
   versionCheckHook,
   xdg-utils,
+  zeromq,
 }:
 
 let
@@ -34,20 +37,14 @@ let
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ];
 
-  # Keep only the host Linux binaries shipped by ZeroMQ's npm package.
-  zeroMqArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x64";
+  projectOptions = fetchzip {
+    url = "https://github.com/aminya/project_options/archive/refs/tags/v0.41.0.zip";
+    hash = "sha256-qZusLCSdzHHQ7XN7wGcroWGyDvNVYphojbTUre0od7s=";
+  };
 
-  linuxCleanupPhase = lib.optionalString stdenv.hostPlatform.isLinux ''
-    find "$packageDir/node_modules/zeromq/build" \
-      -mindepth 1 -maxdepth 1 -type d ! -name linux \
-      -exec rm -rf {} +
-    find "$packageDir/node_modules/zeromq/build/linux" \
-      -mindepth 1 -maxdepth 1 -type d ! -name "${zeroMqArch}" \
-      -exec rm -rf {} +
-    find "$packageDir/node_modules/zeromq/build/linux/${zeroMqArch}/node" \
-      -mindepth 1 -maxdepth 1 -type d -name 'musl-*' \
-      -exec rm -rf {} +
-  '';
+  zeroMqOS = if stdenv.hostPlatform.isDarwin then "darwin" else "linux";
+  zeroMqArch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x64";
+  zeroMqLibc = if stdenv.hostPlatform.isDarwin then "libc" else "glibc";
 in
 buildNpmPackage (finalAttrs: {
   pname = "prime-agent";
@@ -68,6 +65,7 @@ buildNpmPackage (finalAttrs: {
   npmDepsHash = "sha256-P6jX/qRm/Uk1Vmj/MzAUc9Oax91SJAbUkB7Q8qhH0qA=";
 
   nativeBuildInputs = [
+    cmake
     makeWrapper
     pkg-config
   ]
@@ -76,6 +74,7 @@ buildNpmPackage (finalAttrs: {
   buildInputs = [
     cairo
     pango
+    (zeromq.override { enableDrafts = true; })
   ];
 
   dontConfigure = true;
@@ -90,6 +89,24 @@ buildNpmPackage (finalAttrs: {
     npm --workspace packages/agent run build
     npm --workspace packages/coding-agent run build
 
+    # Build zeromq native addon from source
+    # Find the target path from the existing prebuilt structure (for the cmake-ts loader)
+    addonDir=$(ls -d node_modules/zeromq/build/${zeroMqOS}/${zeroMqArch}/node/${zeroMqLibc}-*-Release | tail -1)
+    # Remove all prebuilt addons (keep manifest.json for the loader)
+    rm -rf node_modules/zeromq/build/*/
+    sed -i '/run_vcpkg/,/)/d' node_modules/zeromq/CMakeLists.txt
+    cmake -S node_modules/zeromq -B node_modules/zeromq/build-native \
+      -DCMAKE_BUILD_TYPE=Release \
+      "-DCMAKE_JS_INC=${nodejs_26}/include/node;$PWD/node_modules/node-addon-api" \
+      "-DFETCHCONTENT_SOURCE_DIR__PROJECT_OPTIONS=${projectOptions}" \
+      -DCMAKE_PREFIX_PATH="$NIXPKGS_CMAKE_PREFIX_PATH" \
+      ${lib.optionalString stdenv.hostPlatform.isDarwin "-DMACOSX_DEPLOYMENT_TARGET=10.15"}
+    cmake --build node_modules/zeromq/build-native --config Release
+
+    mkdir -p "$addonDir"
+    cp node_modules/zeromq/build-native/addon.node "$addonDir/addon.node"
+    rm -rf node_modules/zeromq/build-native node_modules/zeromq/compile_commands.json
+
     runHook postBuild
   '';
 
@@ -117,18 +134,16 @@ buildNpmPackage (finalAttrs: {
       cp -R "packages/coding-agent/$path" "$packageDir/packages/coding-agent/$path"
     done
 
-    ${linuxCleanupPhase}
-
     makeWrapper ${lib.getExe nodejs_26} $out/bin/prime-agent \
       --add-flags "$packageDir/dist/bundle/cli.js" \
       --set PI_PACKAGE_DIR "$packageDir" \
       --set PI_SKIP_VERSION_CHECK 1 \
       --set UV_PYTHON_PREFERENCE system \
       --set UV_PYTHON_DOWNLOADS never \
+      --prefix PATH : ${lib.makeBinPath runtimePath} \
       ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix LD_LIBRARY_PATH : ${
         lib.makeLibraryPath [ stdenv.cc.cc.lib ]
-      } \\"}
-      --prefix PATH : ${lib.makeBinPath runtimePath}
+      }"}
 
     runHook postInstall
   '';
```
I assisted my review with OpenCode (GLM-5.2)
