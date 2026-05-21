From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/9]_nuclear:_0.6.48_=E2=86=92_1.37.3?=
Date: Thu, 21 May 2026 17:57:38 +0000
Message-ID: <522744.patch.1b243bb2c535@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744/commits/1b243bb2c535e3fd57a8f5a77b7af8384ba2f691
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate from AppImage repackaging to building from source using `rustPlatform.buildRustPackage` with `cargo-tauri`
- replace `fetchurl` (AppImage binary) with `fetchFromGitHub` fetching the `player@1.37.3` tag
- add `fetchPnpmDeps` + `pnpmConfigHook` for frontend dependency management via pnpm 10
- set `cargoRoot` to `packages/player/src-tauri` and `buildAndTestSubdir` accordingly
- add `postPatch` to disable updater artifact creation via `jq` patching `tauri.conf.json`
- replace hardcoded `extraInstallCommands` (desktop/icon installation) handled now by `cargo-tauri.hook` and `wrapGAppsHook4`
- add `wrapGAppsHook4`, `glib-networking`, `openssl`, `webkitgtk_4_1` for GTK/WebKit integration on Linux
- expand supported platforms from `[ "x86_64-linux" ]` to `lib.platforms.linux ++ darwin`
- rename `mainProgram` from `"nuclear"` to `"nuclear-music-player"`
- add `passthru.updateScript` using `nix-update-script`

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
Assisted-by: Gemini 3.1 Pro Preview
---
 pkgs/by-name/nu/nuclear/package.nix | 88 ++++++++++++++++++++++-------
 1 file changed, 69 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 72657b0cbe79..8d18fcc9bff5 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -1,33 +1,83 @@
 {
-  appimageTools,
+  fetchFromGitHub,
+  fetchPnpmDeps,
   lib,
-  fetchurl,
+  rustPlatform,
+  cargo-tauri,
+  glib-networking,
+  jq,
+  moreutils,
+  nix-update-script,
+  nodejs_22,
+  openssl,
+  pkg-config,
+  pnpmConfigHook,
+  pnpm_10,
+  stdenv,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
 }:
-appimageTools.wrapType2 (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nuclear";
-  version = "0.6.48";
-  src = fetchurl {
-    # Nuclear currently only publishes AppImage releases for x86_64, which is hardcoded in
-    # the package name. We also hardcode the host arch in the release name, but should upstream
-    # provide more arches, we should use stdenv.hostPlatform to determine the arch and choose
-    # source URL accordingly.
-    url = "https://github.com/nukeop/nuclear/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-v${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-k3qGWPn+O4kazsrrZAYHIvSrrix9LNnnJgZGJqlJbJE=";
+  version = "1.37.3";
+
+  src = fetchFromGitHub {
+    owner = "nukeop";
+    repo = "nuclear";
+    tag = "player@1.37.3";
+    hash = "sha256-Ada86CXCrkIaEUKsCrBeji8Su5Bbl1a/ENghO5OJPZc=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-TeoNYkP6rUfqxtnklcl8wLODesbv1kasKviTspVKKWU=";
   };
 
-  extraInstallCommands = ''
-    install -m 444 -D ${finalAttrs.contents}/${finalAttrs.pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${finalAttrs.pname}.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
-    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
-  '';
+  cargoRoot = "packages/player/src-tauri";
+
+  postPatch =
+    let
+      tauriConfJson = "${finalAttrs.cargoRoot}/tauri.conf.json";
+    in
+    ''
+      jq '.bundle.createUpdaterArtifacts = false' ${tauriConfJson} | sponge ${tauriConfJson}
+    '';
+
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  cargoHash = "sha256-bVioujpKUo3q3pNqFwgPRP+kFRZsNXxALDxXbpV0CjY=";
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    jq
+    moreutils
+    nodejs_22
+    pkg-config
+    pnpmConfigHook
+    pnpm_10
+    wrapGAppsHook4
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    openssl
+    webkitgtk_4_1
+  ];
 
+  passthru.updateScript = nix-update-script { };
   meta = {
     description = "Streaming music player that finds free music for you";
     homepage = "https://nuclear.js.org/";
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.NotAShelf ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "nuclear";
+    platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "nuclear-music-player";
   };
 })
