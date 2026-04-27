From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/spire: type server NodeAttestor plugins
Date: Mon, 27 Apr 2026 13:21:32 +0000
Message-ID: <514026.patch.321694cb3f29@nixpkgs.nixlore.dev>
In-Reply-To: <514026@nixpkgs.nixlore.dev>
References: <514026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514026/commits/321694cb3f295a6e58000419c1e463f815c16e19
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/security/spire/server.nix        | 33 +++++++++++++++++--
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/security/spire/server.nix b/nixos/modules/services/security/spire/server.nix
index 44025d77e50b..834403b6f084 100644
--- a/nixos/modules/services/security/spire/server.nix
+++ b/nixos/modules/services/security/spire/server.nix
@@ -59,8 +59,35 @@ in
               Built-in plugin types can be found at [the plugin types documentation](https://spiffe.io/docs/latest/deploying/spire_server/#plugin-types).
               See [plugin configuration](https://spiffe.io/docs/latest/deploying/spire_server/#plugin-configuration) for options and how to configure external plugins.
             '';
-            # TODO: We can probably enforce some of these constraints with a submodule
-            type = format.type;
+            type = lib.types.submodule {
+              freeformType = format.type;
+              options.NodeAttestor = lib.mkOption {
+                default = { };
+                description = ''
+                  NodeAttestor plugins implement validation logic for nodes attempting to assert their identity.
+                  They are generally paired with an agent plugin of the same type.
+                  See [the documentation](https://spiffe.io/docs/latest/deploying/spire_server/#nodeattestor)
+                  for the list of built-in NodeAttestor plugins.
+                '';
+                type = lib.types.submodule {
+                  freeformType = format.type;
+                  options.join_token = lib.mkOption {
+                    default = null;
+                    description = "Join token based node attestation.";
+                    type = lib.types.nullOr (
+                      lib.types.submodule {
+                        freeformType = format.type;
+                        options.plugin_data = lib.mkOption {
+                          type = format.type;
+                          default = { };
+                          description = "Plugin data for the join_token NodeAttestor.";
+                        };
+                      }
+                    );
+                  };
+                };
+              };
+            };
             example = {
               KeyManager.memory.plugin_data = { };
               DataStore.sql.plugin_data = {
@@ -76,7 +103,7 @@ in
 
     configFile = lib.mkOption {
       type = lib.types.path;
-      default = format.generate "server.conf" cfg.settings;
+      default = format.generate "server.conf" (lib.filterAttrsRecursive (_: v: v != null) cfg.settings);
       defaultText = "Config file generated from services.spire.server.settings";
       description = ''
         Path to the SPIRE server configuration file. See [the documentation](https://spiffe.io/docs/latest/deploying/spire_server/) for more information.
