From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/etc: use types.record for environment.etc.<name>
Date: Sun, 12 Apr 2026 07:41:53 +0000
Message-ID: <509197.patch.a0e30188459f@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197/commits/a0e30188459fd8e32f029a9557969591b26cb7ff
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

environment.etc.<name> is a typed struct with a few derived defaults;
it needs none of the evalModules machinery that `submodule` brings.
Switch to types.record so each entry merges its handful of fields
directly instead of running a full module fixpoint.

system.build.etc and the docs-disabled system.build.toplevel
derivation hashes are bit-identical before/after.

NIX_SHOW_STATS, minimal `nix-instantiate ./nixos -A system`
(docs disabled, ~95 etc entries):
  nrThunks         6896096 -> 6774363  (-121733, -1.8%)
  nrFunctionCalls  4665644 -> 4579973   (-85671)
  gc.totalBytes     545.5M -> 537.9M     (-7.6M)

With 500 synthetic environment.etc entries:
  nrThunks         7896122 -> 7132889  (-763233, -9.7%)
  gc.totalBytes     604.8M -> 557.1M    (-47.7M)
  cpuTime            5.31s -> 4.36s       (-18%)

Behavioural narrowing: definitions may no longer be functions or carry
imports/options (no in-tree user does). Out-of-tree modules that
extend the element type via `attrsOf (submodule ...)` must switch to
`attrsOf (record ...)`.
---
 nixos/modules/system/etc/etc.nix | 218 ++++++++++++++++---------------
 1 file changed, 110 insertions(+), 108 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 65d3a5192c45..99d3503857e0 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -119,120 +119,122 @@ in
 
       type =
         with lib.types;
-        attrsOf (
-          submodule (
+        attrsOf (record {
+          declarations = [ ./etc.nix ];
+          fields =
+            let
+              field = lib.id;
+            in
             {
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
-                    Whether this /etc file should be generated.  This
-                    option allows specific /etc files to be disabled.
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
-                  description = "Text of the file.";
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
-                    If set to something else than `symlink`,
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
-                    copied (that is, the mode is not 'symlink').
-                  '';
-                };
-
-                user = lib.mkOption {
-                  default = "+${toString config.uid}";
-                  type = lib.types.str;
-                  description = ''
-                    User name of file owner.
-
-                    Only takes effect when the file is copied (that is, the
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
 
+              enable = field {
+                type = lib.types.bool;
+                default = true;
+                description = ''
+                  Whether this /etc file should be generated.  This
+                  option allows specific /etc files to be disabled.
+                '';
               };
 
-              config = {
-                target = lib.mkDefault name;
-                source = lib.mkIf (config.text != null) (
-                  let
-                    name' = "etc-" + lib.replaceStrings [ "/" ] [ "-" ] name;
-                  in
-                  lib.mkDerivedConfig options.text (pkgs.writeText name')
-                );
+              target = field {
+                type = lib.types.str;
+                description = ''
+                  Name of symlink (relative to
+                  {file}`/etc`).  Defaults to the attribute
+                  name.
+                '';
               };
 
-            }
-          )
-        );
+              text = field {
+                default = null;
+                type = lib.types.nullOr lib.types.lines;
+                description = "Text of the file.";
+              };
+
+              source = field {
+                type = lib.types.path;
+                description = "Path of the source file.";
+              };
+
+              mode = field {
+                type = lib.types.str;
+                default = "symlink";
+                example = "0600";
+                description = ''
+                  If set to something else than `symlink`,
+                  the file is copied instead of symlinked, with the given
+                  file mode.
+                '';
+              };
+
+              uid = field {
+                default = 0;
+                type = lib.types.int;
+                description = ''
+                  UID of created file. Only takes effect when the file is
+                  copied (that is, the mode is not 'symlink').
+                '';
+              };
+
+              gid = field {
+                default = 0;
+                type = lib.types.int;
+                description = ''
+                  GID of created file. Only takes effect when the file is
+                  copied (that is, the mode is not 'symlink').
+                '';
+              };
+
+              user = field {
+                defaultText = lib.literalExpression ''"+''${toString uid}"'';
+                type = lib.types.str;
+                description = ''
+                  User name of file owner.
+
+                  Only takes effect when the file is copied (that is, the
+                  mode is not `symlink`).
+
+                  When `services.userborn.enable`, this option has no effect.
+                  You have to assign a `uid` instead. Otherwise this option
+                  takes precedence over `uid`.
+                '';
+              };
+
+              group = field {
+                defaultText = lib.literalExpression ''"+''${toString gid}"'';
+                type = lib.types.str;
+                description = ''
+                  Group name of file owner.
+
+                  Only takes effect when the file is copied (that is, the
+                  mode is not `symlink`).
+
+                  When `services.userborn.enable`, this option has no effect.
+                  You have to assign a `gid` instead. Otherwise this option
+                  takes precedence over `gid`.
+                '';
+              };
+
+            };
+
+          finalise =
+            {
+              name,
+              self,
+              fields,
+            }:
+            {
+              target = lib.mkDefault name;
+              user = lib.mkOptionDefault "+${toString self.uid}";
+              group = lib.mkOptionDefault "+${toString self.gid}";
+              source = lib.mkIf (self.text != null) (
+                let
+                  name' = "etc-" + lib.replaceStrings [ "/" ] [ "-" ] name;
+                in
+                lib.mkOverride fields.text.defsFinal'.highestPrio (pkgs.writeText name' self.text)
+              );
+            };
+        });
 
     };
 
