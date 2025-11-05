From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] coc-vimlsp: migrate from nodePackages
Date: Wed, 05 Nov 2025 22:37:09 +0000
Message-ID: <458970.patch.0e1e74d71dce@nixpkgs.nixlore.dev>
In-Reply-To: <458970@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970/commits/0e1e74d71dce62bd3f7a31d6e1f30351d45cecf6
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  6 +++
 .../vim/plugins/nodePackagePlugins.nix        |  1 -
 pkgs/by-name/co/coc-vimlsp/package.nix        | 45 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 18 --------
 6 files changed, 52 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/co/coc-vimlsp/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index 9d5eaeda0c5a..c37cc5bd435b 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -35,6 +35,7 @@
   coc-tabnine,
   coc-texlab,
   coc-toml,
+  coc-vimlsp,
 }:
 final: prev: {
   coc-basedpyright = buildVimPlugin {
@@ -215,4 +216,9 @@ final: prev: {
     inherit (coc-toml) version meta;
     src = "${coc-toml}/lib/node_modules/coc-toml";
   };
+
+  coc-vimlsp = buildVimPlugin {
+    inherit (coc-vimlsp) pname version meta;
+    src = "${coc-vimlsp}/lib/node_modules/coc-vimlsp";
+  };
 }
diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
index ca4c0ca0e078..ed744c3574ef 100644
--- a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
@@ -10,7 +10,6 @@ let
     "coc-ltex"
     "coc-tsserver"
     "coc-ultisnips"
-    "coc-vimlsp"
     "coc-vimtex"
     "coc-wxml"
     "coc-yaml"
diff --git a/pkgs/by-name/co/coc-vimlsp/package.nix b/pkgs/by-name/co/coc-vimlsp/package.nix
new file mode 100644
index 000000000000..06ac152b85e4
--- /dev/null
+++ b/pkgs/by-name/co/coc-vimlsp/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  nodejs,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "coc-vimlsp";
+  version = "0-unstable-2023-06-26";
+
+  src = fetchFromGitHub {
+    owner = "iamcco";
+    repo = "coc-vimlsp";
+    rev = "9e88f053201b8b224a6849ce8f891f526e75a28b";
+    hash = "sha256-U5nJRn0UZsGfyDR4gZN2E+TSWk0A7RXJqMRQMK3QV00=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-K5hC3YrzSxULt0SiX7r+b8uNWdnvqGe+/GBvZiFzW0c=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    yarnInstallHook
+    nodejs
+  ];
+
+  NODE_OPTIONS = "--openssl-legacy-provider";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "vim-language-server extension for coc.nvim";
+    homepage = "https://github.com/iamcco/coc-vimlsp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index a8836c6e736b..79ce60f8b1ed 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -112,6 +112,7 @@ mapAliases {
   coc-tslint = throw "coc-tslint was removed because it was deprecated upstream; coc-eslint offers comparable features for eslint, which replaced tslint"; # Added 2024-10-18
   coc-tslint-plugin = throw "coc-tslint-plugin was removed because it was deprecated upstream; coc-eslint offers comparable features for eslint, which replaced tslint"; # Added 2024-10-18
   coc-vetur = throw "coc-vetur was removed because vetur was deprecated by Vue in favor of volar. Use coc-volar instead, which supports Vue 3"; # added 2025-10-01
+  inherit (pkgs) coc-vimlsp; # Added 2025-11-05
   coinmon = throw "coinmon was removed since it was abandoned upstream"; # added 2024-03-19
   coffee-script = pkgs.coffeescript; # added 2023-08-18
   inherit (pkgs) concurrently; # added 2024-08-05
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 849d9940a8b0..bdd3d5d564f7 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -25,7 +25,6 @@
 , "coc-ltex"
 , "coc-tsserver"
 , "coc-ultisnips"
-, "coc-vimlsp"
 , "coc-vimtex"
 , "coc-wxml"
 , "coc-yaml"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index c4263ac3e230..4c8736b30dd8 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -37077,24 +37077,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  coc-vimlsp = nodeEnv.buildNodePackage {
-    name = "coc-vimlsp";
-    packageName = "coc-vimlsp";
-    version = "0.13.1";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/coc-vimlsp/-/coc-vimlsp-0.13.1.tgz";
-      sha512 = "rUXjY022KJHLNrlru1zMvqhF+ikYIjlhULoq2fx8PbsA4uyuWLDXvLfeQxj8e5wVNyfPVtaAz54zChLV4OOHAA==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "vim language server extension for coc.nvim";
-      homepage = "https://github.com/iamcco/coc-vim#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   coc-vimtex = nodeEnv.buildNodePackage {
     name = "coc-vimtex";
     packageName = "coc-vimtex";
