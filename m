From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/n8n: move N8N_CUSTOM_EXTENSIONS to options
Date: Fri, 30 Jan 2026 10:32:50 +0000
Message-ID: <485285.patch.2932faabc287@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285/commits/2932faabc2878cdff824eee4297039a1c5acba9c
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/n8n.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
index 8fdd4ccba0e1..d99541d28825 100644
--- a/nixos/modules/services/misc/n8n.nix
+++ b/nixos/modules/services/misc/n8n.nix
@@ -133,6 +133,14 @@ in
               When enabled, n8n sends notifications of new versions and security updates.
             '';
           };
+          N8N_CUSTOM_EXTENSIONS = lib.mkOption {
+            internal = true;
+            type = with lib.types; nullOr path;
+            default = if cfg.customNodes != [ ] then toString customNodesDir else null;
+            description = ''
+              Specify the path to directories containing your custom nodes.
+            '';
+          };
         };
       };
       default = { };
@@ -149,15 +157,12 @@ in
         // {
           HOME = cfg.environment.N8N_USER_FOLDER;
         }
-        // lib.optionalAttrs (cfg.customNodes != [ ]) {
-          N8N_CUSTOM_EXTENSIONS = toString customNodesDir;
-        }
         // n8nEnv.fileBasedTransformed;
       serviceConfig = {
         Type = "simple";
         ExecStart = lib.getExe cfg.package;
         Restart = "on-failure";
-        StateDirectory = "n8n";
+        StateDirectory = baseNameOf cfg.environment.N8N_USER_FOLDER;
 
         LoadCredential = lib.mapAttrsToList (
           varName: secretPath: "${envVarToCredName varName}:${secretPath}"
