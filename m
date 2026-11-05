From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oxidezap: init at 0-unstable-2026-11-01
Date: Thu, 05 Nov 2026 11:52:53 +0000
Message-ID: <583588.patch.97c0da86644c@nixpkgs.nixlore.dev>
In-Reply-To: <583588@nixpkgs.nixlore.dev>
References: <583588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583588/commits/97c0da86644cf802bb11c64a456b2555c3de51d7
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ox/oxidezap/package.nix | 146 +++++++++++++++++++++++++++
 1 file changed, 146 insertions(+)
 create mode 100644 pkgs/by-name/ox/oxidezap/package.nix

diff --git a/pkgs/by-name/ox/oxidezap/package.nix b/pkgs/by-name/ox/oxidezap/package.nix
new file mode 100644
index 000000000000..8ebed6bfe9ea
--- /dev/null
+++ b/pkgs/by-name/ox/oxidezap/package.nix
@@ -0,0 +1,146 @@
+{
+  lib,
+  rustPlatform,
+  runtimeShell,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  nasm,
+  protobuf,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  alsa-lib,
+  fontconfig,
+  makeFontsConf,
+  dejavu_fonts,
+  freetype,
+  libxkbcommon,
+  libxcb,
+  wayland,
+  vulkan-loader,
+  libGL,
+  sqlite,
+  libopus,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oxidezap";
+  version = "0-unstable-2026-11-01";
+
+  __structuredAttrs = true;
+
+  # The following revision raises the minimum Rust version to 1.99.1.
+  src = fetchFromGitHub {
+    owner = "oxidezap";
+    repo = "client";
+    rev = "ad9f63c5f3d262a5d7677d78c55d2d7d90197c34";
+    hash = "sha256-hYeFWi5qa9h4ni8e7fuc6I9IGgl4t3ES7pUIOT/uA2o=";
+  };
+
+  cargoHash = "sha256-68zpLVhfXwaxy0t+gHs606+fLX1Exml3IBOecMytS6o=";
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    nasm
+    protobuf
+    makeBinaryWrapper
+    copyDesktopItems
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    fontconfig
+    freetype
+    libxkbcommon
+    libxcb
+    wayland
+    sqlite
+    libopus
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  postPatch = ''
+    # Use the Nixpkgs linker and system SQLite configuration.
+    rm .cargo/config.toml
+
+    # The daemon's launch tests create an executable shell script.
+    substituteInPlace crates/daemon/src/window/native.rs \
+      --replace-fail '#!/bin/sh' '#!${runtimeShell}'
+
+    # Link against the maintained system Opus instead of the bundled copy.
+    substituteInPlace $cargoDepsCopy/*/opusic-sys-*/Cargo.toml \
+      --replace-fail 'default = ["bundled"]' 'default = []'
+  '';
+
+  env = {
+    # Full LTO across the GUI and daemon is expensive in build time and memory.
+    CARGO_PROFILE_RELEASE_LTO = "thin";
+    OXIDEZAP_REV = finalAttrs.src.rev;
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
+    OPUS_LIB_DIR = "${lib.getLib libopus}/lib";
+  };
+
+  cargoBuildFlags = [
+    "--bin=oxidezap"
+    "--bin=oxidezapd"
+    "--bin=oxidezap-cli"
+  ];
+
+  cargoTestFlags = [
+    "--workspace"
+    "--all-features"
+  ];
+
+  checkType = "debug";
+
+  preCheck = ''
+    # GPUI's layout tests need a real font in the sandbox.
+    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ dejavu_fonts ]; }}
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "org.oxidezap.client.local";
+      desktopName = "OxideZap";
+      comment = "WhatsApp client";
+      exec = "oxidezap";
+      icon = "org.oxidezap.client.local";
+      startupWMClass = "org.oxidezap.client.local";
+      categories = [
+        "Network"
+        "InstantMessaging"
+      ];
+      startupNotify = true;
+    })
+  ];
+
+  postInstall = ''
+    install -Dm644 packaging/linux/org.oxidezap.client.local.png \
+      $out/share/pixmaps/org.oxidezap.client.local.png
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/oxidezap \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libxkbcommon
+          wayland
+          vulkan-loader
+          libGL
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Unofficial WhatsApp client with a GPUI desktop interface";
+    homepage = "https://github.com/oxidezap/client";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.domenkozar ];
+    mainProgram = "oxidezap";
+    platforms = lib.platforms.linux;
+  };
+})
