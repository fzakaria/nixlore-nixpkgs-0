From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openhome: init at 1.15.2
Date: Sun, 23 Aug 2026 23:55:38 +0000
Message-ID: <555901.patch.d67b323d0b8f@nixpkgs.nixlore.dev>
In-Reply-To: <555901@nixpkgs.nixlore.dev>
References: <555901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555901/commits/d67b323d0b8fc078c18f91cd58d0dda4bf6dcf8f
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openhome/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/op/openhome/package.nix

diff --git a/pkgs/by-name/op/openhome/package.nix b/pkgs/by-name/op/openhome/package.nix
new file mode 100644
index 000000000000..e48787c632da
--- /dev/null
+++ b/pkgs/by-name/op/openhome/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  cargo-tauri,
+  nodejs_24,
+  pnpm_11,
+  pnpmConfigHook,
+  pkg-config,
+  lld,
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
+    cargo-tauri.hook
+    nodejs_24
+    pnpm_11
+    pnpmConfigHook
+    pkg-config
+    lld
+    wasm-pack
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    openssl
+    webkitgtk_4_1
+  ];
+
+  cargoRoot = ".";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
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
