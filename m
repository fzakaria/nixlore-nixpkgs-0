From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] cataclysm.mkCataclym: Make wrapper first-class
Date: Fri, 14 Nov 2025 20:45:34 +0000
Message-ID: <461699.patch.b4bdc3c9552f@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/b4bdc3c9552f44c46bacca243e16bcd573e513a0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/default.nix     |  2 +-
 pkgs/games/cataclysm-dda/mkCataclysm.nix | 10 ++--
 pkgs/games/cataclysm-dda/wrapper.nix     | 63 +++++++++---------------
 3 files changed, 31 insertions(+), 44 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 1919938a15f0..b0b076646922 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -26,7 +26,7 @@ lib.makeScope newScope (
     mkCataclysm = callPackage ./mkCataclysm.nix { };
     pkgs = callPackage ./pkgs { };
 
-    wrapCDDA = callPackage ./wrapper.nix { };
+    wrapCDDA = _: throw "'cataclysm.wrapCDDA' should be accessed via 'cataclysm.$GAME.withMods'";
   }
   // lib.optionalAttrs config.allowAliases {
     buildMod = lib.warn "'cataclysm.buildMod' has been moved to 'cataclysm.pkgs.buildMod'" self.pkgs.buildMod;
diff --git a/pkgs/games/cataclysm-dda/mkCataclysm.nix b/pkgs/games/cataclysm-dda/mkCataclysm.nix
index c3d4a9d20c45..252bfcabc658 100644
--- a/pkgs/games/cataclysm-dda/mkCataclysm.nix
+++ b/pkgs/games/cataclysm-dda/mkCataclysm.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  pkgs,
   wrapCDDA,
   callPackage,
   runtimeShell,
@@ -141,8 +140,13 @@ lib.extendMkDerivation {
           hasTiles = true;
         });
 
-        inherit pkgs;
-        withMod = wrapCDDA finalAttrs.finalPackage;
+        # User provides a selector predicate to filter the cataclysm mods
+        withMods =
+          selector:
+          callPackage ./wrapper.nix {
+            inherit selector;
+            unwrapped = finalAttrs.finalPackage;
+          };
       }
       // passthru;
 
diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
index 58d09b132686..938a0a4cf4a4 100644
--- a/pkgs/games/cataclysm-dda/wrapper.nix
+++ b/pkgs/games/cataclysm-dda/wrapper.nix
@@ -1,50 +1,33 @@
 {
   lib,
   symlinkJoin,
-  makeWrapper,
+  makeBinaryWrapper,
+  # Unwrapped Cataclysm game
+  unwrapped,
+  # Selector predicate function
+  # Attrs Pkgs -> List Pkgs
+  selector,
+  # The Cataclysm mod packages, not the Nixpkgs set.
+  pkgs,
 }:
-
-unwrapped:
-
-pkgsSpec:
-
 let
-  mods = if lib.isFunction pkgsSpec then pkgsSpec unwrapped.pkgs else pkgsSpec;
+  mods = if lib.isFunction selector then selector pkgs else selector;
 in
+symlinkJoin {
+  name = unwrapped.pname + "-with-mods-" + unwrapped.version;
 
-if builtins.length mods == 0 then
-  unwrapped
-else
-  symlinkJoin {
-    name = unwrapped.name + "-with-mods";
-
-    paths = [ unwrapped ] ++ mods;
+  paths = [ unwrapped ] ++ mods;
 
-    nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
 
-    postBuild = ''
-      if [ -x $out/bin/cataclysm ]; then
-          wrapProgram $out/bin/cataclysm \
-              --add-flags "--datadir $out/share/cataclysm-dda/"
-      fi
-      if [ -x $out/bin/cataclysm-tiles ]; then
-          wrapProgram $out/bin/cataclysm-tiles \
-              --add-flags "--datadir $out/share/cataclysm-dda/"
-      fi
+  postBuild = ''
+    wrapProgram "$out/bin/${unwrapped.meta.mainProgram}" \
+      --add-flags "--basepath $out"
+  '';
 
-      # Launch the wrapped program
-      replaceProgram() {
-          cp "$1" "''${1}.bk"
-          unlink "$1"
-          mv "''${1}.bk" "$1"
-          sed -i "$1" -e "s,${builtins.storeDir}/.\+\(/bin/cataclysm-tiles\),$out\1,"
-      }
-      for script in "$out/share/applications/cataclysm-dda.desktop" \
-                    "$out/Applications/Cataclysm.app/Contents/MacOS/Cataclysm.sh"
-      do
-          if [ -e "$script" ]; then
-              replaceProgram "$script"
-          fi
-      done
-    '';
-  }
+  # Remove position so that the derivation position is
+  # correct
+  meta = builtins.removeAttrs unwrapped.meta [ "position" ];
+}
