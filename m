From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] secret contract: declare behavior test
Date: Sun, 10 Aug 2025 13:48:06 +0000
Message-ID: <432529.patch.972d1c9898a6@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/972d1c9898a634dc7fe7aa86a399133c5d81b4c8
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/contracts/secret.nix | 79 ++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/nixos/modules/contracts/secret.nix b/nixos/modules/contracts/secret.nix
index acfaf4d00471..39597d5ab271 100644
--- a/nixos/modules/contracts/secret.nix
+++ b/nixos/modules/contracts/secret.nix
@@ -47,5 +47,84 @@ in
         '';
       };
     };
+
+    behaviorTest =
+      {
+        providerRoot,
+        extraModules ? [ ],
+      }:
+      {
+        nodes.machine =
+          { config, ... }:
+          {
+            imports = extraModules;
+
+            options.test = {
+              owner = mkOption {
+                type = str;
+                default = "root";
+              };
+
+              group = mkOption {
+                type = str;
+                default = "root";
+              };
+
+              mode = mkOption {
+                type = str;
+                default = "0400";
+              };
+
+              content = mkOption {
+                type = str;
+                default = "a super secret secret!";
+              };
+            };
+
+            config = lib.mkMerge [
+              (lib.setAttrByPath providerRoot {
+                # We set consumer.input and not input directly because the latter is readOnly.
+                consumer.input = {
+                  inherit (config.test) owner group mode;
+                };
+              })
+              (lib.mkIf (config.test.owner != "root") {
+                users.users.${config.test.owner}.isNormalUser = true;
+              })
+              (lib.mkIf (config.test.group != "root") {
+                users.groups.${config.test.group} = { };
+              })
+            ];
+          };
+
+        testScript =
+          { nodes, ... }:
+          let
+            cfg = nodes.machine;
+            inherit (lib.getAttrFromPath providerRoot nodes.machine) output;
+          in
+          ''
+            owner = machine.succeed("stat -c '%U' ${output.path}").strip()
+            print(f"Got owner {owner}")
+            if owner != "${cfg.test.owner}":
+                raise Exception(f"Owner should be '${cfg.test.owner}' but got '{owner}'")
+
+            group = machine.succeed("stat -c '%G' ${output.path}").strip()
+            print(f"Got group {group}")
+            if group != "${cfg.test.group}":
+                raise Exception(f"Group should be '${cfg.test.group}' but got '{group}'")
+
+            mode = str(int(machine.succeed("stat -c '%a' ${output.path}").strip()))
+            print(f"Got mode {mode}")
+            wantedMode = str(int("${cfg.test.mode}"))
+            if mode != wantedMode:
+                raise Exception(f"Mode should be '{wantedMode}' but got '{mode}'")
+
+            content = machine.succeed("cat ${output.path}").strip()
+            print(f"Got content {content}")
+            if content != "${cfg.test.content}":
+                raise Exception(f"Content should be '${cfg.test.content}' but got '{content}'")
+          '';
+      };
   };
 }
