From: "lanovets" <lanovets@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] newbee-ocr: init at 0.2.3
Date: Mon, 19 Oct 2026 08:30:12 +0000
Message-ID: <575881.patch.464141de2301@nixpkgs.nixlore.dev>
In-Reply-To: <575881@nixpkgs.nixlore.dev>
References: <575881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575881/commits/464141de23010b926270ba3d8eca5cf14af28b7c
X-GitHub-Login: lanovets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacement for rust-paddle-ocr, the current CLI from the same upstream
author; `rust-paddle-ocr` remains as an alias that throws with the new
name. Runs `nbocr --version` and a small OCR smoke test in installCheck.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 .../ne/newbee-ocr/mnn-drop-strict-ansi.patch  | 10 ++
 pkgs/by-name/ne/newbee-ocr/package.nix        | 91 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/ne/newbee-ocr/mnn-drop-strict-ansi.patch
 create mode 100644 pkgs/by-name/ne/newbee-ocr/package.nix

diff --git a/pkgs/by-name/ne/newbee-ocr/mnn-drop-strict-ansi.patch b/pkgs/by-name/ne/newbee-ocr/mnn-drop-strict-ansi.patch
new file mode 100644
index 000000000000..e6641d8ddc63
--- /dev/null
+++ b/pkgs/by-name/ne/newbee-ocr/mnn-drop-strict-ansi.patch
@@ -0,0 +1,10 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -363,7 +363,6 @@
+ endif()
+ 
+ if(CMAKE_SYSTEM_NAME MATCHES "^Linux")
+-    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -D__STRICT_ANSI__")
+     if(CMAKE_SYSTEM_PROCESSOR MATCHES "^armv7")
+         add_definitions(-mfpu=neon)    #please define in project/cross-compile/arm.toolchain.cmake
+     endif()
diff --git a/pkgs/by-name/ne/newbee-ocr/package.nix b/pkgs/by-name/ne/newbee-ocr/package.nix
new file mode 100644
index 000000000000..d552a96e66ad
--- /dev/null
+++ b/pkgs/by-name/ne/newbee-ocr/package.nix
@@ -0,0 +1,91 @@
+{
+  applyPatches,
+  cmake,
+  dejavu_fonts,
+  fetchFromGitHub,
+  imagemagick,
+  lib,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+let
+  mnn = applyPatches {
+    name = "MNN-3.4.1-source";
+    src = fetchFromGitHub {
+      owner = "alibaba";
+      repo = "MNN";
+      tag = "3.4.1";
+      hash = "sha256-Q0mz/98TT+lpIYpTz3Wt99OdV4yOFzhkD+N025agP20=";
+    };
+    patches = [
+      # MNN adds -D__STRICT_ANSI__ on Linux; under GCC 16 it triggers a
+      # redefinition of std::abs(__int128) in libstdc++ (gnu++11 mode).
+      # Still present in MNN 3.6.1, so carry the patch.
+      ./mnn-drop-strict-ansi.patch
+    ];
+  };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "newbee-ocr";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "zibo-chen";
+    repo = "newbee-ocr-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cm3T1RUv8Fo+8HQPZHKeX5/oZBUuzXwbwYj/6U93iL4=";
+  };
+
+  cargoHash = "sha256-ThPbJJ3ORyvYHiBwYvwjc7MLkLC0jd/GE7P//ycoVeQ=";
+
+  __structuredAttrs = true;
+
+  buildFeatures = [ "ocr-rs/build-mnn-from-source" ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ openssl ];
+
+  env.MNN_SOURCE_DIR = mnn;
+
+  nativeInstallCheckInputs = [
+    imagemagick
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    magick -size 700x160 xc:white \
+      -font ${dejavu_fonts.minimal}/share/fonts/truetype/DejaVuSans.ttf \
+      -pointsize 96 -fill black -gravity center -annotate +0+0 '0123456789' \
+      ocr-smoke-test.png
+    $out/bin/nbocr r ocr-smoke-test.png | grep -q 0123456789
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line OCR tool based on ocr-rs";
+    homepage = "https://github.com/zibo-chen/newbee-ocr-cli";
+    changelog = "https://github.com/zibo-chen/newbee-ocr-cli/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      lanovets
+      linsui
+    ];
+    mainProgram = "nbocr";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1129652f47bb..6f46d9f6dbcb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2353,6 +2353,7 @@ mapAliases {
   runCommandNoCCLocal = warnAlias "'runCommandNoCCLocal' has been renamed to/replaced by 'runCommandLocal'" runCommandLocal; # Converted to warning 2025-10-28
   runescape = throw "'runescape' was removed due to a lack of maintenance, insecure dependencies, and incompatibility with Jagex accounts. Please consider using 'bolt-launcher' instead."; # Added 2026-02-24
   rust-hypervisor-firmware = throw "rust-hypervisor-firmware was removed, as it is no longer needed by Cloud Hypervisor and was broken"; # Added 2026-02-19
+  rust-paddle-ocr = throw "'rust-paddle-ocr' has been renamed to/replaced by 'newbee-ocr'"; # Added 2026-10-19
   rust-synapse-state-compress = throw "'rust-synapse-state-compress' has been renamed to/replaced by 'rust-synapse-compress-state'"; # Converted to throw 2025-10-27
   rustc-wasm32 = throw "'rustc-wasm32' has been renamed to/replaced by 'rustc'"; # Converted to throw 2025-10-27
   rustic-rs = throw "'rustic-rs' has been renamed to/replaced by 'rustic'"; # Converted to throw 2025-10-27
