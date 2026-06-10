From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-cmake: drop
Date: Wed, 10 Jun 2026 15:45:30 +0000
Message-ID: <530409.patch.61ac2db045e6@nixpkgs.nixlore.dev>
In-Reply-To: <530409@nixpkgs.nixlore.dev>
References: <530409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530409/commits/61ac2db045e61b1e2fd8c1b770a112e00fa72774
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  1 -
 pkgs/by-name/co/coc-cmake/package.nix         | 62 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/co/coc-cmake/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index 370b02d80242..9e784a49d9b5 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -10,7 +10,6 @@ let
     # keep-sorted start
     "coc-basedpyright"
     "coc-clangd"
-    "coc-cmake"
     "coc-css"
     "coc-diagnostic"
     "coc-docker"
diff --git a/pkgs/by-name/co/coc-cmake/package.nix b/pkgs/by-name/co/coc-cmake/package.nix
deleted file mode 100644
index 303a1f73fef2..000000000000
--- a/pkgs/by-name/co/coc-cmake/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  nodejs,
-  pnpm_8,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  fetchFromGitHub,
-  npmHooks,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "coc-cmake";
-  version = "0-unstable-2024-10-21";
-
-  src = fetchFromGitHub {
-    owner = "voldikss";
-    repo = "coc-extensions";
-    rev = "69c81e04fd3350bb75b09232d8ccf26d20075111";
-    hash = "sha256-VZRHpy0OTmoQyOEa0vIJl/VkV52r0HEtTzY1fjr6yQ0=";
-  };
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      pnpmWorkspaces
-      ;
-    pnpm = pnpm_8;
-    fetcherVersion = 3;
-    hash = "sha256-h/ND/665MpcPaDIR1Bb5iPrHmoNysr9vuFk1I0fFP34=";
-  };
-
-  pnpmWorkspaces = [ "coc-cmake" ];
-
-  nativeBuildInputs = [
-    nodejs
-    pnpmConfigHook
-    pnpm_8
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm run build coc-cmake
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/lib/node_modules
-    mv packages/coc-cmake $out/lib/node_modules/coc-cmake
-    mv node_modules/.pnpm/ $out/lib/node_modules/.pnpm
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/voldikss/coc-extensions";
-    license = lib.licenses.mit;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e048b8ad382d..faa1300bf191 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -530,6 +530,7 @@ mapAliases {
   clucene_core = warnAlias "'clucene_core' has been renamed to 'clucene-core'" clucene-core; # Added 2026-01-12
   clucene_core_2 = warnAlias "'clucene_core_2' has been renamed to 'clucene-core_2'" clucene-core_2; # Added 2026-01-12
   cmtk = throw "'cmtk' has been dropped due to being broken since September 2025, with no complaints by any users of the package."; # Added 2026-04-05
+  coc-cmake = throw "'coc-cmake' has been removed, as it required pnpm 8 (EOL) and its upstream lockfile is incompatible with newer pnpm"; # Added 2026-06-10
   coc-sumneko-lua = throw "'coc-sumneko-lua' has been removed due to unmaintained and broken package. 'lua_ls' can be used as a replacement"; # Added 2026-02-04
   cockroachdb-bin = throw "'cockroachdb-bin' has been renamed to/replaced by 'cockroachdb'"; # Converted to throw 2025-10-27
   code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
