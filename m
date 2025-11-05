From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] coc-flutter: migrate from nodePackages
Date: Wed, 05 Nov 2025 22:36:48 +0000
Message-ID: <458970.patch.57a98fb28394@nixpkgs.nixlore.dev>
In-Reply-To: <458970@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970/commits/57a98fb2839429ba0330dd465395058e9ed81a68
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  6 ++
 .../vim/plugins/nodePackagePlugins.nix        |  1 -
 pkgs/by-name/co/coc-flutter/package.nix       | 72 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 17 -----
 6 files changed, 79 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/co/coc-flutter/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index 386ca166259c..4d8d6d752d1b 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -9,6 +9,7 @@
   coc-emmet,
   coc-eslint,
   coc-explorer,
+  coc-flutter,
   coc-git,
   coc-pyright,
   coc-sh,
@@ -61,6 +62,11 @@ final: prev: {
     src = "${coc-explorer}/lib/node_modules/coc-explorer";
   };
 
+  coc-flutter = buildVimPlugin {
+    inherit (coc-flutter) pname version meta;
+    src = "${coc-flutter}/lib/node_modules/coc-flutter";
+  };
+
   coc-git = buildVimPlugin {
     inherit (coc-git) pname version meta;
     src = "${coc-git}/lib/node_modules/coc-git";
diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
index 2aa9373bf7be..be6d66429ff2 100644
--- a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
@@ -6,7 +6,6 @@
 final: prev:
 let
   nodePackageNames = [
-    "coc-flutter"
     "coc-go"
     "coc-haxe"
     "coc-highlight"
diff --git a/pkgs/by-name/co/coc-flutter/package.nix b/pkgs/by-name/co/coc-flutter/package.nix
new file mode 100644
index 000000000000..e720ed66bc48
--- /dev/null
+++ b/pkgs/by-name/co/coc-flutter/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  esbuild,
+  buildGoModule,
+  yarnBuildHook,
+  yarnInstallHook,
+  yarnConfigHook,
+  nodejs,
+  fetchYarnDeps,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+let
+  esbuild' =
+    let
+      version = "0.9.0";
+    in
+    esbuild.override {
+      buildGoModule =
+        args:
+        buildGoModule (
+          args
+          // {
+            inherit version;
+            src = fetchFromGitHub {
+              owner = "evanw";
+              repo = "esbuild";
+              rev = "v${version}";
+              hash = "sha256-+4oNM39cN7zCld4WwLVDHQFyvVhdsqKTLLiF2a9+KP0=";
+            };
+            vendorHash = "sha256-2ABWPqhK2Cf4ipQH7XvRrd+ZscJhYPc3SV2cGT0apdg=";
+          }
+        );
+    };
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coc-flutter";
+  version = "0-unstable-2023-03-22";
+
+  src = fetchFromGitHub {
+    owner = "iamcco";
+    repo = "coc-flutter";
+    rev = "883c269eaacbeddbd4fb08e32e6a05051933429d";
+    hash = "sha256-K3NvqZnAEj/qfsvomYl7dPtEo3ad7w1dCfZHjMRwbAA=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-aEjfhjkMlHSdISfG9baRfaUiTUbj8TPZi2edAFiqKlg=";
+  };
+
+  nativeBuildInputs = [
+    yarnBuildHook
+    yarnConfigHook
+    yarnInstallHook
+    nodejs
+    esbuild'
+  ];
+
+  env.ESBUILD_BINARY_PATH = lib.getExe esbuild';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Flutter support for (Neo)vim";
+    homepage = "https://github.com/iamcco/coc-flutter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index fc4ddcf9e584..03ec60b68424 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -79,6 +79,7 @@ mapAliases {
   inherit (pkgs) coc-emmet; # Added 2025-11-05
   inherit (pkgs) coc-eslint; # Added 2025-11-05;
   inherit (pkgs) coc-explorer; # added 2025-10-01
+  inherit (pkgs) coc-flutter; # Added 2025-11-05
   inherit (pkgs) coc-git; # added 2025-10-01
   coc-imselect = throw "coc-imselect was removed because it was broken"; # added 2023-08-21
   inherit (pkgs) coc-pyright; # added 2024-07-14
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index a49371e2cbed..099817681e41 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -21,7 +21,6 @@
 , "browser-sync"
 , "cdk8s-cli"
 , "clipboard-cli"
-, "coc-flutter"
 , "coc-go"
 , "coc-haxe"
 , "coc-highlight"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index f58b8c1d4c14..745982865423 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -37643,23 +37643,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  coc-flutter = nodeEnv.buildNodePackage {
-    name = "coc-flutter";
-    packageName = "coc-flutter";
-    version = "1.9.10";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/coc-flutter/-/coc-flutter-1.9.10.tgz";
-      sha512 = "Of3V4dn76ZdBp0ZjUq0c600Z1IMzT9k6574a7V/pnxMIb1gYP8+MgDqO1Mw/YzNTU/ovXQLb2zGJm6UnJhgQ3g==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "flutter support for (Neo)vim";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   coc-go = nodeEnv.buildNodePackage {
     name = "coc-go";
     packageName = "coc-go";
