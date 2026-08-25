From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/radicle: Make declarative seeding possible
Date: Tue, 25 Aug 2026 08:27:22 +0000
Message-ID: <556340.patch.266bf5771136@nixpkgs.nixlore.dev>
In-Reply-To: <556340@nixpkgs.nixlore.dev>
References: <556340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556340/commits/266bf577113654bb53d5f92a3c01bf843c402a92
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/radicle.nix | 56 +++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index 3456faeabd0e..752203a48b5f 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -301,6 +301,25 @@ in
         };
       };
     };
+    declarativeSeeding = type = attrsOf (submodule {
+      options = {
+        enable = lib.mkEnableOption {
+          type = str;
+          description = "Enable declarative seeding. Beware, this would effectively unseed repositories seeded manually (using `rad seed`) and not declared.";
+        };
+        repositories = lib.mkOption {
+          type = with lib.types; listOf str;
+          description = "The list of repositories to seed.";
+          default = [ ];
+          example = [ "rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5" ];
+        };
+      };
+    });
+    repositoriesToSeed = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [ ];
+      description = "List of repositories to seed";
+    };
   };
 
   config = lib.mkIf cfg.enable (
@@ -434,6 +453,43 @@ in
           })
         ]
       ))
+
+      (lib.mkIf cfg.declarativeSeeding.enable (
+        systemd.services = lib.optionalAttrs config.services.radicle.enable {
+          radicle-seed = {
+            bindsTo = [ "radicle-node.service" ];
+            after = [ "radicle-node.service" ];
+
+            path = [
+              config.services.radicle.package
+            ];
+
+            environment = env;
+
+            serviceConfig = {
+              User = config.users.users.radicle.name;
+              Group = config.users.groups.radicle.name;
+              Type = "oneshot";
+
+              ImportCredential = config.systemd.services.radicle-node.serviceConfig.ImportCredential or [ ];
+              LoadCredential = config.systemd.services.radicle-node.serviceConfig.LoadCredential or [ ];
+
+              ReadWritePaths = [ RAD_HOME ];
+              RuntimeDirectory = "radicle-seed";
+              WorkingDirectory = "/run/radicle-seed";
+              ExecStart = pkgs.writers.writeNu "radicle-seed" ''
+                let toSeed = ${''["'' + (builtins.concatStringsSep ''", "'' (lib.attrValues cfg.declatativeSeeding.repositories)) + ''"]''}
+                let seeded = ls $"(rad path)/storage" | get name | split column "/" | each { get column5 | $"rad:($in)" }
+
+                $toSeed | where $it not-in $seeded | each { |r| rad seed $r }
+                $seeded | where $it not-in $toSeed | each { |r| rad unseed $r }
+              '';
+            };
+
+            wantedBy = [ "multi-user.target" ];
+          };
+        }
+      )
     ]
   );
 
