From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] nixos/portmaster: merge settings per flattened key
Date: Mon, 19 Oct 2026 13:09:40 +0000
Message-ID: <575990.patch.42190d2e9c1e@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/42190d2e9c1e2adeb0a7d916b14e6c19998efa15
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module merged its inputs as nested JSON trees and always added the
flat keys "core/devMode" and "core/apiKeys". Portmaster flattens nested
objects into "a/b" keys when it loads config.json, iterating a Go map in
random order. So when an input spelled one of these settings nested,
e.g. a settingsFile copied from Portmaster's own config.json, the value
in use could change from one start to the next: the profile sync failed
on some starts and a nested core.devMode was often ignored.

Flatten every input before merging, so that later inputs win per
setting, and also respect a nested core.devMode in settings.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 .../services/networking/portmaster.nix        | 25 ++++++++++++++-----
 nixos/tests/portmaster.nix                    | 23 ++++++++++++++---
 2 files changed, 39 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
index d69d1eb0d977..757d52513da2 100644
--- a/nixos/modules/services/networking/portmaster.nix
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -263,9 +263,11 @@ let
   shouldGenerateManagedConfig = configSettings != { } || hasExternalConfigInputs || profilesEnabled;
 
   managedConfigSettings =
-    optionalAttrs (shouldGenerateManagedConfig && !builtins.hasAttr "core/devMode" cfg.settings) {
-      "core/devMode" = cfg.settings.devmode;
-    }
+    optionalAttrs
+      (shouldGenerateManagedConfig && !(cfg.settings ? "core/devMode" || cfg.settings ? core.devMode))
+      {
+        "core/devMode" = cfg.settings.devmode;
+      }
     // configSettings;
   generatedManagedConfigFile = settingsFormat.generate "portmaster-config.json" managedConfigSettings;
   managedConfigMergeInputs =
@@ -450,7 +452,16 @@ let
     ''}
 
     ${getExe pkgs.jq} "''${jq_merge_args[@]}" '
-      reduce .[] as $item ({}; . * $item)
+      # Portmaster flattens nested objects into "a/b" keys in random order when
+      # loading, so merge per flattened key to get a deterministic result.
+      def flatten_config($prefix):
+        reduce to_entries[] as $entry ({};
+          if ($entry.value | type) == "object" then
+            . + ($entry.value | flatten_config($prefix + $entry.key + "/"))
+          else
+            . + { ($prefix + $entry.key): $entry.value }
+          end);
+      map(flatten_config("")) | add
       ${lib.optionalString profilesEnabled ''
           | if has("core/apiKeys") and (."core/apiKeys" | type != "array") then
               error("core/apiKeys must be an array")
@@ -503,8 +514,10 @@ in
         Global Portmaster settings for runtime {file}`config.json`.
         Per-application profiles are managed by {option}`profiles`.
 
-        Merge order is recursive and later inputs win: this option,
-        {option}`settingsFile`, then {option}`secretsFile`.
+        Inputs are merged per Portmaster setting key and later inputs win:
+        this option, {option}`settingsFile`, then {option}`secretsFile`.
+        Nested objects are flattened first, so `core.devMode` and
+        `"core/devMode"` refer to the same setting.
 
         When declarative configuration is active, the module owns runtime
         {file}`config.json`; global changes made only through the UI are not
diff --git a/nixos/tests/portmaster.nix b/nixos/tests/portmaster.nix
index a4338587a64a..9a45ed5e025f 100644
--- a/nixos/tests/portmaster.nix
+++ b/nixos/tests/portmaster.nix
@@ -203,6 +203,13 @@ in
         secretsFile = lib.mkForce null;
         profiles = lib.mkForce { };
       };
+
+      nestedDevMode.configuration.services.portmaster = {
+        settings = lib.mkForce { core.devMode = true; };
+        settingsFile = lib.mkForce null;
+        secretsFile = lib.mkForce null;
+        profiles = lib.mkForce { };
+      };
     };
 
     systemd.services.portmaster-test-inputs = {
@@ -216,6 +223,9 @@ in
       script = ''
         cat > /run/portmaster-settings.json <<'EOF'
         {
+          "core": {
+            "apiKeys": [ "0123456789abcdef?read=user&write=user" ]
+          },
           "core/log/level": "error",
           "nested": {
             "fromFile": true,
@@ -244,6 +254,7 @@ in
       rejected = "${nodes.machine.system.build.toplevel}/specialisation/rejected";
       unmanaged = "${nodes.machine.system.build.toplevel}/specialisation/unmanaged";
       development = "${nodes.machine.system.build.toplevel}/specialisation/development";
+      nestedDevMode = "${nodes.machine.system.build.toplevel}/specialisation/nestedDevMode";
     in
     ''
       machine.wait_for_unit("portmaster.service")
@@ -263,9 +274,11 @@ in
       machine.succeed("jq -e '.\"core/devMode\" == false' ${stateDir}/config.json")
       machine.succeed("jq -e 'has(\"devmode\") | not' ${stateDir}/config.json")
       machine.succeed("jq -e '.\"core/log/level\" == \"error\"' ${stateDir}/config.json")
-      machine.succeed("jq -e '.nested.fromSettings == true' ${stateDir}/config.json")
-      machine.succeed("jq -e '.nested.fromFile == true' ${stateDir}/config.json")
-      machine.succeed("jq -e '.nested.shared == \"secrets-file\"' ${stateDir}/config.json")
+      machine.succeed("jq -e '.\"nested/fromSettings\" == true' ${stateDir}/config.json")
+      machine.succeed("jq -e '.\"nested/fromFile\" == true' ${stateDir}/config.json")
+      machine.succeed("jq -e '.\"nested/shared\" == \"secrets-file\"' ${stateDir}/config.json")
+      machine.succeed("jq -e 'has(\"core\") or has(\"nested\") | not' ${stateDir}/config.json")
+      machine.succeed("jq -e '.\"core/apiKeys\" | index(\"0123456789abcdef?read=user&write=user\")' ${stateDir}/config.json")
       machine.succeed("jq -e '.\"secret/value\" == \"kept-out-of-store\"' ${stateDir}/config.json")
       machine.succeed("test -f ${stateDir}/.config.json.nix-managed")
       machine.succeed("test \"$(stat -c %a ${stateDir}/.config.json.nix-managed)\" = 600")
@@ -312,5 +325,9 @@ in
       machine.succeed("${development}/bin/switch-to-configuration test >&2")
       machine.wait_for_unit("portmaster.service")
       machine.succeed("systemctl cat portmaster.service | grep -F -- '--devmode'")
+
+      machine.succeed("${nestedDevMode}/bin/switch-to-configuration test >&2")
+      machine.wait_for_unit("portmaster.service")
+      machine.succeed("jq -e '. == {\"core/devMode\": true}' ${stateDir}/config.json")
     '';
 }
