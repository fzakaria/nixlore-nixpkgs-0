From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/direnv: add nushell integration
Date: Thu, 01 Oct 2026 08:48:27 +0000
Message-ID: <568949.patch.c4fba51e8cdc@nixpkgs.nixlore.dev>
In-Reply-To: <568949@nixpkgs.nixlore.dev>
References: <568949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568949/commits/c4fba51e8cdc93801891616796d61ab2f0952716
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/direnv.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index fc8c52824090..870e5fdd9c1d 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -43,6 +43,9 @@ in
     enableXonshIntegration = enabledOption ''
       Xonsh integration
     '';
+    enableNushellIntegration = enabledOption ''
+      Nushell integration
+    '';
 
     direnvrcExtra = lib.mkOption {
       type = lib.types.lines;
@@ -127,6 +130,47 @@ in
         end
       '';
 
+      nushell.interactiveShellInit = lib.mkIf cfg.enableNushellIntegration ''
+        if ${lib.boolToString cfg.loadInNixShell} or not ($env.PATH | any {|p| $p | str contains "/nix/store" }) {
+          $env.config = ($env.config? | default {})
+          $env.config.hooks = ($env.config.hooks? | default {})
+          $env.config.hooks.pre_prompt = (
+              $env.config.hooks.pre_prompt?
+              | default []
+              | append {||
+                  let direnv = (
+                      ${lib.getExe cfg.package} export json
+                      | from json --strict
+                      | default {}
+                  )
+                  for key in ($direnv | columns) {
+                      if ($direnv | get $key) == null {
+                          hide-env --ignore-errors $key
+                      }
+                  }
+                  $direnv
+                  | items {|key, value|
+                      let value = do (
+                          {
+                            "PATH": {
+                              from_string: {|s| $s | split row (char esep) | path expand --no-symlink }
+                              to_string: {|v| $v | path expand --no-symlink | str join (char esep) }
+                            }
+                          }
+                          | merge ($env.ENV_CONVERSIONS? | default {})
+                          | get ([[value, optional, insensitive]; [$key, true, true] [from_string, true, false]] | into cell-path)
+                          | if ($in | is-empty) { {|x| $x} } else { $in }
+                      ) $value
+                      return [ $key $value ]
+                  }
+                  | where {|pair| $pair.1 != null }
+                  | into record
+                  | load-env
+              }
+          )
+        }
+      '';
+
       xonsh = lib.mkIf cfg.enableXonshIntegration {
         extraPackages = ps: [ ps.xonsh.xontribs.xonsh-direnv ];
         config = ''
