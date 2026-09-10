From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zelph: enable tests; add playground (brower demo)
Date: Thu, 10 Sep 2026 13:07:19 +0000
Message-ID: <561908.patch.2313f38bdba1@nixpkgs.nixlore.dev>
In-Reply-To: <561908@nixpkgs.nixlore.dev>
References: <561908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561908/commits/2313f38bdba1b6e3875f892d76ec4891d17db211
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zelph/package.nix    |  17 +++-
 pkgs/by-name/ze/zelph/playground.nix | 129 +++++++++++++++++++++++++++
 2 files changed, 143 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ze/zelph/playground.nix

diff --git a/pkgs/by-name/ze/zelph/package.nix b/pkgs/by-name/ze/zelph/package.nix
index b46917e26a63..98f46383d7a1 100644
--- a/pkgs/by-name/ze/zelph/package.nix
+++ b/pkgs/by-name/ze/zelph/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   fetchFromGitHub,
   nix-update-script,
 
@@ -14,9 +15,11 @@
   # run-time
   bzip2,
   capnproto,
-  doctest,
   mimalloc,
   unordered_dense,
+
+  # tests
+  doctest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -46,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     bzip2
     capnproto
-    doctest
     mimalloc
     unordered_dense
   ];
@@ -57,7 +59,16 @@ stdenv.mkDerivation (finalAttrs: {
     cmakeFlagsArray+=("-DJANET_SOURCE_DIR=$(pwd)/janet-src")
   '';
 
-  passthru.updateScript = nix-update-script { };
+  checkInputs = [
+    doctest
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    playground = callPackage ./playground.nix { };
+  };
 
   meta = {
     description = "Semantic network system and reasoning engine";
diff --git a/pkgs/by-name/ze/zelph/playground.nix b/pkgs/by-name/ze/zelph/playground.nix
new file mode 100644
index 000000000000..c538896817a9
--- /dev/null
+++ b/pkgs/by-name/ze/zelph/playground.nix
@@ -0,0 +1,129 @@
+{
+  lib,
+  buildEmscriptenPackage,
+  writeTextDir,
+  zelph,
+  serve,
+  xsel,
+
+  # build-time
+  cmake,
+  janet,
+  makeWrapper,
+  meson,
+  ninja,
+  pkg-config,
+
+  # run-time
+  unordered_dense,
+}:
+
+let
+  # `unordered_dense` is header-only, but its installed CMake config rejects
+  # cross-compilation (CMAKE_SIZEOF_VOID_P 4 vs 8).
+  #
+  # Provide a config file that bypasses the arch check.
+  unordered_dense_config = writeTextDir "unordered_denseConfig.cmake" ''
+    set(unordered_dense_FOUND TRUE)
+    set(unordered_dense_VERSION "${unordered_dense.version}")
+    if(NOT TARGET unordered_dense::unordered_dense)
+      add_library(unordered_dense::unordered_dense INTERFACE IMPORTED)
+      set_target_properties(unordered_dense::unordered_dense PROPERTIES
+        INTERFACE_INCLUDE_DIRECTORIES "${unordered_dense}/include"
+      )
+    endif()
+  '';
+in
+
+buildEmscriptenPackage rec {
+  pname = "zelph-playground";
+
+  inherit (zelph)
+    version
+    src
+    patches
+    ;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    unordered_dense
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ZELPH_WASM" true)
+    (lib.cmakeFeature "unordered_dense_DIR" "${unordered_dense_config}")
+    # warning: flexible array members are a C99 feature [-Wc99-extensions]
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-c99-extensions")
+  ];
+
+  cmakeBuildType = "Release";
+
+  preConfigure = ''
+    cp -R ${janet.src} ./janet-src
+    chmod -R u+w ./janet-src
+    cmakeFlagsArray+=("-DJANET_SOURCE_DIR=$(pwd)/janet-src")
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    mkdir -p .emscriptencache
+    export EM_CACHE=$(pwd)/.emscriptencache
+
+    emcmake cmake -S . -B . "''${cmakeFlags[@]}" "''${cmakeFlagsArray[@]}"
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    cmake --build .
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cmake --install . --prefix $out
+    mkdir -p $out/share/zelph/playground
+    cp bin/zelph.mjs bin/zelph.wasm $out/share/zelph/playground/
+    cp ${src}/src/wasm/web/* $out/share/zelph/playground/
+
+    runHook postInstall
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    runHook postCheck
+  '';
+
+  postFixup = ''
+    makeWrapper ${lib.getExe serve} $out/bin/zelph-playground \
+      --prefix PATH : ${lib.makeBinPath [ xsel ]} \
+      --chdir $out/share/zelph/playground
+  '';
+
+  meta = zelph.meta // {
+    description = "Semantic network system and reasoning engine (WebAssembly)";
+    longDescription = ''
+      The playground is the complete zelph reasoning engine — the same C++ core
+      as the native binaries — compiled to WebAssembly.
+
+      It runs entirely in your browser; nothing is sent to a server.
+    '';
+    mainProgram = "zelph-playground";
+  };
+}
