From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/forgejo.runner: rename registration token and make optional
Date: Tue, 03 Mar 2026 20:17:20 +0000
Message-ID: <496325.patch.b890579dbccd@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325/commits/b890579dbccd07c798a3788854921e3521601e2c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/forgejo-runner.nix | 59 ++++++++++++++-----
 nixos/tests/forgejo.nix                       |  2 +-
 2 files changed, 46 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index 78c8c508f07f..e30986db310b 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -49,10 +49,6 @@ in
 {
   meta.maintainers = teams.forgejo.members;
 
-  imports = [
-    (mkRenamedOptionModule [ "services" "forgejo-runner" ] [ "services" "forgejo" "runner" ])
-  ];
-
   options.services.forgejo.runner = with types; {
     package = mkPackageOption pkgs "forgejo-runner" { };
 
@@ -78,24 +74,43 @@ in
               };
 
               url = mkOption {
-                type = str;
+                type = nullOr str;
+                default = null;
                 example = "https://forge.example.com";
                 description = ''
                   Base URL of your Forgejo instance.
+
+                  Can also be specified in `settings.servier.connections`
                 '';
               };
 
-              tokenFile = mkOption {
+              registrationTokenFile = mkOption {
                 type = nullOr (either str path);
                 default = null;
                 description = ''
                   Path to a file containing only the token that will be used to register
-                  with the the configured Forgejo instance.
+                  on start with the the configured Forgejo instance.
+
+                  **Deprecated** Replaced by `settings.server.connections`
+
+                  <https://forgejo.org/docs/latest/admin/actions/registration/>
+                '';
+              };
+
+              credentials = lib.mkOption {
+                type = attrsOf lib.types.path;
+                default = { };
+                example = {
+                  WORKER1_TOKEN = "/run/keys/worker1";
+                };
+                description = ''
+                  Environment variables with absolute paths to credentials files to load
+                  on runner startup.
                 '';
               };
 
               labels = mkOption {
-                type = listOf str;
+                type = nullOr (listOf str);
                 example = literalExpression ''
                   [
                     # provide a debian base with nodejs for actions
@@ -170,7 +185,17 @@ in
         assertion = wantsContainerRuntime -> hasDocker || hasPodman;
         message = "Label configuration on forgejo.runner instance requires either docker or podman.";
       }
-    ];
+    ]
+    ++ (lib.foldlAttrs (
+      acc: _: instance:
+      acc
+      ++ [
+        {
+          assertion = instance.registrationTokenFile != null -> instance.url != null;
+          message = "forgejo.runner.instances.${instance.name}.registrationTokenFile requires `url` to be set.";
+        }
+      ]
+    ) [ ] cfg.instances);
 
     systemd.services =
       let
@@ -208,9 +233,16 @@ in
             serviceConfig = {
               MemoryDenyWriteExecute = !wantsHost;
 
-              LoadCredential = [ "TOKEN:${instance.tokenFile}" ];
+              LoadCredential =
+                lib.optionals (instance.registrationTokenFile != null) [
+                  "REGISTRATION_TOKEN:${instance.registrationTokenFile}"
+                ]
+                ++ lib.mapAttrsToList (name: value: "${name}:${value}") instance.credentials;
 
-              ExecStartPre = [
+              SupplementaryGroups = optionals wantsDocker [ "docker" ] ++ optionals wantsPodman [ "podman" ];
+              ExecPaths = lib.optionals wantsHost [ "/var/lib/forgejo-runner/${escapedName}" ];
+
+              ExecStartPre = lib.optionals (instance.registrationTokenFile != null) [
                 (lib.getExe (
                   pkgs.writeShellApplication {
                     name = "forgejo-register-runner-${escapedName}";
@@ -230,7 +262,7 @@ in
                         ${cfg.package}/bin/forgejo-runner register \
                           --no-interactive \
                           --instance ${escapeShellArg instance.url} \
-                          --token "$(cat "$CREDENTIALS_DIRECTORY/TOKEN")" \
+                          --token "$(cat "$CREDENTIALS_DIRECTORY/REGISTRATION_TOKEN")" \
                           --name ${escapeShellArg instance.name} \
                           --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
                           --config ${configFile}
@@ -241,9 +273,8 @@ in
                   }
                 ))
               ];
+
               ExecStart = lib.mkForce "${cfg.package}/bin/forgejo-runner daemon --config ${configFile}";
-              SupplementaryGroups = optionals wantsDocker [ "docker" ] ++ optionals wantsPodman [ "podman" ];
-              ExecPaths = lib.optionals wantsHost [ "/var/lib/forgejo-runner/${escapedName}" ];
             };
           };
       in
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 99560fe3419a..85c6d5feba16 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -72,7 +72,7 @@ let
                       # type ":host" does not depend on docker/podman/lxc
                       "native:host"
                     ];
-                    tokenFile = "/var/lib/forgejo/runner_token";
+                    registrationTokenFile = "/var/lib/forgejo/runner_token";
                   };
                 };
               };
