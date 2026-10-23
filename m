From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixos/neovim: use `pkgs.generatedFiles` for `runtime`
Date: Fri, 23 Oct 2026 14:13:14 +0000
Message-ID: <577887.patch.c2dc645149dc@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/c2dc645149dc06cea24c316c871a2ef5742de830
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entries keep the `enable`, `target`, `text` and `source` options,
which now come from `pkgs.generatedFiles`. The content and the installed location of
each file stay the same.

The module maps each file into `environment.etc`, so that other modules are
able to add files to the same directory, thus it does not use
`toDirectory`.

Assisted-by: Claude:claude-fable-5-1
---
 nixos/modules/programs/neovim.nix | 68 +++++--------------------------
 1 file changed, 11 insertions(+), 57 deletions(-)

diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index 30e0d828ae7d..7a439bab7d53 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -7,6 +7,9 @@
 
 let
   cfg = config.programs.neovim;
+  runtimeFiles = pkgs.generatedFiles {
+    namePrefix = "nvim-runtime";
+  };
 in
 {
   options.programs.neovim = {
@@ -110,50 +113,7 @@ in
         Set of files that have to be linked in {file}`runtime`.
       '';
 
-      type =
-        with lib.types;
-        attrsOf (
-          submodule (
-            { name, config, ... }:
-            {
-              options = {
-
-                enable = lib.mkOption {
-                  type = lib.types.bool;
-                  default = true;
-                  description = ''
-                    Whether this runtime directory should be generated.  This
-                    option allows specific runtime files to be disabled.
-                  '';
-                };
-
-                target = lib.mkOption {
-                  type = lib.types.str;
-                  description = ''
-                    Name of symlink.  Defaults to the attribute
-                    name.
-                  '';
-                };
-
-                text = lib.mkOption {
-                  default = null;
-                  type = lib.types.nullOr lib.types.lines;
-                  description = "Text of the file.";
-                };
-
-                source = lib.mkOption {
-                  default = null;
-                  type = lib.types.nullOr lib.types.path;
-                  description = "Path of the source file.";
-                };
-
-              };
-
-              config.target = lib.mkDefault name;
-            }
-          )
-        );
-
+      type = lib.types.attrsOf runtimeFiles.type;
     };
   };
 
@@ -167,19 +127,13 @@ in
     # from other packages will be used by neovim.
     environment.pathsToLink = [ "/share/nvim" ];
 
-    environment.etc = builtins.listToAttrs (
-      builtins.attrValues (
-        builtins.mapAttrs (name: value: {
-          name = "xdg/nvim/${name}";
-          value = removeAttrs (
-            value
-            // {
-              target = "xdg/nvim/${value.target}";
-            }
-          ) (lib.optionals (isNull value.source) [ "source" ]);
-        }) cfg.runtime
-      )
-    );
+    environment.etc = lib.mapAttrs' (name: value: {
+      name = "xdg/nvim/${name}";
+      value = {
+        inherit (value) enable source;
+        target = "xdg/nvim/${value.target}";
+      };
+    }) cfg.runtime;
 
     programs.neovim.finalPackage = pkgs.wrapNeovim cfg.package {
       inherit (cfg)
