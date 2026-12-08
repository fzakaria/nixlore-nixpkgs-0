From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/recyclarr: support Recyclarr 9
Date: Tue, 08 Dec 2026 13:04:50 +0000
Message-ID: <599235.patch.9dbdbca60ea2@nixpkgs.nixlore.dev>
In-Reply-To: <599235@nixpkgs.nixlore.dev>
References: <599235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599235/commits/9dbdbca60ea265900ac1614b96939e245de9401c
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/recyclarr.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index 8ee6f3d53546..b068cad76d00 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -10,7 +10,8 @@ let
   cfg = config.services.recyclarr;
   format = pkgs.formats.yaml { };
   stateDir = "/var/lib/recyclarr";
-  configPath = "${stateDir}/config.yml";
+  configsDir = "${stateDir}/configs";
+  configPath = "${configsDir}/recyclarr.yml";
   secretsReplacement = utils.genJqSecretsReplacement {
     loadCredential = true;
   } cfg.configuration configPath;
@@ -82,6 +83,17 @@ in
 
   config = lib.mkIf cfg.enable {
 
+    assertions = [
+      {
+        assertion = lib.versionAtLeast (lib.getVersion cfg.package) "9";
+        message = ''
+          services.recyclarr supports Recyclarr 9 and later: version 9 removed the
+          `--config` option and moved configuration files into a `configs` directory.
+          Remove or update the `services.recyclarr.package` override.
+        '';
+      }
+    ];
+
     users.users = lib.mkIf (cfg.user == "recyclarr") {
       recyclarr = {
         isSystemUser = true;
@@ -98,7 +110,11 @@ in
     systemd.services.recyclarr = {
       description = "Recyclarr Service";
 
-      preStart = secretsReplacement.script;
+      preStart = ''
+        mkdir -p ${configsDir}
+
+        ${secretsReplacement.script}
+      '';
 
       serviceConfig = {
         Type = "oneshot";
@@ -109,7 +125,7 @@ in
           "RECYCLARR_CONFIG_DIR=${stateDir}"
           "RECYCLARR_DATA_DIR=${stateDir}"
         ];
-        ExecStart = "${lib.getExe cfg.package} ${cfg.command} --config ${configPath}";
+        ExecStart = "${lib.getExe cfg.package} ${cfg.command}";
         LoadCredential = secretsReplacement.credentials;
 
         ProtectSystem = "strict";
