From: "imcvampire" <anhnq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-switch: init at 3.15.0
Date: Tue, 26 May 2026 15:47:11 +0000
Message-ID: <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
In-Reply-To: <524489@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489/commits/9e7f02648690a137b57748d06035ef0064ede68b
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code - Opus 4.7
---
 pkgs/by-name/cc/cc-switch/package.nix | 138 ++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/cc/cc-switch/package.nix

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
new file mode 100644
index 000000000000..1dffaed612f0
--- /dev/null
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+
+  copyDesktopItems,
+  jq,
+  makeDesktopItem,
+  nodejs,
+  pkg-config,
+  pnpm_10,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  wrapGAppsHook3,
+
+  glib-networking,
+  libayatana-appindicator,
+  libsoup_3,
+  openssl,
+  webkitgtk_4_1,
+
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cc-switch";
+  version = "3.15.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "farion1231";
+    repo = "cc-switch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OR5GnHCa2hwpZw9mYIVHF4blQwzAnxtysPbLun8adAI=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-Vs+/KLICqciF7dnC3iRH9TFzNCtXDgOkWFPLxdwA0rE=";
+  };
+
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    # libappindicator-sys dlopens libayatana-appindicator3.so.1 at runtime; autoPatchelf can't catch it.
+    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+  '';
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-h2yvzz+TDOqAXDTsjjRL6vGLeqSSz3N1Id3H4dtI5nk=";
+
+  nativeBuildInputs = [
+    jq
+    nodejs
+    pnpmConfigHook
+    pnpm_10
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    copyDesktopItems
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    glib-networking
+    libayatana-appindicator
+    libsoup_3
+    openssl
+    webkitgtk_4_1
+  ];
+
+  # tauri-build embeds frontendDist (../dist) at compile time; populate it
+  # before cargo build runs.
+  preBuild = ''
+    pnpm run build:renderer
+  '';
+
+  # cc_switch_lib is an internal staticlib+cdylib+rlib; only the binary is needed.
+  # tauri/custom-protocol enables embedded-asset serving via `tauri://localhost/`;
+  # without it, WKWebView/webkit2gtk fall through to devUrl (http://localhost:3000)
+  # and blank-screen with NSURLErrorCannotConnectToHost.
+  cargoBuildFlags = [
+    "--bin"
+    "cc-switch"
+    "--features=tauri/custom-protocol"
+  ];
+
+  # Proxy startup test binds to a local address, which the darwin sandbox blocks.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=services::provider::tests::update_current_claude_provider_syncs_live_when_proxy_takeover_detected_without_backup"
+  ];
+
+  postInstall = ''
+    rm -rf $out/lib
+    install -Dm644 src-tauri/icons/32x32.png $out/share/icons/hicolor/32x32/apps/cc-switch.png
+    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/cc-switch.png
+    install -Dm644 src-tauri/icons/128x128@2x.png $out/share/icons/hicolor/256x256/apps/cc-switch.png
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "cc-switch";
+      desktopName = "CC Switch";
+      exec = finalAttrs.meta.mainProgram;
+      icon = "cc-switch";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Development"
+        "Utility"
+      ];
+      mimeTypes = [ "x-scheme-handler/ccswitch" ];
+      startupWMClass = "cc-switch";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "All-in-one assistant for Claude Code, Codex, OpenCode, Gemini CLI and other AI coding agents";
+    homepage = "https://ccswitch.io";
+    downloadPage = "https://github.com/farion1231/cc-switch";
+    changelog = "https://github.com/farion1231/cc-switch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "cc-switch";
+    maintainers = with lib.maintainers; [ imcvampire ];
+    platforms = lib.platforms.unix;
+  };
+})
