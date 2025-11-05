From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] coc-haxe: migrate from nodePackages
Date: Wed, 05 Nov 2025 22:36:49 +0000
Message-ID: <458970.patch.9ec68a08a425@nixpkgs.nixlore.dev>
In-Reply-To: <458970@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970/commits/9ec68a08a425c0a56de07bd711d41235ba44f4fc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  6 ++++
 .../vim/plugins/nodePackagePlugins.nix        |  1 -
 pkgs/by-name/co/coc-haxe/package.nix          | 31 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 18 -----------
 6 files changed, 38 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/co/coc-haxe/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index 4d8d6d752d1b..779c2f122198 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -11,6 +11,7 @@
   coc-explorer,
   coc-flutter,
   coc-git,
+  coc-haxe,
   coc-pyright,
   coc-sh,
   coc-spell-checker,
@@ -72,6 +73,11 @@ final: prev: {
     src = "${coc-git}/lib/node_modules/coc-git";
   };
 
+  coc-haxe = buildVimPlugin {
+    inherit (coc-haxe) pname version meta;
+    src = "${coc-haxe}/lib/node_modules/coc-haxe";
+  };
+
   coc-pyright = buildVimPlugin {
     pname = "coc-pyright";
     inherit (coc-pyright) version meta;
diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
index be6d66429ff2..ef789c87c9ee 100644
--- a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
@@ -7,7 +7,6 @@ final: prev:
 let
   nodePackageNames = [
     "coc-go"
-    "coc-haxe"
     "coc-highlight"
     "coc-html"
     "coc-java"
diff --git a/pkgs/by-name/co/coc-haxe/package.nix b/pkgs/by-name/co/coc-haxe/package.nix
new file mode 100644
index 000000000000..ba184cbf75fe
--- /dev/null
+++ b/pkgs/by-name/co/coc-haxe/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "coc-haxe";
+  version = "0.21.1";
+
+  src = fetchFromGitHub {
+    owner = "vantreeseba";
+    repo = "coc-haxe";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iveWhxkrX8EaBfh8IwKrTLw1AiGBmNva9G0p3rMwOi8=";
+  };
+
+  npmDepsHash = "sha256-1RrhUyICnYDM9qC9dEZLDPQdsFqcu8Nn/enfm+PgM00=";
+
+  npmBuildScript = "prepare";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Haxe language server extension for coc.nvim";
+    homepage = "https://github.com/vantreeseba/coc-haxe";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 03ec60b68424..f58b18ef74cd 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -81,6 +81,7 @@ mapAliases {
   inherit (pkgs) coc-explorer; # added 2025-10-01
   inherit (pkgs) coc-flutter; # Added 2025-11-05
   inherit (pkgs) coc-git; # added 2025-10-01
+  inherit (pkgs) coc-haxe; # Added 2025-11-05
   coc-imselect = throw "coc-imselect was removed because it was broken"; # added 2023-08-21
   inherit (pkgs) coc-pyright; # added 2024-07-14
   coc-metals = throw "coc-metals was removed because it was deprecated upstream. vimPlugins.nvim-metals is its official replacement."; # Added 2024-10-16
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 099817681e41..d62643d581f3 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -22,7 +22,6 @@
 , "cdk8s-cli"
 , "clipboard-cli"
 , "coc-go"
-, "coc-haxe"
 , "coc-highlight"
 , "coc-html"
 , "coc-java"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 745982865423..f3018c07041c 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -37668,24 +37668,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  coc-haxe = nodeEnv.buildNodePackage {
-    name = "coc-haxe";
-    packageName = "coc-haxe";
-    version = "0.21.1";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/coc-haxe/-/coc-haxe-0.21.1.tgz";
-      sha512 = "oz4kKSH/rw3pk/T3Ecro2qDpG4nt64BuyKyJkiETEIf2HMgbmYzFdz6e8TklobclQTbOic903+3azwze95BVsQ==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Haxe language server extension for coc.nvim";
-      homepage = "https://github.com/vantreeseba/coc-haxe#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   coc-highlight = nodeEnv.buildNodePackage {
     name = "coc-highlight";
     packageName = "coc-highlight";
