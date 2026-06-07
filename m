From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] alexandria: drop
Date: Sun, 07 Jun 2026 22:46:43 +0000
Message-ID: <529295.patch.478173a5ed92@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/478173a5ed92a45840010b6e8c41c66c4952cb14
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is dependent on webkitgtk 4.0 and libsoup 2.4 via Tauri v1,
and has been marked broken since October 2025. It has been unmaintained
upstream since July 2025, so this is unlikely to change.
---
 pkgs/by-name/al/alexandria/package.nix | 76 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/al/alexandria/package.nix

diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
deleted file mode 100644
index 7ada5f42977e..000000000000
--- a/pkgs/by-name/al/alexandria/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  rustPlatform,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  # webkitgtk_4_0,
-  openssl,
-  nodejs,
-  npmHooks,
-  fetchNpmDeps,
-  gtk3,
-  wrapGAppsHook3,
-  cargo-tauri_1,
-  librsvg,
-  libappindicator-gtk3,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "alexandria";
-  version = "0.13.1";
-
-  src = fetchFromGitHub {
-    owner = "btpf";
-    repo = "Alexandria";
-    tag = "v${version}";
-    hash = "sha256-18i3/HLTfhBSa9/c55dCOfFal+V40wcHcLoYt1dU+d0=";
-    fetchSubmodules = true;
-  };
-
-  npmDeps = fetchNpmDeps {
-    inherit src;
-    hash = "sha256-6r9bEY7e1Eef/0/CJ26ITpFJcCVUEKLrFx+TNEomLPE=";
-  };
-
-  cargoRoot = "src-tauri";
-  buildAndTestSubdir = "src-tauri";
-
-  cargoHash = "sha256-VX/G4dF9DhlGfifp4xf9xkXli7BHFtKY2+HaMHqqPiA=";
-
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-  };
-
-  nativeBuildInputs = [
-    cargo-tauri_1.hook
-    nodejs
-    npmHooks.npmConfigHook
-    pkg-config
-    rustPlatform.bindgenHook
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    openssl
-    # webkitgtk_4_0
-    gtk3
-    librsvg
-    libappindicator-gtk3
-  ];
-
-  meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
-    homepage = "https://github.com/btpf/Alexandria";
-    changelog = "https://github.com/btpf/Alexandria/releases/tag/v${version}";
-    description = "Minimalistic cross-platform eBook reader";
-    maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    mainProgram = "alexandria";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-darwin"
-      "x86_64-darwin"
-    ];
-    license = lib.licenses.gpl3Plus;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 91fe4a01669c..635a519c1362 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -283,6 +283,7 @@ mapAliases {
   akkoma-emoji = throw "'akkoma-emoji' has been renamed to/replaced by 'blobs_gg'"; # Converted to throw 2025-10-27
   akkoma-frontends.admin-fe = throw "'akkoma-frontends.admin-fe' has been renamed to/replaced by 'akkoma-admin-fe'"; # Converted to throw 2025-10-27
   akkoma-frontends.akkoma-fe = throw "'akkoma-frontends.akkoma-fe' has been renamed to/replaced by 'akkoma-fe'"; # Converted to throw 2025-10-27
+  alexandria = throw "'alexandria' has been removed as it was unmaintained upstream and depended on webkitgtk 4.0 and libsoup 2.4 via Tauri v1"; # Added 2026-06-07
   amazon-ecs-cli = throw "'amazon-ecs-cli' has been removed due to being unmaintained upstream"; # Added 2026-01-19
   amazon-qldb-shell = throw "'amazon-qldb-shell' has been removed due to being unmaintained upstream"; # Added 2025-07-30
   AMB-plugins = amb-plugins; # Added 2026-02-08
