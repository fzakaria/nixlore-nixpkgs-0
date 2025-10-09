From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pot: drop
Date: Thu, 09 Oct 2025 03:04:38 +0000
Message-ID: <450155.patch.69cfe9592402@nixpkgs.nixlore.dev>
In-Reply-To: <450155@nixpkgs.nixlore.dev>
References: <450155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450155/commits/69cfe9592402c068646a3a075023db379ef82d1e
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pot/package.nix | 108 --------------------------------
 1 file changed, 108 deletions(-)
 delete mode 100644 pkgs/by-name/po/pot/package.nix

diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
deleted file mode 100644
index a31500b0f309..000000000000
--- a/pkgs/by-name/po/pot/package.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  nodejs,
-  pnpm_9,
-  wrapGAppsHook3,
-  cargo,
-  rustc,
-  cargo-tauri_1,
-  pkg-config,
-  esbuild,
-  buildGoModule,
-  libayatana-appindicator,
-  gtk3,
-  webkitgtk_4_0,
-  libsoup_2_4,
-  openssl,
-  xdotool,
-}:
-
-let
-  pnpm = pnpm_9;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pot";
-  version = "3.0.7";
-
-  src = fetchFromGitHub {
-    owner = "pot-app";
-    repo = "pot-desktop";
-    tag = finalAttrs.version;
-    hash = "sha256-0Q1hf1AGAZv6jt05tV3F6++lzLpddvjhiykIhV40cPs=";
-  };
-
-  postPatch = ''
-    substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
-      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
-  '';
-
-  pnpmDeps = pnpm.fetchDeps {
-    inherit (finalAttrs) pname version src;
-    fetcherVersion = 1;
-    hash = "sha256-iYQNGRWqXYBU+WIH/Xm8qndgOQ6RKYCtAyi93kb7xrQ=";
-  };
-
-  cargoRoot = "src-tauri";
-  buildAndTestSubdir = "src-tauri";
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      cargoRoot
-      ;
-    hash = "sha256-dyXINRttgsqCfmgtZNXxr/Rl8Yn0F2AVm8v2Ao+OBsw=";
-  };
-
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    cargo
-    rustc
-    cargo-tauri_1.hook
-    nodejs
-    pnpm.configHook
-    wrapGAppsHook3
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk3
-    libsoup_2_4
-    libayatana-appindicator
-    openssl
-    webkitgtk_4_0
-    xdotool
-  ];
-
-  env.ESBUILD_BINARY_PATH = "${lib.getExe (
-    esbuild.override {
-      buildGoModule =
-        args:
-        buildGoModule (
-          args
-          // rec {
-            version = "0.21.5";
-            src = fetchFromGitHub {
-              owner = "evanw";
-              repo = "esbuild";
-              tag = "v${version}";
-              hash = "sha256-FpvXWIlt67G8w3pBKZo/mcp57LunxDmRUaCU/Ne89B8=";
-            };
-          }
-        );
-    }
-  )}";
-
-  meta = {
-    description = "Cross-platform translation software";
-    mainProgram = "pot";
-    homepage = "https://pot-app.com";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ linsui ];
-  };
-})
