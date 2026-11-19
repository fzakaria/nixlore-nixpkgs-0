From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anomaly-hex: 3.3.0 -> 3.4.0, add aarch64-darwin support
Date: Thu, 19 Nov 2026 06:47:10 +0000
Message-ID: <590251.patch.07053d548fd9@nixpkgs.nixlore.dev>
In-Reply-To: <590251@nixpkgs.nixlore.dev>
References: <590251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590251/commits/07053d548fd98683c3032685509da85358a5a795
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the notarized macOS release zip on aarch64-darwin, since the
Rust
build needs xcode-select and Apple Swift frameworks that are unavailable
in the sandbox. Linux still builds from source.

Add an `update.sh` that refreshes the Linux source and cargo hashes and
the Darwin zip hash together, and add kaynetik as a maintainer.

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/an/anomaly-hex/package.nix | 261 +++++++++++++++---------
 pkgs/by-name/an/anomaly-hex/update.sh   |  10 +
 2 files changed, 172 insertions(+), 99 deletions(-)
 create mode 100755 pkgs/by-name/an/anomaly-hex/update.sh

diff --git a/pkgs/by-name/an/anomaly-hex/package.nix b/pkgs/by-name/an/anomaly-hex/package.nix
index de0fdb00d5b5..dc1f7521cca1 100644
--- a/pkgs/by-name/an/anomaly-hex/package.nix
+++ b/pkgs/by-name/an/anomaly-hex/package.nix
@@ -1,7 +1,11 @@
 {
   lib,
+  stdenv,
+  stdenvNoCC,
   rustPlatform,
   fetchFromGitHub,
+  fetchurl,
+  unzip,
   pkg-config,
   cmake,
   python3,
@@ -24,17 +28,21 @@
   wl-clipboard,
   wtype,
   makeWrapper,
+  makeBinaryWrapper,
   autoAddDriverRunpath,
   symlinkJoin,
+  util-linux,
   libx11,
   libxcb,
   libxcursor,
   libxrandr,
   libxi,
-  nix-update-script,
 }:
 
 let
+  pname = "anomaly-hex";
+  version = "3.4.0";
+
   alsaPlugins = symlinkJoin {
     name = "anomaly-hex-alsa-plugins";
     paths = [
@@ -42,108 +50,163 @@ let
       "${alsa-plugins}/lib/alsa-lib"
     ];
   };
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "anomaly-hex";
-  version = "3.3.0";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "anomalyco";
-    repo = "hex";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-LhtYNTzZ2au14c5bG7v+Ps2KUC9r6mBFtp9mg7FmOOQ=";
-  };
-
-  cargoHash = "sha256-cXGE2nx/imST9BI9f3E26/NPbpu+FX+7q/FdcWMwNh0=";
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    python3
-    shaderc
-    makeWrapper
-    autoAddDriverRunpath
-  ];
-
-  buildInputs = [
-    vulkan-headers
-    vulkan-loader
-    spirv-headers
-    openblas
-    alsa-lib
-    openssl
-    libxkbcommon
-    wayland
-    fontconfig
-    freetype
-    libx11
-    libxcb
-    libxcursor
-    libxrandr
-    libxi
-  ];
-
-  # The OpenCode integration tests make HTTP requests through curl
-  nativeCheckInputs = [ curl ];
-
-  dontUseCmakeConfigure = true;
-
-  env = {
-    OPENSSL_NO_VENDOR = "1";
-    BLA_VENDOR = "OpenBLAS";
-  };
-
-  # Desktop and installed-model tests are #[ignore]d upstream
-  preCheck = ''
-    export HOME="$TMPDIR/hex-test-home"
-    mkdir -p "$HOME"
-  '';
-
-  postInstall = ''
-    install -Dm644 packaging/anomaly.hex.desktop $out/share/applications/anomaly.hex.desktop
-    substituteInPlace $out/share/applications/anomaly.hex.desktop \
-      --replace-fail '@HEX_BIN@' "$out/bin/hex"
-    mkdir -p $out/share/icons
-    cp -R packaging/linux/icons/hicolor $out/share/icons/hicolor
-  '';
-
-  # Vulkan, OpenBLAS, ALSA, Wayland, PipeWire and VA-API are loaded at runtime
-  postFixup = ''
-    wrapProgram $out/bin/hex \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          curl
-          wl-clipboard
-          wtype
-          ffmpeg-headless
-        ]
-      } \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          vulkan-loader
-          openblas
-          alsa-lib
-          wayland
-          libxkbcommon
-          fontconfig
-          pipewire
-          libva
-        ]
-      } \
-      --set ALSA_PLUGIN_DIR ${alsaPlugins}
-  '';
-
-  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Local-first voice dictation";
     homepage = "https://anoma.ly/hex/";
-    changelog = "https://github.com/anomalyco/hex/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/anomalyco/hex/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ MarkusZoppelt ];
+    maintainers = with lib.maintainers; [
+      MarkusZoppelt
+      kaynetik
+    ];
     mainProgram = "hex";
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
   };
-})
+
+  # Darwin repackages the notarized release zip: build.rs needs xcode-select
+  # and Apple Swift frameworks that are unavailable in the sandbox
+  darwin = stdenvNoCC.mkDerivation {
+    inherit pname version;
+
+    __structuredAttrs = true;
+
+    src = fetchurl {
+      url = "https://github.com/anomalyco/hex/releases/download/v${version}/hex-${version}-macos-arm64.zip";
+      hash = "sha256-GrAkLcO7ARyIVokDy/Hp0wMQhnpG9RaDCYU9b4tMplA=";
+    };
+
+    nativeBuildInputs = [
+      unzip
+      makeBinaryWrapper
+    ];
+
+    sourceRoot = ".";
+
+    dontBuild = true;
+
+    # Rewriting Mach-O files would invalidate the code signature
+    dontFixup = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications $out/bin
+      cp -R Hex.app $out/Applications/Hex.app
+      makeBinaryWrapper $out/Applications/Hex.app/Contents/MacOS/hex $out/bin/hex
+
+      runHook postInstall
+    '';
+
+    passthru.updateScript = ./update.sh;
+
+    meta = meta // {
+      description = "Local-first voice dictation (prebuilt macOS app)";
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    };
+  };
+
+  linux = rustPlatform.buildRustPackage {
+    inherit pname version;
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "anomalyco";
+      repo = "hex";
+      tag = "v${version}";
+      hash = "sha256-SF0ZHokSzko63aoa3VvFtLhsQBg5XqZoqaG3TjMdqdw=";
+    };
+
+    cargoHash = "sha256-KoWOxFIrf0JlgPJoRkAH/zACMvzpkZtjRmu3UmHwAuo=";
+
+    nativeBuildInputs = [
+      pkg-config
+      cmake
+      python3
+      shaderc
+      makeWrapper
+      autoAddDriverRunpath
+    ];
+
+    buildInputs = [
+      vulkan-headers
+      vulkan-loader
+      spirv-headers
+      openblas
+      alsa-lib
+      openssl
+      libxkbcommon
+      wayland
+      fontconfig
+      freetype
+      libx11
+      libxcb
+      libxcursor
+      libxrandr
+      libxi
+    ];
+
+    # The OpenCode tests use curl; the adoption test runs the Linux installer, which needs flock
+    nativeCheckInputs = [
+      curl
+      util-linux
+    ];
+
+    dontUseCmakeConfigure = true;
+
+    env = {
+      OPENSSL_NO_VENDOR = "1";
+      BLA_VENDOR = "OpenBLAS";
+    };
+
+    # Desktop and installed-model tests are #[ignore]d upstream
+    preCheck = ''
+      export HOME="$TMPDIR/hex-test-home"
+      mkdir -p "$HOME"
+    '';
+
+    postInstall = ''
+      install -Dm644 packaging/anomaly.hex.desktop $out/share/applications/anomaly.hex.desktop
+      substituteInPlace $out/share/applications/anomaly.hex.desktop \
+        --replace-fail '@HEX_BIN@' "$out/bin/hex"
+      mkdir -p $out/share/icons
+      cp -R packaging/linux/icons/hicolor $out/share/icons/hicolor
+    '';
+
+    # Vulkan, OpenBLAS, ALSA, Wayland, PipeWire and VA-API are loaded at runtime
+    postFixup = ''
+      wrapProgram $out/bin/hex \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            curl
+            wl-clipboard
+            wtype
+            ffmpeg-headless
+          ]
+        } \
+        --prefix LD_LIBRARY_PATH : ${
+          lib.makeLibraryPath [
+            vulkan-loader
+            openblas
+            alsa-lib
+            wayland
+            libxkbcommon
+            fontconfig
+            pipewire
+            libva
+          ]
+        } \
+        --set ALSA_PLUGIN_DIR ${alsaPlugins}
+    '';
+
+    passthru.updateScript = ./update.sh;
+
+    inherit meta;
+  };
+in
+if stdenv.hostPlatform.isDarwin then darwin else linux
diff --git a/pkgs/by-name/an/anomaly-hex/update.sh b/pkgs/by-name/an/anomaly-hex/update.sh
new file mode 100755
index 000000000000..82ef2a1cae8d
--- /dev/null
+++ b/pkgs/by-name/an/anomaly-hex/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p bash nix-update
+
+set -euo pipefail
+
+# Linux: version, source hash and cargoHash
+nix-update --system x86_64-linux anomaly-hex
+
+# Darwin: refresh the prebuilt zip hash for the version set above
+nix-update --system aarch64-darwin --version=skip --src-only anomaly-hex
