From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.tailwind: Remove override
Date: Fri, 13 Feb 2026 00:28:32 +0000
Message-ID: <489965.patch.f372e830ccd3@nixpkgs.nixlore.dev>
In-Reply-To: <489965@nixpkgs.nixlore.dev>
References: <489965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489965/commits/f372e830ccd32d2a25cdf2518021c8df559a9b43
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks tailwind, but according to #489959 pkgs.nodePackages."@tailwindcss/*" is about to be removed.
---
 .../haskell-modules/configuration-nix.nix     | 24 -------------------
 1 file changed, 24 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index dd5dcb261703..e30198453072 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1909,30 +1909,6 @@ builtins.intersectAttrs super {
     broken = false;
   }) super.cabal-install;
 
-  tailwind =
-    addBuildDepend
-      # Overrides for tailwindcss copied from:
-      # https://github.com/EmaApps/emanote/blob/master/nix/tailwind.nix
-      (pkgs.tailwindcss.overrideAttrs (old: {
-        plugins = [
-          pkgs.nodePackages."@tailwindcss/aspect-ratio"
-          pkgs.nodePackages."@tailwindcss/forms"
-          pkgs.nodePackages."@tailwindcss/line-clamp"
-          pkgs.nodePackages."@tailwindcss/typography"
-        ];
-        # Added a shim for the `tailwindcss` CLI entry point
-        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.buildPackages.makeBinaryWrapper ];
-        postInstall = (old.postInstall or "") + ''
-          nodePath=""
-          for p in "$out" "${pkgs.postcss}" $plugins; do
-            nodePath="$nodePath''${nodePath:+:}$p/lib/node_modules"
-          done
-          makeWrapper "$out/bin/tailwindcss" "$out/bin/tailwind" --prefix NODE_PATH : "$nodePath"
-          unset nodePath
-        '';
-      }))
-      super.tailwind;
-
   keid-render-basic = addBuildTool pkgs.glslang super.keid-render-basic;
 
   # Disable checks to break dependency loop with SCalendar
