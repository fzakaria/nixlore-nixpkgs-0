From: "ZeStig" <69384921+zstg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] vicinae: move package.nix into the correct dir
Date: Thu, 09 Oct 2025 02:13:53 +0000
Message-ID: <450147.patch.5e77a4032a58@nixpkgs.nixlore.dev>
In-Reply-To: <450147@nixpkgs.nixlore.dev>
References: <450147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450147/commits/5e77a4032a58e3eefd955205778cbbddd0c1b6fc
X-GitHub-Login: zstg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 150 ++++++++++++++++++++++++++++
 pkgs/by-name/vicinae/package.nix    | 150 ----------------------------
 2 files changed, 150 insertions(+), 150 deletions(-)
 create mode 100644 pkgs/by-name/vi/vicinae/package.nix
 delete mode 100644 pkgs/by-name/vicinae/package.nix

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
new file mode 100644
index 000000000000..ad7bf94c9d1b
--- /dev/null
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -0,0 +1,150 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  kdePackages,
+  rapidfuzz-cpp,
+  protobuf,
+  grpc-tools,
+  nodejs,
+  minizip-ng,
+  cmark-gfm,
+  libqalculate,
+  ninja,
+  lib,
+  fetchNpmDeps,
+  protoc-gen-js,
+  rsync,
+  which,
+  autoPatchelfHook,
+  writeShellScriptBin,
+  minizip,
+  qt6,
+  typescript,
+  wayland,
+}:
+let
+  _src = fetchFromGitHub {
+    owner = "vicinaehq";
+    repo = "vicinae";
+    tag = "v0.14.3";
+    hash = "sha256-cVzfx3S/no3Wdp7fnjiOuqEJ2p3rXcBIxHjOalZkK08=";
+};
+  apiDeps = fetchNpmDeps {
+    src = "${_src}/typescript/api";
+    hash = "sha256-dSHEzw15lSRRbldl9PljuWFf2htdG+HgSeKPAB88RBg=";
+  };
+  ts-protoc-gen-wrapper = writeShellScriptBin "protoc-gen-ts_proto" ''
+    exec node /build/source/vicinae-upstream/typescript/api/node_modules/.bin/protoc-gen-ts_proto
+  '';
+  extensionManagerDeps = fetchNpmDeps {
+    src = "${_src}/typescript/extension-manager";
+    hash = "sha256-dSHEzw15lSRRbldl9PljuWFf2htdG+HgSeKPAB88RBg=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vicinae";
+  version = "0.14.3";
+
+  src = _src;
+
+  cmakeFlags = [
+    "-DVICINAE_PROVENANCE=nix"
+    "-DINSTALL_NODE_MODULES=OFF"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    "-DCMAKE_INSTALL_DATAROOTDIR=share"
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  nativeBuildInputs = [
+    ts-protoc-gen-wrapper
+    extensionManagerDeps
+    autoPatchelfHook
+    cmake
+    ninja
+    nodejs
+    pkg-config
+    qt6.wrapQtAppsHook
+    rapidfuzz-cpp
+    protoc-gen-js
+    protobuf
+    grpc-tools
+    which
+    rsync
+    typescript
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qtwayland
+    qt6.qtdeclarative
+    qt6.qt5compat
+    wayland
+    kdePackages.qtkeychain
+    kdePackages.layer-shell-qt
+    minizip
+    grpc-tools
+    protobuf
+    nodejs
+    minizip-ng
+    cmark-gfm
+    libqalculate
+  ];
+  configurePhase = ''
+    cmake -G Ninja -B build $cmakeFlags
+  '';
+
+  buildPhase = ''
+    buildDir=$PWD
+    echo $buildDir
+    export npm_config_cache=${apiDeps}
+    cd $buildDir/typescript/api
+    npm i --ignore-scripts
+    patchShebangs $buildDir/typescript/api
+    npm rebuild --foreground-scripts
+    export npm_config_cache=${extensionManagerDeps}
+    cd $buildDir/typescript/extension-manager
+    npm i --ignore-scripts
+    patchShebangs $buildDir/typescript/extension-manager
+    npm rebuild --foreground-scripts
+    cd $buildDir
+    cmake --build build
+    cd $buildDir
+  '';
+
+  dontWrapQtApps = true;
+  # preFixup = ''
+  #   wrapQtApp "$out/bin/vicinae" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
+  # '';
+  postFixup = ''
+    wrapProgram $out/bin/vicinae \
+    --prefix PATH : ${
+      lib.makeBinPath [
+        nodejs
+        qt6.qtwayland
+        wayland
+        (placeholder "out")
+      ]
+    }
+  '';
+
+  installPhase = ''
+    cmake --install build
+  '';
+
+  meta = with lib; {
+    description = "A focused launcher for your desktop — native, fast, extensible";
+    homepage = "https://github.com/vicinaehq/vicinae";
+    license = licenses.gpl3Plus;
+    mainProgram = "vicinae";
+    maintainers = with maintainers; [ zstg ];
+    platforms = platforms.linux;
+  };
+  passthru = {
+    inherit apiDeps extensionManagerDeps;
+  };
+})
diff --git a/pkgs/by-name/vicinae/package.nix b/pkgs/by-name/vicinae/package.nix
deleted file mode 100644
index ad7bf94c9d1b..000000000000
--- a/pkgs/by-name/vicinae/package.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  kdePackages,
-  rapidfuzz-cpp,
-  protobuf,
-  grpc-tools,
-  nodejs,
-  minizip-ng,
-  cmark-gfm,
-  libqalculate,
-  ninja,
-  lib,
-  fetchNpmDeps,
-  protoc-gen-js,
-  rsync,
-  which,
-  autoPatchelfHook,
-  writeShellScriptBin,
-  minizip,
-  qt6,
-  typescript,
-  wayland,
-}:
-let
-  _src = fetchFromGitHub {
-    owner = "vicinaehq";
-    repo = "vicinae";
-    tag = "v0.14.3";
-    hash = "sha256-cVzfx3S/no3Wdp7fnjiOuqEJ2p3rXcBIxHjOalZkK08=";
-};
-  apiDeps = fetchNpmDeps {
-    src = "${_src}/typescript/api";
-    hash = "sha256-dSHEzw15lSRRbldl9PljuWFf2htdG+HgSeKPAB88RBg=";
-  };
-  ts-protoc-gen-wrapper = writeShellScriptBin "protoc-gen-ts_proto" ''
-    exec node /build/source/vicinae-upstream/typescript/api/node_modules/.bin/protoc-gen-ts_proto
-  '';
-  extensionManagerDeps = fetchNpmDeps {
-    src = "${_src}/typescript/extension-manager";
-    hash = "sha256-dSHEzw15lSRRbldl9PljuWFf2htdG+HgSeKPAB88RBg=";
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vicinae";
-  version = "0.14.3";
-
-  src = _src;
-
-  cmakeFlags = [
-    "-DVICINAE_PROVENANCE=nix"
-    "-DINSTALL_NODE_MODULES=OFF"
-    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
-    "-DCMAKE_INSTALL_DATAROOTDIR=share"
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
-
-  nativeBuildInputs = [
-    ts-protoc-gen-wrapper
-    extensionManagerDeps
-    autoPatchelfHook
-    cmake
-    ninja
-    nodejs
-    pkg-config
-    qt6.wrapQtAppsHook
-    rapidfuzz-cpp
-    protoc-gen-js
-    protobuf
-    grpc-tools
-    which
-    rsync
-    typescript
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtsvg
-    qt6.qttools
-    qt6.qtwayland
-    qt6.qtdeclarative
-    qt6.qt5compat
-    wayland
-    kdePackages.qtkeychain
-    kdePackages.layer-shell-qt
-    minizip
-    grpc-tools
-    protobuf
-    nodejs
-    minizip-ng
-    cmark-gfm
-    libqalculate
-  ];
-  configurePhase = ''
-    cmake -G Ninja -B build $cmakeFlags
-  '';
-
-  buildPhase = ''
-    buildDir=$PWD
-    echo $buildDir
-    export npm_config_cache=${apiDeps}
-    cd $buildDir/typescript/api
-    npm i --ignore-scripts
-    patchShebangs $buildDir/typescript/api
-    npm rebuild --foreground-scripts
-    export npm_config_cache=${extensionManagerDeps}
-    cd $buildDir/typescript/extension-manager
-    npm i --ignore-scripts
-    patchShebangs $buildDir/typescript/extension-manager
-    npm rebuild --foreground-scripts
-    cd $buildDir
-    cmake --build build
-    cd $buildDir
-  '';
-
-  dontWrapQtApps = true;
-  # preFixup = ''
-  #   wrapQtApp "$out/bin/vicinae" --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
-  # '';
-  postFixup = ''
-    wrapProgram $out/bin/vicinae \
-    --prefix PATH : ${
-      lib.makeBinPath [
-        nodejs
-        qt6.qtwayland
-        wayland
-        (placeholder "out")
-      ]
-    }
-  '';
-
-  installPhase = ''
-    cmake --install build
-  '';
-
-  meta = with lib; {
-    description = "A focused launcher for your desktop — native, fast, extensible";
-    homepage = "https://github.com/vicinaehq/vicinae";
-    license = licenses.gpl3Plus;
-    mainProgram = "vicinae";
-    maintainers = with maintainers; [ zstg ];
-    platforms = platforms.linux;
-  };
-  passthru = {
-    inherit apiDeps extensionManagerDeps;
-  };
-})
