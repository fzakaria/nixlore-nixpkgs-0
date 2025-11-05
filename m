From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] coc-json: migrate from nodePackages
Date: Wed, 05 Nov 2025 22:36:54 +0000
Message-ID: <458970.patch.63ff9dd0c3a7@nixpkgs.nixlore.dev>
In-Reply-To: <458970@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970/commits/63ff9dd0c3a786d77d155084c4c5d7d634d3e36d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  6 ++++
 .../vim/plugins/nodePackagePlugins.nix        |  1 -
 pkgs/by-name/co/coc-json/package.nix          | 31 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 17 ----------
 6 files changed, 38 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/co/coc-json/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index c6e9119d56aa..b0f88bbd7850 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -16,6 +16,7 @@
   coc-html,
   coc-java,
   coc-jest,
+  coc-json,
   coc-pyright,
   coc-sh,
   coc-spell-checker,
@@ -102,6 +103,11 @@ final: prev: {
     src = "${coc-jest}/lib/node_modules/coc-jest";
   };
 
+  coc-json = buildVimPlugin {
+    inherit (coc-json) pname version meta;
+    src = "${coc-json}/lib/node_modules/coc-json";
+  };
+
   coc-pyright = buildVimPlugin {
     pname = "coc-pyright";
     inherit (coc-pyright) version meta;
diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
index a3bddfcd4526..44e08184f477 100644
--- a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
@@ -7,7 +7,6 @@ final: prev:
 let
   nodePackageNames = [
     "coc-go"
-    "coc-json"
     "coc-lists"
     "coc-ltex"
     "coc-markdownlint"
diff --git a/pkgs/by-name/co/coc-json/package.nix b/pkgs/by-name/co/coc-json/package.nix
new file mode 100644
index 000000000000..bf70392609dc
--- /dev/null
+++ b/pkgs/by-name/co/coc-json/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "coc-json";
+  version = "1.9.3";
+
+  src = fetchFromGitHub {
+    owner = "neoclide";
+    repo = "coc-json";
+    tag = finalAttrs.version;
+    hash = "sha256-iYGhjU9qaRh7Jlc/LLbZIvfPsJR+2FMy2L3weVn2rFA=";
+  };
+
+  npmDepsHash = "sha256-ois2uyIrF8dRgSGt5NhjYoWw8OqFPRmlG5y952boj1Y=";
+
+  npmBuildScript = "prepare";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "JSON language extension for coc.nvim";
+    homepage = "https://github.com/neoclide/coc-json";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 3b0c42cdd059..4a680a70d5e1 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -87,6 +87,7 @@ mapAliases {
   coc-imselect = throw "coc-imselect was removed because it was broken"; # added 2023-08-21
   inherit (pkgs) coc-java; # Added 2025-11-05
   inherit (pkgs) coc-jest; # Added 2025-11-05
+  inherit (pkgs) coc-json; # Added 2025-11-05
   inherit (pkgs) coc-pyright; # added 2024-07-14
   coc-metals = throw "coc-metals was removed because it was deprecated upstream. vimPlugins.nvim-metals is its official replacement."; # Added 2024-10-16
   coc-python = throw "coc-python was removed because it was abandoned upstream on 2020-12-24. Upstream now recommends using coc-pyright or coc-jedi instead."; # added 2024-10-15
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 96d1bc4c23a7..3682f594070e 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -22,7 +22,6 @@
 , "cdk8s-cli"
 , "clipboard-cli"
 , "coc-go"
-, "coc-json"
 , "coc-lists"
 , "coc-ltex"
 , "coc-markdownlint"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index f5262e7556af..93083935ccef 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -37668,23 +37668,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  coc-json = nodeEnv.buildNodePackage {
-    name = "coc-json";
-    packageName = "coc-json";
-    version = "1.9.2";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/coc-json/-/coc-json-1.9.2.tgz";
-      sha512 = "6fflZTS2d8bJFKXGBIb9uGSkB8tRa+VIcSvX6GAxKRyiz4ft4116c6MGG9bPh+qe7Gwe/+FomBMW7gB08GEjTQ==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Json extension for coc.nvim";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   coc-lists = nodeEnv.buildNodePackage {
     name = "coc-lists";
     packageName = "coc-lists";
