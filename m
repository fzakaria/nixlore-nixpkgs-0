From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/30] coc-prettier: migrate from nodePackages
Date: Wed, 05 Nov 2025 22:36:58 +0000
Message-ID: <458970.patch.5b047f88c5ea@nixpkgs.nixlore.dev>
In-Reply-To: <458970@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970/commits/5b047f88c5eab03db5ffae1c97b894aacf83f1e7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  6 ++++
 .../vim/plugins/nodePackagePlugins.nix        |  1 -
 pkgs/by-name/co/coc-prettier/package.nix      | 31 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 30 ------------------
 6 files changed, 38 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/co/coc-prettier/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index a0daa890a590..6f97d234a45e 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -20,6 +20,7 @@
   coc-lists,
   coc-markdownlint,
   coc-pairs,
+  coc-prettier,
   coc-pyright,
   coc-sh,
   coc-spell-checker,
@@ -126,6 +127,11 @@ final: prev: {
     src = "${coc-pairs}/lib/node_modules/coc-pairs";
   };
 
+  coc-prettier = buildVimPlugin {
+    inherit (coc-prettier) pname version meta;
+    src = "${coc-prettier}/lib/node_modules/coc-prettier";
+  };
+
   coc-pyright = buildVimPlugin {
     pname = "coc-pyright";
     inherit (coc-pyright) version meta;
diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
index 75c0b98e19cc..eaf61edc4852 100644
--- a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
@@ -8,7 +8,6 @@ let
   nodePackageNames = [
     "coc-go"
     "coc-ltex"
-    "coc-prettier"
     "coc-r-lsp"
     "coc-rust-analyzer"
     "coc-smartf"
diff --git a/pkgs/by-name/co/coc-prettier/package.nix b/pkgs/by-name/co/coc-prettier/package.nix
new file mode 100644
index 000000000000..d632e4ec547a
--- /dev/null
+++ b/pkgs/by-name/co/coc-prettier/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "coc-prettier";
+  version = "11.0.1";
+
+  src = fetchFromGitHub {
+    owner = "neoclide";
+    repo = "coc-prettier";
+    tag = finalAttrs.version;
+    hash = "sha256-QD31kF7HIsh7C6ykt+x7utLEmN7msprGstoRa3PC7j8=";
+  };
+
+  npmDepsHash = "sha256-vKkW3PbeN3KtJHLvr0HBMiDx9XZgyBZD40gENDnoOSs=";
+
+  npmBuildScript = "prepare";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prettier extension for coc.nvim";
+    homepage = "https://github.com/neoclide/coc-prettier";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index f41719a54684..5912ce1b158d 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -92,6 +92,7 @@ mapAliases {
   inherit (pkgs) coc-markdownlint; # Added 2025-11-05
   coc-metals = throw "coc-metals was removed because it was deprecated upstream. vimPlugins.nvim-metals is its official replacement."; # Added 2024-10-16
   inherit (pkgs) coc-pairs; # added 2025-11-05
+  inherit (pkgs) coc-prettier; # added 2025-11-05
   inherit (pkgs) coc-pyright; # added 2024-07-14
   coc-python = throw "coc-python was removed because it was abandoned upstream on 2020-12-24. Upstream now recommends using coc-pyright or coc-jedi instead."; # added 2024-10-15
   coc-rls = throw "coc-rls was removed because rls was deprecated in 2022. You should use coc-rust-analyzer instead, as rust-analyzer is maintained."; # added 2025-10-01
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 7accc20a6cfd..836422e69316 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -23,7 +23,6 @@
 , "clipboard-cli"
 , "coc-go"
 , "coc-ltex"
-, "coc-prettier"
 , "coc-r-lsp"
 , "coc-rust-analyzer"
 , "coc-smartf"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index a81ae174a66b..43d47b8e11c4 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -24776,15 +24776,6 @@ let
         sha512 = "tdN8qQGvNjw4CHbY+XXk0JgCXn9QiF21a55rBe5LJAU+kDyC4WQn4+awm2Xfk2lQMk5fKup9XgzTZtGkjBdP9Q==";
       };
     };
-    "prettier-3.5.3" = {
-      name = "prettier";
-      packageName = "prettier";
-      version = "3.5.3";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/prettier/-/prettier-3.5.3.tgz";
-        sha512 = "QQtaxnoDJeAkDvDKWCLiwIXkTgRhwYDEQCghU9Z6q03iyek/rxRh/2lC3HB7P8sWT2xC/y5JDctPLBIGzHKbhw==";
-      };
-    };
     "pretty-hrtime-1.0.3" = {
       name = "pretty-hrtime";
       packageName = "pretty-hrtime";
@@ -37686,27 +37677,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  coc-prettier = nodeEnv.buildNodePackage {
-    name = "coc-prettier";
-    packageName = "coc-prettier";
-    version = "11.0.0";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/coc-prettier/-/coc-prettier-11.0.0.tgz";
-      sha512 = "QksBbo3rpqNdVljuzhnjyJGb6J6O+Q7vKhIqyB7nt4Jz3s9eAPI1NAqMaVhptE+V95D2A6srMl+YiBObZu94Qg==";
-    };
-    dependencies = [
-      sources."prettier-3.5.3"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Prettier extension for coc.nvim";
-      homepage = "https://github.com/neoclide/coc-prettier#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   coc-r-lsp = nodeEnv.buildNodePackage {
     name = "coc-r-lsp";
     packageName = "coc-r-lsp";
