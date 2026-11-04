From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ironcalc.docs: remove
Date: Wed, 04 Nov 2026 19:38:40 +0000
Message-ID: <583298.patch.c879921b219b@nixpkgs.nixlore.dev>
In-Reply-To: <583298@nixpkgs.nixlore.dev>
References: <583298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583298/commits/c879921b219b2e32b12e1d3332d5529a4175f6c3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ir/ironcalc/docs.nix    | 42 ----------------------------
 pkgs/by-name/ir/ironcalc/package.nix |  2 --
 2 files changed, 44 deletions(-)
 delete mode 100644 pkgs/by-name/ir/ironcalc/docs.nix

diff --git a/pkgs/by-name/ir/ironcalc/docs.nix b/pkgs/by-name/ir/ironcalc/docs.nix
deleted file mode 100644
index 9f0a5cbc9cf0..000000000000
--- a/pkgs/by-name/ir/ironcalc/docs.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  ironcalc,
-  gitMinimal,
-}:
-
-buildNpmPackage {
-  pname = "ironcalc-docs";
-  inherit (ironcalc) version src;
-
-  postPatch = ''
-    cd docs
-  '';
-
-  npmDepsHash = "sha256-lH4HUUiVSGcF/5cSse0l2ZWial3tkwOO8peb5Wl35rI=";
-
-  nativeBuildInputs = [
-    gitMinimal
-  ];
-
-  # https://discourse.nixos.org/t/nix-build-of-vuepress-project-is-slow-or-hangs/56521/5
-  buildPhase = ''
-    runHook preBuild
-
-    # Icons are expected in public/
-    mkdir -p src/public
-    cp -v src/*.svg src/*.png src/public/ || true
-
-    npm run build > tmp 2>&1
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/doc/ironcalc
-    cp -r src/.vitepress/dist/* $out/share/doc/ironcalc/
-  '';
-
-  meta = ironcalc.meta // {
-    description = "Documentation for IronCalc";
-  };
-}
diff --git a/pkgs/by-name/ir/ironcalc/package.nix b/pkgs/by-name/ir/ironcalc/package.nix
index fe7995d2f981..6b4dcf82934c 100644
--- a/pkgs/by-name/ir/ironcalc/package.nix
+++ b/pkgs/by-name/ir/ironcalc/package.nix
@@ -156,7 +156,6 @@ let
 
   python = python3Packages.ironcalc;
   nodejs = callPackage ./nodejs.nix { };
-  docs = callPackage ./docs.nix { };
 in
 symlinkJoin {
   pname = "ironcalc";
@@ -177,7 +176,6 @@ symlinkJoin {
           widget
           server
           tools
-          docs
           wasm
           nodejs
           python
