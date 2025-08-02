From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/eval-config: move pkgsModule into baseModules
Date: Sat, 02 Aug 2025 12:22:56 +0000
Message-ID: <430356.patch.0c2b94ba9fa9@nixpkgs.nixlore.dev>
In-Reply-To: <430356@nixpkgs.nixlore.dev>
References: <430356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430356/commits/0c2b94ba9fa9fb2b8e1197f11a7c189d747cb652
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#430335 calling eval-config with empty baseModules should be possible
Currently the 'pkgsModule' defines 'config.nixpkgs' with no matching declaration
when the module list is empty. Leading to a failing evaluation
---
 nixos/lib/eval-config.nix | 44 +++++++++++++++++++--------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
index a39bf7599c7d..4e54af7cdb48 100644
--- a/nixos/lib/eval-config.nix
+++ b/nixos/lib/eval-config.nix
@@ -19,7 +19,28 @@ evalConfigArgs@{
   # !!! what do we gain by making this configurable?
   #     we can add modules that are included in specialisations, regardless
   #     of inheritParentConfig.
-  baseModules ? import ../modules/module-list.nix,
+  baseModules ? (
+    let
+      pkgsModule = rec {
+        _file = ./eval-config.nix;
+        key = _file;
+        config = lib.mkMerge (
+          (lib.optional (system != null) {
+            # Explicit `nixpkgs.system` or `nixpkgs.localSystem` should override
+            # this.  Since the latter defaults to the former, the former should
+            # default to the argument. That way this new default could propagate all
+            # they way through, but has the last priority behind everything else.
+            nixpkgs.system = lib.mkDefault system;
+          })
+          ++ (lib.optional (pkgs != null) {
+            # This should be default priority, so it conflicts with any user-defined pkgs.
+            nixpkgs.pkgs = pkgs;
+          })
+        );
+      };
+    in
+    import ../modules/module-list.nix ++ [ pkgsModule ]
+  ),
   # !!! See comment about args in lib/modules.nix
   extraArgs ? { },
   # !!! See comment about args in lib/modules.nix
@@ -57,9 +78,7 @@ evalConfigArgs@{
         e
     ),
 }:
-
 let
-  inherit (lib) optional;
 
   evalModulesMinimal =
     (import ./default.nix {
@@ -68,24 +87,6 @@ let
       featureFlags.minimalModules = { };
     }).evalModules;
 
-  pkgsModule = rec {
-    _file = ./eval-config.nix;
-    key = _file;
-    config = lib.mkMerge (
-      (optional (system != null) {
-        # Explicit `nixpkgs.system` or `nixpkgs.localSystem` should override
-        # this.  Since the latter defaults to the former, the former should
-        # default to the argument. That way this new default could propagate all
-        # they way through, but has the last priority behind everything else.
-        nixpkgs.system = lib.mkDefault system;
-      })
-      ++ (optional (pkgs != null) {
-        # This should be default priority, so it conflicts with any user-defined pkgs.
-        nixpkgs.pkgs = pkgs;
-      })
-    );
-  };
-
   withWarnings =
     x:
     lib.warnIf (evalConfigArgs ? extraArgs)
@@ -135,7 +136,6 @@ let
       baseModules
       ++ extraModules
       ++ [
-        pkgsModule
         modulesModule
       ];
   });
