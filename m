From: "kenis" <1836362346@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cc-switch: use cargo-tauri.hook for Darwin .app bundle
Date: Tue, 14 Jul 2026 07:42:51 +0000
Message-ID: <541721.patch.6b73f87c491f@nixpkgs.nixlore.dev>
In-Reply-To: <541721@nixpkgs.nixlore.dev>
References: <541721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541721/commits/6b73f87c491fb5bc928d13ea80ca6a4f75b2f136
X-GitHub-Login: kenis1108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cc-switch/package.nix | 68 ++++++++++++---------------
 1 file changed, 30 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
index 12d0777d3ae4..8ca28d54106f 100644
--- a/pkgs/by-name/cc/cc-switch/package.nix
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -4,9 +4,10 @@
   rustPlatform,
   fetchFromGitHub,
 
-  copyDesktopItems,
+  cargo-tauri,
   jq,
-  makeDesktopItem,
+  makeBinaryWrapper,
+  moreutils,
   nodejs,
   pkg-config,
   pnpm_10,
@@ -48,7 +49,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-Vs+/KLICqciF7dnC3iRH9TFzNCtXDgOkWFPLxdwA0rE=";
   };
 
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+  postPatch = ''
+    jq '
+      del(.build.beforeBuildCommand) |
+      .bundle.createUpdaterArtifacts = false |
+      .plugins.updater.endpoints = []
+    ' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    jq '.bundle.macOS.signingIdentity = null' src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     # libappindicator-sys dlopens libayatana-appindicator3.so.1 at runtime; autoPatchelf can't catch it.
     substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
       --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
@@ -60,18 +71,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-gX32xCiVKHQ0BIIB9GyWHessIW30zbTcMZLtPJycxn8=";
 
   nativeBuildInputs = [
+    cargo-tauri.hook
     jq
+    moreutils
     nodejs
     pnpmConfigHook
     pnpm_10
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    copyDesktopItems
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
     wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    makeBinaryWrapper
   ];
 
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
     libayatana-appindicator
     libsoup_3
@@ -80,49 +95,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   # tauri-build embeds frontendDist (../dist) at compile time; populate it
-  # before cargo build runs.
+  # before cargo tauri build runs (beforeBuildCommand is stripped in postPatch).
   preBuild = ''
     pnpm run build:renderer
   '';
 
-  # cc_switch_lib is an internal staticlib+cdylib+rlib; only the binary is needed.
-  # tauri/custom-protocol enables embedded-asset serving via `tauri://localhost/`;
-  # without it, WKWebView/webkit2gtk fall through to devUrl (http://localhost:3000)
-  # and blank-screen with NSURLErrorCannotConnectToHost.
-  cargoBuildFlags = [
-    "--bin"
-    "cc-switch"
-    "--features=tauri/custom-protocol"
-  ];
+  # Upstream Cargo.lock resolves newer tauri crates than the pinned npm packages
+  # (e.g. tauri 2.10 vs @tauri-apps/api 2.8). cargo tauri build errors on that;
+  # the previous cargo-only packaging already shipped this combination.
+  tauriBuildFlags = [ "--ignore-version-mismatches" ];
 
   # Proxy startup test binds to a local address, which the darwin sandbox blocks.
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=services::provider::tests::update_current_claude_provider_syncs_live_when_proxy_takeover_detected_without_backup"
   ];
 
-  postInstall = ''
-    rm -rf $out/lib
-    install -Dm644 src-tauri/icons/32x32.png $out/share/icons/hicolor/32x32/apps/cc-switch.png
-    install -Dm644 src-tauri/icons/128x128.png $out/share/icons/hicolor/128x128/apps/cc-switch.png
-    install -Dm644 src-tauri/icons/128x128@2x.png $out/share/icons/hicolor/256x256/apps/cc-switch.png
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/bin"
+    makeWrapper "$out/Applications/CC Switch.app/Contents/MacOS/cc-switch" "$out/bin/cc-switch"
   '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "cc-switch";
-      desktopName = "CC Switch";
-      exec = finalAttrs.meta.mainProgram;
-      icon = "cc-switch";
-      comment = finalAttrs.meta.description;
-      categories = [
-        "Development"
-        "Utility"
-      ];
-      mimeTypes = [ "x-scheme-handler/ccswitch" ];
-      startupWMClass = "cc-switch";
-    })
-  ];
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -133,6 +125,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "cc-switch";
     maintainers = with lib.maintainers; [ imcvampire ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
