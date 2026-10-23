From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] nixos/rspamd: use `pkgs.generatedFiles` for `locals` and `overrides`
Date: Fri, 23 Oct 2026 14:13:12 +0000
Message-ID: <577887.patch.0d407394c3d7@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/0d407394c3d74aff9c9f6ea099731692ff8de6eb
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entries keep the `enable`, `text` and `source` options, and gain
`target`, which `toDirectory` honors when it makes the `local.d` and
`override.d` directories.

The configuration directory now holds `local.d` and `override.d` as
symlinks to directories, where it held two directories of symlinks before.
The set of files that rspamd reads, and their content, stay the same.

`source` now takes the priority of `text`, through `mkDerivedConfig`,
where it took `mkDefault` before. An entry that holds both a `text` and a
`source` is now an error, instead of silently keeping the `source`.

Assisted-by: Claude:claude-fable-5-1
---
 nixos/modules/services/mail/rspamd.nix | 74 ++++++++------------------
 1 file changed, 23 insertions(+), 51 deletions(-)

diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
index 11867a6601ac..ed6a9e0897c4 100644
--- a/nixos/modules/services/mail/rspamd.nix
+++ b/nixos/modules/services/mail/rspamd.nix
@@ -227,63 +227,35 @@ let
     ''}
   '';
 
-  filterFiles = files: filterAttrs (n: v: v.enable) files;
+  configFiles =
+    prefix:
+    pkgs.generatedFiles {
+      namePrefix = "rspamd-${prefix}";
+    };
+  localFiles = configFiles "locals";
+  overrideFiles = configFiles "overrides";
+
   rspamdDir = pkgs.linkFarm "etc-rspamd-dir" (
-    (mapAttrsToList (name: file: {
-      name = "local.d/${name}";
-      path = file.source;
-    }) (filterFiles cfg.locals))
-    ++ (mapAttrsToList (name: file: {
-      name = "override.d/${name}";
-      path = file.source;
-    }) (filterFiles cfg.overrides))
-    ++ (optional (cfg.localLuaRules != null) {
-      name = "rspamd.local.lua";
-      path = cfg.localLuaRules;
-    })
-    ++ [
+    [
+      {
+        name = "local.d";
+        path = localFiles.toDirectory "rspamd-local.d" cfg.locals;
+      }
+      {
+        name = "override.d";
+        path = overrideFiles.toDirectory "rspamd-override.d" cfg.overrides;
+      }
       {
         name = "rspamd.conf";
         path = rspamdConfFile;
       }
     ]
+    ++ optional (cfg.localLuaRules != null) {
+      name = "rspamd.local.lua";
+      path = cfg.localLuaRules;
+    }
   );
 
-  configFileModule =
-    prefix:
-    { name, config, ... }:
-    {
-      options = {
-        enable = mkOption {
-          type = types.bool;
-          default = true;
-          description = ''
-            Whether this file ${prefix} should be generated.  This
-            option allows specific ${prefix} files to be disabled.
-          '';
-        };
-
-        text = mkOption {
-          default = null;
-          type = types.nullOr types.lines;
-          description = "Text of the file.";
-        };
-
-        source = mkOption {
-          type = types.path;
-          description = "Path of the source file.";
-        };
-      };
-      config = {
-        source = mkIf (config.text != null) (
-          let
-            name' = "rspamd-${prefix}-" + baseNameOf name;
-          in
-          mkDefault (pkgs.writeText name' config.text)
-        );
-      };
-    };
-
   configOverrides =
     (mapAttrs' (
       n: v:
@@ -312,7 +284,7 @@ in
       };
 
       locals = mkOption {
-        type = with types; attrsOf (submodule (configFileModule "locals"));
+        type = types.attrsOf localFiles.type;
         default = { };
         description = ''
           Local configuration files, written into {file}`/etc/rspamd/local.d/{name}`.
@@ -325,7 +297,7 @@ in
       };
 
       overrides = mkOption {
-        type = with types; attrsOf (submodule (configFileModule "overrides"));
+        type = types.attrsOf overrideFiles.type;
         default = { };
         description = ''
           Overridden configuration files, written into {file}`/etc/rspamd/override.d/{name}`.
