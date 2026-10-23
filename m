From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos/etc: use `pkgs.generatedFiles` for `environment.etc`
Date: Fri, 23 Oct 2026 14:13:11 +0000
Message-ID: <577887.patch.71b6c75bdd5e@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/71b6c75bdd5ef4778992b89af90e9f6d15ba2b3b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`environment.etc.<name>` keeps the `enable`, `target`, `text` and `source`
options, which now come from `pkgs.generatedFiles`. The descriptions of these four
options come from the type.

`mode`, `uid`, `gid`, `user` and `group` apply to the installation of the
file and not to its generation, so they stay here, as `extraModules` of the
type.

The content, the installed location and the name of the derivation of each
file stay the same.

Assisted-by: Claude:claude-fable-5-1
---
 nixos/modules/system/etc/etc.nix | 186 ++++++++++++-------------------
 1 file changed, 72 insertions(+), 114 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index cfed543714ea..9ebf0042519a 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -7,6 +7,77 @@
 }:
 let
 
+  etcFiles = pkgs.generatedFiles {
+    namePrefix = "etc";
+    extraModules = [
+      (
+        { config, ... }:
+        {
+          options = {
+
+            mode = lib.mkOption {
+              type = lib.types.str;
+              default = "symlink";
+              example = "0600";
+              description = ''
+                If set to something other than `symlink`,
+                the file is copied instead of symlinked, with the given
+                file mode.
+              '';
+            };
+
+            uid = lib.mkOption {
+              default = 0;
+              type = lib.types.int;
+              description = ''
+                UID of created file. Only takes effect when the file is
+                copied (that is, the mode is not 'symlink').
+              '';
+            };
+
+            gid = lib.mkOption {
+              default = 0;
+              type = lib.types.int;
+              description = ''
+                GID of created file. Only takes effect when the file is
+                copied (that is, the mode is not `symlink`).
+              '';
+            };
+
+            user = lib.mkOption {
+              default = "+${toString config.uid}";
+              type = lib.types.str;
+              description = ''
+                User name of file owner. Only takes effect when the file is copied (that is, the
+                mode is not `symlink`).
+
+                When `services.userborn.enable`, this option has no effect.
+                You have to assign a `uid` instead. Otherwise this option
+                takes precedence over `uid`.
+              '';
+            };
+
+            group = lib.mkOption {
+              default = "+${toString config.gid}";
+              type = lib.types.str;
+              description = ''
+                Group name of file owner.
+
+                Only takes effect when the file is copied (that is, the
+                mode is not `symlink`).
+
+                When `services.userborn.enable`, this option has no effect.
+                You have to assign a `gid` instead. Otherwise this option
+                takes precedence over `gid`.
+              '';
+            };
+
+          };
+        }
+      )
+    ];
+  };
+
   etc' = lib.filter (f: f.enable) (lib.attrValues config.environment.etc);
 
   etc =
@@ -133,120 +204,7 @@ in
         Set of files that have to be linked in {file}`/etc`.
       '';
 
-      type =
-        with lib.types;
-        attrsOf (
-          submodule (
-            {
-              name,
-              config,
-              options,
-              ...
-            }:
-            {
-              options = {
-
-                enable = lib.mkOption {
-                  type = lib.types.bool;
-                  default = true;
-                  description = ''
-                    Whether this `/etc` file should be generated.  This
-                    option allows specific `/etc` files to be disabled.
-                  '';
-                };
-
-                target = lib.mkOption {
-                  type = lib.types.str;
-                  description = ''
-                    Name of symlink (relative to
-                    {file}`/etc`).  Defaults to the attribute
-                    name.
-                  '';
-                };
-
-                text = lib.mkOption {
-                  default = null;
-                  type = lib.types.nullOr lib.types.lines;
-                  description = "Text content of the file.";
-                };
-
-                source = lib.mkOption {
-                  type = lib.types.path;
-                  description = "Path of the source file.";
-                };
-
-                mode = lib.mkOption {
-                  type = lib.types.str;
-                  default = "symlink";
-                  example = "0600";
-                  description = ''
-                    If set to something other than `symlink`,
-                    the file is copied instead of symlinked, with the given
-                    file mode.
-                  '';
-                };
-
-                uid = lib.mkOption {
-                  default = 0;
-                  type = lib.types.int;
-                  description = ''
-                    UID of created file. Only takes effect when the file is
-                    copied (that is, the mode is not 'symlink').
-                  '';
-                };
-
-                gid = lib.mkOption {
-                  default = 0;
-                  type = lib.types.int;
-                  description = ''
-                    GID of created file. Only takes effect when the file is
-                    copied (that is, the mode is not `symlink`).
-                  '';
-                };
-
-                user = lib.mkOption {
-                  default = "+${toString config.uid}";
-                  type = lib.types.str;
-                  description = ''
-                    User name of file owner. Only takes effect when the file is copied (that is, the
-                    mode is not `symlink`).
-
-                    When `services.userborn.enable`, this option has no effect.
-                    You have to assign a `uid` instead. Otherwise this option
-                    takes precedence over `uid`.
-                  '';
-                };
-
-                group = lib.mkOption {
-                  default = "+${toString config.gid}";
-                  type = lib.types.str;
-                  description = ''
-                    Group name of file owner.
-
-                    Only takes effect when the file is copied (that is, the
-                    mode is not `symlink`).
-
-                    When `services.userborn.enable`, this option has no effect.
-                    You have to assign a `gid` instead. Otherwise this option
-                    takes precedence over `gid`.
-                  '';
-                };
-
-              };
-
-              config = {
-                target = lib.mkDefault name;
-                source = lib.mkIf (config.text != null) (
-                  let
-                    name' = "etc-" + lib.replaceStrings [ "/" ] [ "-" ] name;
-                  in
-                  lib.mkDerivedConfig options.text (pkgs.writeText name')
-                );
-              };
-
-            }
-          )
-        );
+      type = lib.types.attrsOf etcFiles.type;
 
     };
 
