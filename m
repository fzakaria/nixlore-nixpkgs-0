From: "FraI3mega" <projeapp2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lookout: 0.3.11 -> 0.4.2
Date: Thu, 19 Nov 2026 19:10:23 +0000
Message-ID: <590560.patch.8b644a9e7eea@nixpkgs.nixlore.dev>
In-Reply-To: <590560@nixpkgs.nixlore.dev>
References: <590560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590560/commits/8b644a9e7eeaefb5d6a1548528a842c837684970
X-GitHub-Login: FraI3mega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookout/package.nix          | 116 +++++++++----------
 pkgs/by-name/lo/lookout/remove-updater.patch |  60 ++--------
 2 files changed, 67 insertions(+), 109 deletions(-)

diff --git a/pkgs/by-name/lo/lookout/package.nix b/pkgs/by-name/lo/lookout/package.nix
index e858ab35f23d..a108f5fc51a0 100644
--- a/pkgs/by-name/lo/lookout/package.nix
+++ b/pkgs/by-name/lo/lookout/package.nix
@@ -3,8 +3,6 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  fetchNpmDeps,
-  cargo-tauri,
   glib-networking,
   gst_all_1,
   gtk3,
@@ -13,17 +11,24 @@
   libclang,
   libgbm,
   librsvg,
-  nodejs,
-  npmHooks,
+  sqlite,
+  libxkbcommon,
+  libx11,
+  libxrandr,
+  libxcb,
   openssl,
   pipewire,
   pkg-config,
-  webkitgtk_4_1,
   wrapGAppsHook4,
+  webkitgtk_4_1,
+  vulkan-loader,
+  wayland,
+  libglvnd,
+  perl,
 }:
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: rec {
   pname = "lookout";
-  version = "0.3.11";
+  version = "0.4.2";
 
   __structuredAttrs = true;
 
@@ -31,39 +36,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "hackclub";
     repo = "lookout";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WF+1nUX+JmYZIeXYLdO5FbTh52FbdL77ob0kYnHTgl0=";
+    hash = "sha256-nLTPchUIKnXosw/pKJnITrzdJLGbbabgqKK4vgsqEbY=";
   };
 
   patches = [ ./remove-updater.patch ];
 
-  cargoRoot = "clients/desktop/src-tauri";
+  cargoRoot = "clients/native";
   buildAndTestSubdir = finalAttrs.cargoRoot;
-  cargoHash = "sha256-eNVTOu1KyM0aJX3X5/YNq4W6EKa2dfSBn6NZRtEJWbA=";
-
-  # upstream src/window_shape.rs doctest embeds ASCII-art (┌───┐) that the
-  # rustdoc lexer rejects; the real unit/integration tests all pass
+  cargoHash = "sha256-I21uYvRICUW4uvp32s4xXcDbA2zJk0g0tqDawXxZfcM=";
+  cargoBuildFlags = [
+    "-p"
+    "lookout-native"
+  ];
   cargoTestFlags = [
-    "--lib"
-    "--bins"
-    "--tests"
+    "-p"
+    "lookout-native"
   ];
 
-  npmDeps = fetchNpmDeps {
-    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    inherit (finalAttrs) src;
-    fetcherVersion = 2;
-    hash = "sha256-1BYF8hfXNctFi/KZYj3j1lbAa/qyXU+4fEI4nYjuhGY=";
-  };
-
   nativeBuildInputs = [
-    cargo-tauri.hook
-    libclang.lib
-    nodejs
-    npmHooks.npmConfigHook
     pkg-config
+    perl
+    libclang.lib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
 
+  # required to fix the update nag
+  preConfigure = ''
+    bash clients/native/packaging/version.sh --set "${version}"
+  '';
+
   env = {
     LIBCLANG_PATH = "${libclang.lib}/lib";
     BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${stdenv.cc.libc.dev}/include -isystem ${libclang.lib}/lib/clang/${lib.versions.major libclang.version}/include";
@@ -84,51 +85,44 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     pipewire
     webkitgtk_4_1
+    sqlite
+    vulkan-loader
+    wayland
+    libx11
+    libxrandr
+    libxcb
+    libxkbcommon
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # libappindicator-sys dlopens "libayatana-appindicator3.so.1" at runtime;
-    # hardpoint it to the store path so the tray icon resolves.
-    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
-      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
-
-    # Drop beforeBuildCommand entirely: tauri would re-run the frontend
-    # build here, but nixpkgs already does it in preBuild.
-    substituteInPlace clients/desktop/src-tauri/tauri.conf.json \
-      --replace-fail '"beforeDevCommand": "npm run dev",' '"beforeDevCommand": "npm run dev"' \
-      --replace-fail '"beforeBuildCommand": "npm run build"' ""
-
-    # Neutralize the frontend background updater (30-min check + auto-install).
-    # The Rust plugin is gone, so `check()` would reject at runtime every
-    # launch; stub the hook to an idle phase instead. UpdatePill renders
-    # nothing for state === "idle", so the UI is unchanged.
-    cat > clients/desktop/src/hooks/useAppUpdate.ts <<'EOF'
-    export type UpdatePhase =
-      | { state: "idle" }
-      | { state: "downloading"; version: string; progress: number }
-      | { state: "ready"; version: string }
-      | { state: "installing"; version: string };
-
-    export function useAppUpdate(): { phase: UpdatePhase; restart: () => void } {
-      return { phase: { state: "idle" }, restart: () => {} };
-    }
-    EOF
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          vulkan-loader
+          wayland
+          libxkbcommon
+          libglvnd
+          libx11
+          libxcb
+        ]
+      }"
+    )
   '';
 
-  preBuild = ''
-    # npm workspaces: build deps in dependency order before `vite build`
-    npm run build -w @lookout/shared
-    npm run build -w @lookout/react
-    npm run build -w @lookout/desktop
+  postInstall = ''
+    install -Dm644 clients/native/packaging/linux/com.hackclub.lookout.desktop $out/share/applications/com.hackclub.lookout.desktop
+    install -Dm644 clients/native/assets/app-icon.png $out/share/icons/hicolor/128x128/apps/com.hackclub.lookout.png
   '';
 
   meta = {
     description = "Hack Club time-tracking desktop app that captures periodic screenshots";
     homepage = "https://github.com/hackclub/lookout";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ cloudglides ];
+    maintainers = with lib.maintainers; [
+      cloudglides
+    ];
     platforms = lib.platforms.linux;
-    mainProgram = "lookout-desktop";
+    mainProgram = "lookout";
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
 })
diff --git a/pkgs/by-name/lo/lookout/remove-updater.patch b/pkgs/by-name/lo/lookout/remove-updater.patch
index c1ba6b7f9ef9..98e1424470a1 100644
--- a/pkgs/by-name/lo/lookout/remove-updater.patch
+++ b/pkgs/by-name/lo/lookout/remove-updater.patch
@@ -1,49 +1,13 @@
-diff --git a/clients/desktop/src-tauri/Cargo.toml b/clients/desktop/src-tauri/Cargo.toml
-index 1234567..abcdefg 100644
---- a/clients/desktop/src-tauri/Cargo.toml
-+++ b/clients/desktop/src-tauri/Cargo.toml
-@@ -17,6 +17,7 @@ debug = true
+diff --git a/clients/native/crates/lookout-native/src/main.rs b/clients/native/crates/lookout-native/src/main.rs
+index da01dbc..1debce5 100644
+--- a/clients/native/crates/lookout-native/src/main.rs
++++ b/clients/native/crates/lookout-native/src/main.rs
+@@ -94,7 +94,7 @@ fn main() {
+     crash::self_test();
+     // Before any window: roll back a version that never became healthy, or
+     // install a staged update and relaunch (exits in both cases).
+-    updater::boot(&initial_urls);
++    // updater::boot(&initial_urls); // removed: Nixpkgs policy
  
- [package]
-+# tauri-plugin-updater removed (nixpkgs policy: no self-updating apps)
- name = "lookout-desktop"
- version = "0.3.10"
- edition = "2021"
-
-diff --git a/clients/desktop/src-tauri/src/lib.rs b/clients/desktop/src-tauri/src/lib.rs
-index 1234567..abcdefg 100644
---- a/clients/desktop/src-tauri/src/lib.rs
-+++ b/clients/desktop/src-tauri/src/lib.rs
-@@ -3671,7 +3671,7 @@ pub fn run() {
-         .plugin(tauri_plugin_http::init())
-         .plugin(tauri_plugin_macos_permissions::init())
-         .plugin(tauri_plugin_opener::init())
-         .plugin(tauri_plugin_liquid_glass::init())
--        .plugin(tauri_plugin_updater::Builder::new().build())
-+        // .plugin(tauri_plugin_updater::Builder::new().build()) // removed: nixpkgs policy
-         .plugin(tauri_plugin_notification::init())
-         .manage(AppState {
-diff --git a/clients/desktop/src-tauri/tauri.conf.json b/clients/desktop/src-tauri/tauri.conf.json
-index 1234567..abcdefg 100644
---- a/clients/desktop/src-tauri/tauri.conf.json
-+++ b/clients/desktop/src-tauri/tauri.conf.json
-@@ -38,7 +38,7 @@
-   "bundle": {
-     "active": true,
--    "createUpdaterArtifacts": true,
-+    "createUpdaterArtifacts": false,
-     "targets": [
-       "app",
-       "dmg",
-
-diff --git a/clients/desktop/src-tauri/capabilities/default.json b/clients/desktop/src-tauri/capabilities/default.json
-index 1234567..abcdefg 100644
---- a/clients/desktop/src-tauri/capabilities/default.json
-+++ b/clients/desktop/src-tauri/capabilities/default.json
-@@ -20,7 +20,6 @@
-     "deep-link:default",
-     "macos-permissions:default",
--    "updater:default",
-     "notification:default",
-     "core:webview:allow-create-webview-window",
-     "core:window:allow-close",
+     let runtime = tokio::runtime::Builder::new_multi_thread()
+         .worker_threads(4)
