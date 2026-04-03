From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tdarr: Add worker and script to update tdarr options via API
Date: Fri, 03 Apr 2026 04:18:50 +0000
Message-ID: <506201.patch.9dad68592490@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201/commits/9dad68592490cca61d231c697b624e784cfd9479
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/tdarr/apply-node-db-config.sh        |  81 ++++++++
 nixos/modules/services/misc/tdarr/node.nix    | 193 +++++++++++++-----
 nixos/modules/services/misc/tdarr/tdarr.md    |   7 +
 3 files changed, 230 insertions(+), 51 deletions(-)
 create mode 100644 nixos/modules/services/misc/tdarr/apply-node-db-config.sh

diff --git a/nixos/modules/services/misc/tdarr/apply-node-db-config.sh b/nixos/modules/services/misc/tdarr/apply-node-db-config.sh
new file mode 100644
index 000000000000..e365a76a7dda
--- /dev/null
+++ b/nixos/modules/services/misc/tdarr/apply-node-db-config.sh
@@ -0,0 +1,81 @@
+#!/usr/bin/env bash
+# Apply Tdarr node settings to NodeJSONDB via /api/v2/cruddb.
+# Usage: tdarr-apply-node-db-config <server-url> <node-id> <node-updates-file> [node-config-path]
+
+set -euo pipefail
+
+if [ "$#" -lt 3 ]; then
+  echo "usage: tdarr-apply-node-db-config <server-url> <node-id> <node-updates-file> [node-config-path]" >&2
+  exit 1
+fi
+
+server_url="$1"
+node_id="$2"
+node_updates_file="$3"
+node_config_path="${4:-}"
+
+if [ ! -f "$node_updates_file" ]; then
+  echo "node updates file not found: $node_updates_file" >&2
+  exit 1
+fi
+
+log() {
+  printf '%s\n' "$*"
+}
+
+log "Tdarr node config sync: waiting for server at ${server_url}"
+
+# Wait for Tdarr server API.
+for _ in $(seq 1 60); do
+  if curl -sf --max-time 5 "$server_url/api/v2/status" >/dev/null; then
+    break
+  fi
+  sleep 1
+done
+curl -sf --max-time 5 "$server_url/api/v2/status" >/dev/null || { echo "Tdarr server API did not become ready in time" >&2; exit 1; }
+
+# Wait for node row to appear in NodeJSONDB.
+row='{}'
+for _ in $(seq 1 90); do
+  payload_get="$(jq -cn --arg docID "$node_id" \
+    '{data:{collection:"NodeJSONDB",mode:"getById",docID:$docID}}')"
+
+  row="$(curl -sf --max-time 5 \
+    -X POST "$server_url/api/v2/cruddb" \
+    -H 'Content-Type: application/json' \
+    --data "$payload_get" || echo '{}')"
+
+  if [ "$row" != "{}" ] && [ "$row" != "null" ]; then
+    break
+  fi
+  sleep 1
+done
+[ "$row" != "{}" ] && [ "$row" != "null" ] || { echo "Tdarr node did not appear in NodeJSONDB in time" >&2; exit 1; }
+
+log "Tdarr node config sync: updating NodeJSONDB for ${node_id}"
+
+# Build update payload safely using file
+payload_update="$(jq -cn \
+  --arg docID "$node_id" \
+  --slurpfile obj "$node_updates_file" \
+  '{data:{collection:"NodeJSONDB",mode:"update",docID:$docID,obj:$obj[0]}}')"
+
+log "Tdarr node config sync: update payload ${payload_update}"
+
+curl -sf --max-time 10 \
+  -X POST "$server_url/api/v2/cruddb" \
+  -H 'Content-Type: application/json' \
+  --data "$payload_update" >/dev/null
+
+# Merge back into on-disk config if present
+if [ -n "$node_config_path" ] && [ -f "$node_config_path" ]; then
+  tmp_file="$(mktemp)"
+
+  jq --slurpfile obj "$node_updates_file" \
+    '. * $obj[0]' \
+    "$node_config_path" > "$tmp_file"
+
+  mv "$tmp_file" "$node_config_path"
+
+  log "Tdarr node config sync: merged desired values into ${node_config_path}"
+fi
diff --git a/nixos/modules/services/misc/tdarr/node.nix b/nixos/modules/services/misc/tdarr/node.nix
index a54203edf786..0980f14184e9 100644
--- a/nixos/modules/services/misc/tdarr/node.nix
+++ b/nixos/modules/services/misc/tdarr/node.nix
@@ -10,10 +10,37 @@ let
   enabledNodes = lib.filterAttrs (_: nodeCfg: nodeCfg.enable) cfg.nodes;
   nodesEnabled = cfg.enable || (enabledNodes != { });
   serverEnabled = cfg.enable || cfg.server.enable;
+  nodeConfigSyncScript = pkgs.writeShellApplication {
+    name = "tdarr-apply-node-db-config";
+    runtimeInputs = with pkgs; [
+      curl
+      jq
+      coreutils
+    ];
+    text = builtins.readFile ./apply-node-db-config.sh;
+  };
+  nodeCommonConfig = nodeCfg: {
+    serverURL = nodeCfg.serverURL;
+    serverIP = nodeCfg.serverIP;
+    serverPort = toString nodeCfg.serverPort;
+    nodeType = nodeCfg.type;
+    priority = nodeCfg.priority;
+    pollInterval = nodeCfg.pollInterval;
+    startPaused = nodeCfg.startPaused;
+    maxLogSizeMB = nodeCfg.maxLogSizeMB;
+    cronPluginUpdate = nodeCfg.cronPluginUpdate;
+    pathTranslators = nodeCfg.pathTranslators;
+  };
   nodeConfigFiles = lib.mapAttrs (
     nodeId: nodeCfg:
     pkgs.writeText "Tdarr_Node_Config_${nodeId}.json" (
-      builtins.toJSON { pathTranslators = nodeCfg.pathTranslators; }
+      builtins.toJSON (
+        nodeCommonConfig nodeCfg
+        // {
+          nodeName = nodeCfg.name;
+          ffprobePath = "";
+        }
+      )
     )
   ) enabledNodes;
 in
@@ -130,6 +157,9 @@ in
               description = ''
                 Path translations between server and node for cross-platform or
                 cross-mount-point file access.
+
+                These are written to the node config JSON file because tdarr does
+                not support setting `pathTranslators` via environment variables.
               '';
               example = lib.literalExpression ''
                 [
@@ -188,57 +218,118 @@ in
       "L+ ${cfg.dataDir}/nodes/${nodeId}/configs/Tdarr_Node_Config.json - - - - ${nodeConfigFiles.${nodeId}}"
     ]) (builtins.attrNames enabledNodes);
 
-    systemd.services = lib.mapAttrs' (
-      nodeId: nodeCfg:
-      lib.nameValuePair "tdarr-node-${nodeId}" {
-        description = "Tdarr Node - ${nodeCfg.name}";
-        after = [ "network.target" ] ++ lib.optionals serverEnabled [ "tdarr-server.service" ];
-        wants = lib.optionals serverEnabled [ "tdarr-server.service" ];
-        wantedBy = [ "multi-user.target" ];
-        environment = {
-          nodeName = nodeCfg.name;
-          serverURL = nodeCfg.serverURL;
-          nodeType = nodeCfg.type;
-          priority = toString nodeCfg.priority;
-          cronPluginUpdate = nodeCfg.cronPluginUpdate;
-          maxLogSizeMB = toString nodeCfg.maxLogSizeMB;
-          pollInterval = toString nodeCfg.pollInterval;
-          startPaused = lib.boolToString nodeCfg.startPaused;
-          transcodegpuWorkers = toString nodeCfg.workers.transcodeGPU;
-          transcodecpuWorkers = toString nodeCfg.workers.transcodeCPU;
-          healthcheckgpuWorkers = toString nodeCfg.workers.healthcheckGPU;
-          healthcheckcpuWorkers = toString nodeCfg.workers.healthcheckCPU;
-          rootDataPath = toString nodeCfg.dataDir;
-        };
-        serviceConfig = {
-          Type = "simple";
-          User = cfg.user;
-          Group = cfg.group;
-          ExecStart = lib.getExe nodeCfg.package;
-          Restart = "on-failure";
-          RestartSec = 5;
-          WorkingDirectory = toString nodeCfg.dataDir;
-
-          # Hardening
-          NoNewPrivileges = true;
-          PrivateTmp = true;
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          StateDirectory = lib.mkIf (lib.hasPrefix "/var/lib/" (toString nodeCfg.dataDir)) (
-            let
-              rel = lib.removePrefix "/var/lib/" (toString nodeCfg.dataDir);
-            in
-            "${rel} ${rel}/configs ${rel}/logs"
-          );
-          StateDirectoryMode = lib.mkIf (lib.hasPrefix "/var/lib/" (toString nodeCfg.dataDir)) "0750";
-          ReadWritePaths = lib.optionals (!lib.hasPrefix "/var/lib/" (toString nodeCfg.dataDir)) [
-            (toString nodeCfg.dataDir)
+    systemd.services =
+      lib.mapAttrs' (
+        nodeId: nodeCfg:
+        lib.nameValuePair "tdarr-node-${nodeId}" {
+          description = "Tdarr Node - ${nodeCfg.name}";
+          after = [ "network.target" ] ++ lib.optionals serverEnabled [ "tdarr-server.service" ];
+          wants = lib.optionals serverEnabled [ "tdarr-server.service" ];
+          wantedBy = [ "multi-user.target" ];
+          environment = {
+            nodeName = nodeCfg.name;
+            serverURL = nodeCfg.serverURL;
+            # Keep these in sync with the JSON config for the same reason they
+            # exist there: the node binary uses them for internal API calls.
+            serverIP = nodeCfg.serverIP;
+            serverPort = toString nodeCfg.serverPort;
+            nodeType = nodeCfg.type;
+            priority = toString nodeCfg.priority;
+            cronPluginUpdate = nodeCfg.cronPluginUpdate;
+            maxLogSizeMB = toString nodeCfg.maxLogSizeMB;
+            pollInterval = toString nodeCfg.pollInterval;
+            startPaused = lib.boolToString nodeCfg.startPaused;
+            transcodegpuWorkers = toString nodeCfg.workers.transcodeGPU;
+            transcodecpuWorkers = toString nodeCfg.workers.transcodeCPU;
+            healthcheckgpuWorkers = toString nodeCfg.workers.healthcheckGPU;
+            healthcheckcpuWorkers = toString nodeCfg.workers.healthcheckCPU;
+            rootDataPath = toString nodeCfg.dataDir;
+          };
+          serviceConfig = {
+            Type = "simple";
+            User = cfg.user;
+            Group = cfg.group;
+            ExecStart = lib.getExe nodeCfg.package;
+            Restart = "on-failure";
+            RestartSec = 5;
+            WorkingDirectory = toString nodeCfg.dataDir;
+
+            # Hardening
+            NoNewPrivileges = true;
+            PrivateTmp = true;
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            StateDirectory = lib.mkIf (lib.hasPrefix "/var/lib/" (toString nodeCfg.dataDir)) (
+              let
+                rel = lib.removePrefix "/var/lib/" (toString nodeCfg.dataDir);
+              in
+              "${rel} ${rel}/configs ${rel}/logs"
+            );
+            StateDirectoryMode = lib.mkIf (lib.hasPrefix "/var/lib/" (toString nodeCfg.dataDir)) "0750";
+            ReadWritePaths =
+              lib.optionals (!lib.hasPrefix "/var/lib/" (toString nodeCfg.dataDir)) [
+                (toString nodeCfg.dataDir)
+              ]
+              ++ cfg.libraryDir;
+          }
+          // lib.optionalAttrs (nodeCfg.environmentFile != null) {
+            EnvironmentFile = nodeCfg.environmentFile;
+          };
+        }
+      ) enabledNodes
+      // lib.mapAttrs' (
+        nodeId: nodeCfg:
+        lib.nameValuePair "tdarr-node-config-${nodeId}" {
+          description = "Apply Tdarr node config via API - ${nodeCfg.name}";
+
+          after = [
+            "network-online.target"
+            "tdarr-node-${nodeId}.service"
+          ]
+          ++ lib.optionals serverEnabled [
+            "tdarr-server.service"
           ];
+
+          wants = [
+            "network-online.target"
+            "tdarr-node-${nodeId}.service"
+          ]
+          ++ lib.optionals serverEnabled [
+            "tdarr-server.service"
+          ];
+
+          partOf = [ "tdarr-node-${nodeId}.service" ];
+
+          serviceConfig = {
+            Type = "oneshot";
+            User = cfg.user;
+            Group = cfg.group;
+
+            Restart = "on-failure";
+            RestartSec = 5;
+            TimeoutStartSec = 180;
+
+            ExecStart =
+              let
+                nodeUpdatesFile = pkgs.writeText "tdarr-node-updates-${nodeId}.json" (
+                  builtins.toJSON (
+                    nodeCommonConfig nodeCfg
+                    // {
+                      nodeTags = nodeCfg.type;
+                      nodePaused = nodeCfg.startPaused;
+                    }
+                  )
+                );
+              in
+              lib.escapeShellArgs [
+                (lib.getExe nodeConfigSyncScript)
+                nodeCfg.serverURL
+                nodeCfg.name
+                nodeUpdatesFile
+                "${toString nodeCfg.dataDir}/configs/Tdarr_Node_Config.json"
+              ];
+          };
         }
-        // lib.optionalAttrs (nodeCfg.environmentFile != null) {
-          EnvironmentFile = nodeCfg.environmentFile;
-        };
-      }
-    ) enabledNodes;
+      ) enabledNodes;
   };
 }
diff --git a/nixos/modules/services/misc/tdarr/tdarr.md b/nixos/modules/services/misc/tdarr/tdarr.md
index 0ba94e800003..eb878eaddc85 100644
--- a/nixos/modules/services/misc/tdarr/tdarr.md
+++ b/nixos/modules/services/misc/tdarr/tdarr.md
@@ -167,6 +167,13 @@ Path translators enable cross-mount-point file access by mapping server paths to
 }
 ```
 
+::: {.note}
+`pathTranslators` cannot be set via environment variables (a tdarr upstream
+limitation), so they are written to the node's JSON config file.  The module
+writes all node settings to this file to prevent tdarr from resetting
+`pathTranslators` to its empty default on startup.
+:::
+
 ## Networking {#module-services-tdarr-networking}
 
 ### Firewall Configuration {#module-services-tdarr-networking-firewall}
