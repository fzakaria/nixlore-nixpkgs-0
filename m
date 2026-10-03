From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] coc-tabnine: drop
Date: Sat, 03 Oct 2026 11:44:02 +0000
Message-ID: <569768.patch.cea2f138c83e@nixpkgs.nixlore.dev>
In-Reply-To: <569768@nixpkgs.nixlore.dev>
References: <569768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569768/commits/cea2f138c83eff84e60a08174b44bceb5c7138f8
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived on 2026-10-03.
---
 .../editors/vim/plugins/cocPlugins.nix        |  1 -
 pkgs/by-name/co/coc-tabnine/package.nix       | 73 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 74 deletions(-)
 delete mode 100644 pkgs/by-name/co/coc-tabnine/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index 9e784a49d9b5..035bc2fd1143 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -38,7 +38,6 @@ let
     "coc-spell-checker"
     "coc-sqlfluff"
     "coc-stylelint"
-    "coc-tabnine"
     "coc-texlab"
     "coc-toml"
     "coc-vimlsp"
diff --git a/pkgs/by-name/co/coc-tabnine/package.nix b/pkgs/by-name/co/coc-tabnine/package.nix
deleted file mode 100644
index 959eeb526aec..000000000000
--- a/pkgs/by-name/co/coc-tabnine/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
-  yarnInstallHook,
-  nodejs,
-  nix-update-script,
-  esbuild,
-  buildGoModule,
-}:
-let
-  esbuild' =
-    let
-      version = "0.8.33";
-    in
-    esbuild.override {
-      buildGoModule =
-        args:
-        buildGoModule (
-          args
-          // {
-            inherit version;
-            src = fetchFromGitHub {
-              owner = "evanw";
-              repo = "esbuild";
-              rev = "v${version}";
-              hash = "sha256-u/3YHQZskgbkaXV7RF8G9kMMx1A25hHhHv+VQdZZ4EU=";
-            };
-            vendorHash = "sha256-2ABWPqhK2Cf4ipQH7XvRrd+ZscJhYPc3SV2cGT0apdg=";
-          }
-        );
-    };
-in
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "coc-tabnine";
-  version = "1.3.7";
-
-  src = fetchFromGitHub {
-    owner = "neoclide";
-    repo = "coc-tabnine";
-    tag = finalAttrs.version;
-    hash = "sha256-7l4gCpArP1pp/SfYiyzjLc8VH7HVhwx2slorQcuA6k4=";
-  };
-
-  yarnOfflineCache = fetchYarnDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-Pg/AQv9/VTUXTu6q71vQ+0AMNswHEoCOAWnWIeuy/lQ=";
-  };
-
-  yarnBuildScript = "prepare";
-
-  nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
-    yarnInstallHook
-    nodejs
-    esbuild'
-  ];
-
-  env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Tabnine extension for coc.nvim";
-    homepage = "https://github.com/neoclide/coc-tabnine";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c26d8f45c984..97024b898b30 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -587,6 +587,7 @@ mapAliases {
   cmtk = throw "'cmtk' has been dropped due to being broken since September 2025, with no complaints by any users of the package."; # Added 2026-04-05
   coc-cmake = throw "'coc-cmake' has been removed, as it required pnpm 8 (EOL) and its upstream lockfile is incompatible with newer pnpm"; # Added 2026-06-10
   coc-sumneko-lua = throw "'coc-sumneko-lua' has been removed due to unmaintained and broken package. 'lua_ls' can be used as a replacement"; # Added 2026-02-04
+  coc-tabnine = throw "'coc-tabnine' has been removed as it is archived upstream"; # Added 2026-10-03
   cockroachdb-bin = throw "'cockroachdb-bin' has been renamed to/replaced by 'cockroachdb'"; # Converted to throw 2025-10-27
   code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-gtk = throw "'code-browser-gtk' has been removed, as it was broken since 22.11"; # Added 2025-08-22
