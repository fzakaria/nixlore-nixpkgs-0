From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/30] coc-eslint: migrate from nodePackages
Date: Wed, 05 Nov 2025 22:36:47 +0000
Message-ID: <458970.patch.6667711e2c0c@nixpkgs.nixlore.dev>
In-Reply-To: <458970@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970/commits/6667711e2c0c903f96064f16ba0c072809f75ec6
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  6 ++++
 .../vim/plugins/nodePackagePlugins.nix        |  1 -
 pkgs/by-name/co/coc-eslint/package.nix        | 29 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 18 ------------
 6 files changed, 36 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/co/coc-eslint/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index 8fdc7d5fbb32..386ca166259c 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -7,6 +7,7 @@
   coc-diagnostic,
   coc-docker,
   coc-emmet,
+  coc-eslint,
   coc-explorer,
   coc-git,
   coc-pyright,
@@ -50,6 +51,11 @@ final: prev: {
     src = "${coc-emmet}/lib/node_modules/coc-emmet";
   };
 
+  coc-eslint = buildVimPlugin {
+    inherit (coc-eslint) pname version meta;
+    src = "${coc-eslint}/lib/node_modules/coc-eslint";
+  };
+
   coc-explorer = buildVimPlugin {
     inherit (coc-explorer) pname version meta;
     src = "${coc-explorer}/lib/node_modules/coc-explorer";
diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
index 355e0a6d30f2..2aa9373bf7be 100644
--- a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
@@ -6,7 +6,6 @@
 final: prev:
 let
   nodePackageNames = [
-    "coc-eslint"
     "coc-flutter"
     "coc-go"
     "coc-haxe"
diff --git a/pkgs/by-name/co/coc-eslint/package.nix b/pkgs/by-name/co/coc-eslint/package.nix
new file mode 100644
index 000000000000..c6380b7cf82e
--- /dev/null
+++ b/pkgs/by-name/co/coc-eslint/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "coc-eslint";
+  version = "3.0.15";
+
+  src = fetchFromGitHub {
+    owner = "neoclide";
+    repo = "coc-eslint";
+    tag = finalAttrs.version;
+    hash = "sha256-41mUQpiFzBWMRoK7aQu0Gu4FBsYZdHbHPzrSMZR6RLQ=";
+  };
+
+  npmDepsHash = "sha256-g5gLAtBmwsHBCDHPfcVPETH7+djh0piJ6nJYSsy9GJQ=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Eslint extension for coc.nvim";
+    homepage = "https://github.com/neoclide/coc-eslint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index a0bbb78b1c31..fc4ddcf9e584 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -77,6 +77,7 @@ mapAliases {
   inherit (pkgs) coc-diagnostic; # added 2024-06-29
   inherit (pkgs) coc-docker; # added 2025-10-01
   inherit (pkgs) coc-emmet; # Added 2025-11-05
+  inherit (pkgs) coc-eslint; # Added 2025-11-05;
   inherit (pkgs) coc-explorer; # added 2025-10-01
   inherit (pkgs) coc-git; # added 2025-10-01
   coc-imselect = throw "coc-imselect was removed because it was broken"; # added 2023-08-21
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 288f743b0067..a49371e2cbed 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -21,7 +21,6 @@
 , "browser-sync"
 , "cdk8s-cli"
 , "clipboard-cli"
-, "coc-eslint"
 , "coc-flutter"
 , "coc-go"
 , "coc-haxe"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index cb4a041ab17e..f58b8c1d4c14 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -37643,24 +37643,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  coc-eslint = nodeEnv.buildNodePackage {
-    name = "coc-eslint";
-    packageName = "coc-eslint";
-    version = "1.7.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/coc-eslint/-/coc-eslint-1.7.0.tgz";
-      sha512 = "NCL4qXmj9CClh9E87BagmHx4wLmKL7OzK0eLBZMovXphG5woHKPLwMfDOfoNEthloE4G3bG3TzoMsQIwhKvayA==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Eslint extension for coc.nvim";
-      homepage = "https://github.com/neoclide/coc-eslint#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   coc-flutter = nodeEnv.buildNodePackage {
     name = "coc-flutter";
     packageName = "coc-flutter";
