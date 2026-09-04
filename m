From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openhome: init at 1.15.2
Date: Fri, 04 Sep 2026 02:01:33 +0000
Message-ID: <559722.patch.688609fb33e8@nixpkgs.nixlore.dev>
In-Reply-To: <559722@nixpkgs.nixlore.dev>
References: <559722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559722/commits/688609fb33e8bddcbe12aef0f493a3d682490ae8
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openhome/package.nix | 85 ++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/op/openhome/package.nix

diff --git a/pkgs/by-name/op/openhome/package.nix b/pkgs/by-name/op/openhome/package.nix
new file mode 100644
index 000000000000..ab5d2b2a81f0
--- /dev/null
+++ b/pkgs/by-name/op/openhome/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  binaryen,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  cargo-tauri,
+  nodejs_24,
+  pnpm_11,
+  pnpmConfigHook,
+  pkg-config,
+  lld,
+  wasm-bindgen-cli_0_2_127,
+  wasm-pack,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "openhome";
+  version = "1.15.2";
+
+  src = fetchFromGitHub {
+    owner = "andrewbenington";
+    repo = "OpenHome";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oFEVQrwyUpob/IhfCgzYgbEMy10zP/I3c/pbkWl1B7Y=";
+  };
+
+  cargoHash = "sha256-/99xHv/5A5l2sGAhmR2qz62HqTNRpX9G0jzL0E8scLg=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-RDSbvjbageRZBUmmFrG5qT4azz8ctloANQvjoZrvydo=";
+  };
+
+  nativeBuildInputs = [
+    binaryen
+    cargo-tauri.hook
+    nodejs_24
+    pnpm_11
+    pnpmConfigHook
+    pkg-config
+    lld
+    wasm-bindgen-cli_0_2_127
+    wasm-pack
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    openssl
+    webkitgtk_4_1
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  cargoRoot = ".";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    test -x "$out/bin/OpenHome"
+    test -f "$out/share/applications/OpenHome.desktop"
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for moving Pokémon between game saves";
+    homepage = "https://github.com/andrewbenington/OpenHome";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ evanp ];
+    mainProgram = "OpenHome";
+    platforms = lib.platforms.all;
+  };
+})
