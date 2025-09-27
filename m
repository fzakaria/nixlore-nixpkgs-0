From: "Moinak Bhattacharyya" <moinakb001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-asssistant: Add extraConfig option to add arbitrary string to configuration.yaml
Date: Sat, 27 Sep 2025 02:26:10 +0000
Message-ID: <446513.patch.a5fad0351859@nixpkgs.nixlore.dev>
In-Reply-To: <446513@nixpkgs.nixlore.dev>
References: <446513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446513/commits/a5fad035185929755fbf21838504286f019c2519
X-GitHub-Login: moinakb001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/home-automation/home-assistant.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index dc1900f52c1e..15541c4b9224 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -72,7 +72,14 @@ let
   filteredConfig = converge (filterAttrsRecursive (_: v: !elem v [ null ])) (
     recursiveUpdate customLovelaceModulesResources (cfg.config or { })
   );
-  configFile = renderYAMLFile "configuration.yaml" filteredConfig;
+  configFileInitial = builtins.readFile (renderYAMLFile "configurationInitial.yaml" filteredConfig);
+  configFile = pkgs.writeText "configuration.yaml" (
+    builtins.concatStringsSep "\n" [
+      configFileInitial
+      (if cfg.extraConfig != null then cfg.extraConfig else "")
+      ""
+    ]
+  );
 
   lovelaceConfigFile =
     if cfg.lovelaceConfig != null then
@@ -478,6 +485,14 @@ in
       '';
     };
 
+    extraConfig = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Extra configuration to add to {file}`configuration.yaml`.
+      '';
+    };
+
     configWritable = mkOption {
       default = false;
       type = types.bool;
