From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/recyclarr: use 'LoadCredential'
Date: Mon, 10 Nov 2025 10:34:57 +0000
Message-ID: <460309.patch.07e2e06aeb20@nixpkgs.nixlore.dev>
In-Reply-To: <460309@nixpkgs.nixlore.dev>
References: <460309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460309/commits/07e2e06aeb207782971df3c2064727960f74e1fc
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/recyclarr.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index ee3685e8a42c..4570e5fc9f3a 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -11,6 +11,9 @@ let
   format = pkgs.formats.yaml { };
   stateDir = "/var/lib/recyclarr";
   configPath = "${stateDir}/config.json";
+  secretsReplacement = utils.genJqSecretsReplacement {
+    loadCredential = true;
+  } cfg.configuration configPath;
 in
 {
   options.services.recyclarr = {
@@ -47,14 +50,7 @@ in
         For detailed configuration options and examples, see the
         [official configuration reference](https://recyclarr.dev/wiki/yaml/config-reference/).
 
-        The configuration is processed using [utils.genJqSecretsReplacementSnippet](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L232-L331) to handle secret substitution.
-
-        To avoid permission issues, secrets should be provided via systemd's credential mechanism:
-
-        ```nix
-        systemd.services.recyclarr.serviceConfig.LoadCredential = [
-          "radarr-api_key:''${config.sops.secrets.radarr-api_key.path}"
-        ];
+        The configuration is processed using [utils.genJqSecretsReplacement](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L232-L331) to handle secret substitution.
         ```
       '';
     };
@@ -103,7 +99,7 @@ in
       description = "Recyclarr Service";
 
       # YAML is a JSON super-set
-      preStart = utils.genJqSecretsReplacementSnippet cfg.configuration configPath;
+      preStart = secretsReplacement.script;
 
       serviceConfig = {
         Type = "oneshot";
@@ -111,6 +107,7 @@ in
         Group = cfg.group;
         StateDirectory = "recyclarr";
         ExecStart = "${lib.getExe cfg.package} ${cfg.command} --app-data ${stateDir} --config ${configPath}";
+        LoadCredential = secretsReplacement.credentials;
 
         ProtectSystem = "strict";
         ProtectHome = true;
