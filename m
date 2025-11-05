From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] coc-cmake: migrate from nodePackages
Date: Wed, 05 Nov 2025 22:36:45 +0000
Message-ID: <458970.patch.888865f645e6@nixpkgs.nixlore.dev>
In-Reply-To: <458970@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970/commits/888865f645e67586e1da3cebb679f4aa7c506313
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/cocPlugins.nix        |  6 +++
 .../vim/plugins/nodePackagePlugins.nix        |  1 -
 pkgs/by-name/co/coc-cmake/package.nix         | 54 +++++++++++++++++++
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 18 -------
 6 files changed, 61 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/co/coc-cmake/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
index 72f38d3e94d4..d9cc90058d09 100644
--- a/pkgs/applications/editors/vim/plugins/cocPlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
@@ -2,6 +2,7 @@
   buildVimPlugin,
   coc-basedpyright,
   coc-clangd,
+  coc-cmake,
   coc-css,
   coc-diagnostic,
   coc-docker,
@@ -23,6 +24,11 @@ final: prev: {
     src = "${coc-clangd}/lib/node_modules/coc-clangd";
   };
 
+  coc-cmake = buildVimPlugin {
+    inherit (coc-cmake) pname version meta;
+    src = "${coc-cmake}/lib/node_modules/coc-cmake";
+  };
+
   coc-css = buildVimPlugin {
     inherit (coc-css) pname version meta;
     src = "${coc-css}/lib/node_modules/coc-css";
diff --git a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
index 3a24fa7562fe..d13078156e7b 100644
--- a/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/nodePackagePlugins.nix
@@ -6,7 +6,6 @@
 final: prev:
 let
   nodePackageNames = [
-    "coc-cmake"
     "coc-emmet"
     "coc-eslint"
     "coc-flutter"
diff --git a/pkgs/by-name/co/coc-cmake/package.nix b/pkgs/by-name/co/coc-cmake/package.nix
new file mode 100644
index 000000000000..74bbc83fc6f4
--- /dev/null
+++ b/pkgs/by-name/co/coc-cmake/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  nodejs,
+  pnpm_8,
+  fetchFromGitHub,
+  npmHooks,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coc-cmake";
+  version = "0-unstable-2024-10-21";
+
+  src = fetchFromGitHub {
+    owner = "voldikss";
+    repo = "coc-extensions";
+    rev = "69c81e04fd3350bb75b09232d8ccf26d20075111";
+    hash = "sha256-VZRHpy0OTmoQyOEa0vIJl/VkV52r0HEtTzY1fjr6yQ0=";
+  };
+
+  pnpmDeps = pnpm_8.fetchDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    fetcherVersion = 2;
+    hash = "sha256-wQ9dcqY7BVXc7wpsHlYNpc7utL1+MkdTCu77Wh8+QWc=";
+  };
+
+  pnpmWorkspaces = [ "coc-cmake" ];
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_8.configHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build coc-cmake
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/node_modules
+    mv packages/coc-cmake $out/lib/node_modules/coc-cmake
+    mv node_modules/.pnpm/ $out/lib/node_modules/.pnpm
+    runHook postInstall
+  '';
+
+})
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 5825fe0b683d..713e3d8c64c5 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -72,6 +72,7 @@ mapAliases {
   inherit (pkgs) cdktf-cli; # added 2025-10-02
   inherit (pkgs) clean-css-cli; # added 2023-08-18
   inherit (pkgs) coc-clangd; # added 2024-06-29
+  inherit (pkgs) coc-cmake; # Added 2025-11-05
   inherit (pkgs) coc-css; # added 2024-06-29
   inherit (pkgs) coc-diagnostic; # added 2024-06-29
   inherit (pkgs) coc-docker; # added 2025-10-01
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index ccdb654c4503..6ef2af231cc8 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -21,7 +21,6 @@
 , "browser-sync"
 , "cdk8s-cli"
 , "clipboard-cli"
-, "coc-cmake"
 , "coc-emmet"
 , "coc-eslint"
 , "coc-flutter"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index a5953db51ca9..97c0d10608dc 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -37670,24 +37670,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  coc-cmake = nodeEnv.buildNodePackage {
-    name = "coc-cmake";
-    packageName = "coc-cmake";
-    version = "0.2.2";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/coc-cmake/-/coc-cmake-0.2.2.tgz";
-      sha512 = "CfZzfacIlFZqG5fjXDHiAu3ucy5YkhuW3+pv5iIGakChSuWoNYenG1LPDG7DEtlLRtFjfAkUbE7StcpMTUiaDw==";
-    };
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "coc.nvim extension for cmake language";
-      homepage = "https://github.com/voldikss/coc-cmake#readme";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   coc-emmet = nodeEnv.buildNodePackage {
     name = "coc-emmet";
     packageName = "coc-emmet";
