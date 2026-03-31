From: "Mel" <mel@rnrd.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/datadog-agent: add integration configuration files to /etc/datadog-agent/conf.d
Date: Tue, 31 Mar 2026 05:37:41 +0000
Message-ID: <505193.patch.254c1f41bb3a@nixpkgs.nixlore.dev>
In-Reply-To: <505193@nixpkgs.nixlore.dev>
References: <505193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505193/commits/254c1f41bb3aa52c810039e2dacb550dad37434c
X-GitHub-Login: melnary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously for each integration a user was using we generated a single
conf.yaml file in the respective integration folder, which broke integrations
which relied on the specific data files being included in their configuration folder,
one such integration being SNMP. Now we include the data files shipped by Datadog,
which enables more functionality for various integrations.

Signed-off-by: Mel <mel@rnrd.eu>
---
 .../services/monitoring/datadog-agent.nix     | 49 +++++++++++--------
 1 file changed, 28 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index dd943d4cf7dd..0db25e5799ed 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -32,32 +32,39 @@ let
   }
   // cfg.extraConfig;
 
-  # Generate Datadog configuration files for each configured checks.
-  # This works because check configurations have predictable paths,
-  # and because JSON is a valid subset of YAML.
-  makeCheckConfigs =
-    entries:
-    lib.mapAttrs' (name: conf: {
-      name = "datadog-agent/conf.d/${name}.d/conf.yaml";
-      value.source = pkgs.writeText "${name}-check-conf.yaml" (builtins.toJSON conf);
-    }) entries;
-
   defaultChecks = {
     disk = cfg.diskCheck;
     network = cfg.networkCheck;
   };
 
-  # Assemble all check configurations and the top-level agent
-  # configuration.
-  etcfiles =
-    with pkgs;
-    with builtins;
-    {
-      "datadog-agent/datadog.yaml" = {
-        source = writeText "datadog.yaml" (toJSON ddConf);
-      };
-    }
-    // makeCheckConfigs (cfg.checks // defaultChecks);
+  # Assemble the configuration directory from the agent package defaults,
+  # including integration data directories, overlaid with the user's check
+  # configurations converted to JSON (as YAML subset).
+  confDir =
+    let
+      checks = cfg.checks // defaultChecks;
+    in
+    pkgs.runCommand "datadog-agent-conf.d" { } (
+      ''
+        cp -r ${datadogPkg}/share/datadog-agent/conf.d $out
+        chmod -R u+w $out
+      ''
+      + lib.concatStringsSep "\n" (
+        lib.mapAttrsToList (name: conf: ''
+          mkdir -p $out/${name}.d
+          cp ${pkgs.writeText "${name}-check-conf.yaml" (builtins.toJSON conf)} $out/${name}.d/conf.yaml
+        '') checks
+      )
+    );
+
+  etcfiles = {
+    "datadog-agent/datadog.yaml" = {
+      source = pkgs.writeText "datadog.yaml" (builtins.toJSON ddConf);
+    };
+    "datadog-agent/conf.d" = {
+      source = confDir;
+    };
+  };
 
   # Apply the configured extraIntegrations to the provided agent
   # package. See the documentation of `dd-agent/integrations-core.nix`
