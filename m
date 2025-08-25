From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.svgo: drop
Date: Mon, 25 Aug 2025 01:30:17 +0000
Message-ID: <436625.patch.6c32fe8992ec@nixpkgs.nixlore.dev>
In-Reply-To: <436625@nixpkgs.nixlore.dev>
References: <436625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436625/commits/6c32fe8992ec62a99699ad4fd11966861a7e4cfc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma-fe/package.nix         |  6 +--
 pkgs/development/node-packages/aliases.nix    |  1 +
 .../node-packages/node-packages.json          |  1 -
 .../node-packages/node-packages.nix           | 50 -------------------
 pkgs/servers/web-apps/discourse/default.nix   |  4 +-
 pkgs/top-level/all-packages.nix               |  6 +--
 6 files changed, 8 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/ak/akkoma-fe/package.nix b/pkgs/by-name/ak/akkoma-fe/package.nix
index 88096a68f044..ce282974eac4 100644
--- a/pkgs/by-name/ak/akkoma-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-fe/package.nix
@@ -9,7 +9,7 @@
   nodejs,
   jpegoptim,
   oxipng,
-  nodePackages,
+  svgo,
   nix-update-script,
 }:
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     jpegoptim
     oxipng
-    nodePackages.svgo
+    svgo
   ];
 
   postPatch = ''
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     # (Losslessly) optimise compression of image artifacts
     find dist -type f -name '*.jpg' -execdir ${jpegoptim}/bin/jpegoptim -w$NIX_BUILD_CORES {} \;
     find dist -type f -name '*.png' -execdir ${oxipng}/bin/oxipng -o max -t $NIX_BUILD_CORES {} \;
-    find dist -type f -name '*.svg' -execdir ${nodePackages.svgo}/bin/svgo {} \;
+    find dist -type f -name '*.svg' -execdir ${svgo}/bin/svgo {} \;
 
     cp -R -v dist $out
 
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
index 80024647fc3f..c8e24794e2c1 100644
--- a/pkgs/development/node-packages/aliases.nix
+++ b/pkgs/development/node-packages/aliases.nix
@@ -203,6 +203,7 @@ mapAliases {
   inherit (pkgs) stylelint; # added 2023-09-13
   surge = pkgs.surge-cli; # Added 2023-09-08
   inherit (pkgs) svelte-language-server; # Added 2024-05-12
+  inherit (pkgs) svgo; # added 2025-08-24
   swagger = throw "swagger was removed because it was broken and abandoned upstream"; # added 2023-09-09
   inherit (pkgs) tailwindcss; # added 2024-12-04
   teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index a2ad4054fe62..9167fa3d6624 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -144,7 +144,6 @@
 , "smartdc"
 , "speed-test"
 , "svelte-check"
-, "svgo"
 , "tern"
 , "tiddlywiki"
 , "tsun"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 6e7242c1f9c0..8e8fa9375329 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -62664,56 +62664,6 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
-  svgo = nodeEnv.buildNodePackage {
-    name = "svgo";
-    packageName = "svgo";
-    version = "3.3.2";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/svgo/-/svgo-3.3.2.tgz";
-      sha512 = "OoohrmuUlBs8B8o6MB2Aevn+pRIH9zDALSR+6hhqVfa6fRwG/Qw9VUMSMW9VNg2CFc/MTIfabtdOVl9ODIJjpw==";
-    };
-    dependencies = [
-      sources."@trysound/sax-0.2.0"
-      sources."boolbase-1.0.0"
-      sources."commander-7.2.0"
-      sources."css-select-5.1.0"
-      (
-        sources."css-tree-2.3.1"
-        // {
-          dependencies = [
-            sources."mdn-data-2.0.30"
-          ];
-        }
-      )
-      sources."css-what-6.1.0"
-      (
-        sources."csso-5.0.5"
-        // {
-          dependencies = [
-            sources."css-tree-2.2.1"
-          ];
-        }
-      )
-      sources."dom-serializer-2.0.0"
-      sources."domelementtype-2.3.0"
-      sources."domhandler-5.0.3"
-      sources."domutils-3.2.2"
-      sources."entities-4.5.0"
-      sources."mdn-data-2.0.28"
-      sources."nth-check-2.1.1"
-      sources."picocolors-1.1.1"
-      sources."source-map-js-1.2.1"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Nodejs-based tool for optimizing SVG vector graphics files";
-      homepage = "https://svgo.dev";
-      license = "MIT";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   tern = nodeEnv.buildNodePackage {
     name = "tern";
     packageName = "tern";
diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
index 306fc5d776a0..bb8a4cb3770e 100644
--- a/pkgs/servers/web-apps/discourse/default.nix
+++ b/pkgs/servers/web-apps/discourse/default.nix
@@ -35,7 +35,7 @@
   rsync,
   icu,
   pnpm_9,
-  nodePackages,
+  svgo,
   nodejs,
   jq,
   moreutils,
@@ -82,7 +82,7 @@ let
     libjpeg
     jpegoptim
     gifsicle
-    nodePackages.svgo
+    svgo
     jhead
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6d8b2a70fa6..ea9619422a12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11017,9 +11017,7 @@ with pkgs;
 
   moeli = eduli;
 
-  emojione = callPackage ../data/fonts/emojione {
-    inherit (nodePackages) svgo;
-  };
+  emojione = callPackage ../data/fonts/emojione { };
 
   flat-remix-icon-theme = callPackage ../data/icons/flat-remix-icon-theme {
     inherit (plasma5Packages) breeze-icons;
@@ -15078,7 +15076,7 @@ with pkgs;
 
   hjson = with python3Packages; toPythonApplication hjson;
 
-  image_optim = callPackage ../applications/graphics/image_optim { inherit (nodePackages) svgo; };
+  image_optim = callPackage ../applications/graphics/image_optim { };
 
   libjack2 = jack2.override { prefix = "lib"; };
 
