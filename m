From: "zstg" <o0vckutt@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] vicinae: Package v0.14.3
Date: Thu, 09 Oct 2025 02:13:51 +0000
Message-ID: <450147.patch.2ff74def3a95@nixpkgs.nixlore.dev>
In-Reply-To: <450147@nixpkgs.nixlore.dev>
References: <450147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450147/commits/2ff74def3a95bb2f586ff4ba8eef9b16fc75dd84
X-GitHub-Login: zstg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vicinae/package.nix | 150 +++++++++++++++++++++++++++++++
 1 file changed, 150 insertions(+)
 create mode 100644 pkgs/by-name/vicinae/package.nix

diff --git a/pkgs/by-name/vicinae/package.nix b/pkgs/by-name/vicinae/package.nix
new file mode 100644
index 000000000000..ad7bf94c9d1b
--- /dev/null
+++ b/pkgs/by-name/vicinae/package.nix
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
