From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bulwark: avoid IFD in plugin registry
Date: Tue, 08 Sep 2026 17:00:52 +0000
Message-ID: <561326.patch.be8f5e75645b@nixpkgs.nixlore.dev>
In-Reply-To: <561326@nixpkgs.nixlore.dev>
References: <561326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561326/commits/be8f5e75645bf3520e9992fa8c797a8aba44980f
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate plugin metadata and bundle hashes during the build so restricted evaluators do not need to realize plugin packages. This also pins browser-side integrity checks to the exact JavaScript served by Bulwark.
---
 nixos/modules/services/web-apps/bulwark.nix | 49 ++++++++++++++++-----
 nixos/tests/bulwark.nix                     | 28 ++++++++++++
 2 files changed, 66 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index f0910d24fa43..82c1343b13c2 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -17,7 +17,6 @@ let
     nameValuePair
     optionalAttrs
     recursiveUpdate
-    trivial
     ;
 
   inherit (lib.types)
@@ -45,6 +44,43 @@ let
       name: value: lib.nameValuePair (lib.strings.toCamelCase "${parent}_${name}") value
     ) cfg.settings."${parent}";
 
+  pluginRegistry =
+    pkgs.runCommand "bulwark-plugin-registry.json"
+      {
+        nativeBuildInputs = [
+          pkgs.coreutils
+          pkgs.jq
+        ];
+      }
+      ''
+        ${lib.concatStringsSep "\n" (
+          lib.imap0 (index: plugin: ''
+            manifest=${lib.escapeShellArg "${plugin.package}/manifest.json"}
+            bundle=${lib.escapeShellArg "${plugin.package}/index.js"}
+            pluginId=${lib.escapeShellArg plugin.package.pluginName}
+
+            if ! jq --exit-status --arg pluginId "$pluginId" '.id == $pluginId' "$manifest" >/dev/null; then
+              echo "Bulwark plugin manifest ID does not match package pluginName: $pluginId" >&2
+              exit 1
+            fi
+
+            bundleHash=$(sha256sum "$bundle" | cut -d ' ' -f 1)
+            jq \
+              --arg bundleHash "$bundleHash" \
+              --argjson forceEnabled ${lib.escapeShellArg (builtins.toJSON plugin.forceEnabled)} \
+              '. + { enabled: true, forceEnabled: $forceEnabled, bundleHash: $bundleHash }' \
+              "$manifest" \
+              > "$TMPDIR/${toString index}.json"
+          '') cfg.plugins
+        )}
+        manifests=(
+          ${lib.concatStringsSep "\n" (
+            lib.imap0 (index: _: ''"$TMPDIR/${toString index}.json"'') cfg.plugins
+          )}
+        )
+        jq --slurp '{ plugins: . }' "''${manifests[@]}" > "$out"
+      '';
+
   brandingModule = {
     appName = mkOption {
       type = str;
@@ -742,16 +778,7 @@ in
                     [
                       {
                         name = "registry.json";
-                        path = format.generate "registry.json" {
-                          plugins = map (
-                            plugin:
-                            (trivial.importJSON "${plugin.package.outPath}/manifest.json")
-                            // {
-                              enabled = true;
-                              forceEnabled = plugin.forceEnabled;
-                            }
-                          ) cfg.plugins;
-                        };
+                        path = pluginRegistry;
                       }
                     ]
                     ++ (map (plugin: {
diff --git a/nixos/tests/bulwark.nix b/nixos/tests/bulwark.nix
index e78fa3203d04..4d995212482a 100644
--- a/nixos/tests/bulwark.nix
+++ b/nixos/tests/bulwark.nix
@@ -11,6 +11,13 @@
     services.bulwark = {
       enable = true;
       settings.allowCustomJmapEndpoint = true;
+      plugins = with pkgs.bulwark-plugins; [
+        {
+          package = calendar-agenda;
+          forceEnabled = true;
+        }
+        { package = spam-score; }
+      ];
     };
   };
 
@@ -23,6 +30,27 @@
     status = machine.succeed("curl -f http://localhost:3000/api/health")
     assert json.loads(status)["status"] == "healthy", "The fetched config does not match"
 
+    environment = machine.succeed("systemctl show bulwark --property=Environment --value")
+    config_dir = next(
+        value.split("=", 1)[1]
+        for value in environment.split()
+        if value.startswith("ADMIN_CONFIG_DIR=")
+    )
+    registry = json.loads(machine.succeed(f"cat {config_dir}/plugins/registry.json"))
+    plugins = {plugin["id"]: plugin for plugin in registry["plugins"]}
+    assert set(plugins) == {"calendar-agenda", "spam-score"}
+    assert plugins["calendar-agenda"]["enabled"] is True
+    assert plugins["calendar-agenda"]["forceEnabled"] is True
+    assert plugins["spam-score"]["enabled"] is True
+    assert plugins["spam-score"]["forceEnabled"] is False
+
+    for plugin_id, plugin in plugins.items():
+        expected_hash = machine.succeed(
+            f"sha256sum {config_dir}/plugins/{plugin_id}.js"
+        ).split()[0]
+        assert plugin["bundleHash"] == expected_hash
+        assert len(plugin["bundleHash"]) == 64
+
     machine.wait_until_succeeds("journalctl -u bulwark | grep -q 'scheduler not started'")
     machine.fail("journalctl -u bulwark | grep -q 'init skipped'")
   '';
