From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/outline: load generated secrets via LoadCredential
Date: Wed, 28 Oct 2026 11:53:26 +0000
Message-ID: <580020.patch.9bb1f0eb4894@nixpkgs.nixlore.dev>
In-Reply-To: <580020@nixpkgs.nixlore.dev>
References: <580020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580020/commits/9bb1f0eb489448a1500412a090fa97257a2635d2
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change moves the generation into two new units that only execute if
the secret file is missing. The main unit then accesses these secrets
via systemd credential mechanisem. This remove the need for specific
ownership and permission of those secrets.
---
 nixos/modules/services/web-apps/outline.nix | 61 +++++++++++++++------
 nixos/tests/outline.nix                     |  4 +-
 2 files changed, 47 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
index bb0ab5f2751c..48b1ba921084 100644
--- a/nixos/modules/services/web-apps/outline.nix
+++ b/nixos/modules/services/web-apps/outline.nix
@@ -643,8 +643,6 @@ in
     };
 
     systemd.tmpfiles.rules = [
-      "f ${cfg.secretKeyFile} 0600 ${cfg.user} ${cfg.group} -"
-      "f ${cfg.utilsSecretFile} 0600 ${cfg.user} ${cfg.group} -"
       (
         if (cfg.storage.storageType == "s3") then
           "f ${cfg.storage.secretKeyFile} 0600 ${cfg.user} ${cfg.group} -"
@@ -670,6 +668,36 @@ in
       port = 0; # Disable the TCP listener
     };
 
+    systemd.slices.system-outline = {
+      description = "Outline wiki and knowledge base System Slice";
+    };
+
+    systemd.services.outline-generate-secret-key = {
+      description = "Outline secret key generator";
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        Slice = "system-outline.slice";
+      };
+      unitConfig.ConditionPathExists = "!${cfg.secretKeyFile}";
+      script = ''
+        head -c64 <(tr -dc '[:xdigit:]' < /dev/urandom) > ${lib.escapeShellArg cfg.secretKeyFile}
+      '';
+    };
+
+    systemd.services.outline-generate-utils-secret = {
+      description = "Outline utils secret generator";
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        Slice = "system-outline.slice";
+      };
+      unitConfig.ConditionPathExists = "!${cfg.secretKeyFile}";
+      script = ''
+        head -c64 <(tr -dc '[:xdigit:]' < /dev/urandom) > ${lib.escapeShellArg cfg.utilsSecretFile}
+      '';
+    };
+
     systemd.services.outline =
       let
         localRedisUrl = "redis+unix:///run/redis-outline/redis.sock";
@@ -680,15 +708,18 @@ in
         wantedBy = [ "multi-user.target" ];
         after = [
           "network.target"
+          "outline-generate-secret-key.service"
+          "outline-generate-utils-secret.service"
         ]
         ++ lib.optional (cfg.databaseUrl == "local") "postgresql.target"
         ++ lib.optional (cfg.redisUrl == "local") "redis-outline.service";
+        wants = [
+          "outline-generate-secret-key.service"
+          "outline-generate-utils-secret.service"
+        ];
         requires =
           lib.optional (cfg.databaseUrl == "local") "postgresql.target"
           ++ lib.optional (cfg.redisUrl == "local") "redis-outline.service";
-        path = [
-          pkgs.openssl # Required by the preStart script
-        ];
 
         environment = lib.mkMerge [
           {
@@ -777,20 +808,10 @@ in
           })
         ];
 
-        preStart = ''
-          if [ ! -s ${lib.escapeShellArg cfg.secretKeyFile} ]; then
-            openssl rand -hex 32 > ${lib.escapeShellArg cfg.secretKeyFile}
-          fi
-          if [ ! -s ${lib.escapeShellArg cfg.utilsSecretFile} ]; then
-            openssl rand -hex 32 > ${lib.escapeShellArg cfg.utilsSecretFile}
-          fi
-
-        '';
-
         script = ''
-          SECRET_KEY="$(head -n1 ${lib.escapeShellArg cfg.secretKeyFile})"
+          SECRET_KEY="$(head -n1 "$CREDENTIALS_DIRECTORY/secretKey")"
           export SECRET_KEY
-          UTILS_SECRET="$(head -n1 ${lib.escapeShellArg cfg.utilsSecretFile})"
+          UTILS_SECRET="$(head -n1 "$CREDENTIALS_DIRECTORY/utilsSecret")"
           export UTILS_SECRET
           ${lib.optionalString (cfg.storage.storageType == "s3") ''
             AWS_SECRET_ACCESS_KEY="$(head -n1 ${lib.escapeShellArg cfg.storage.secretKeyFile})"
@@ -861,6 +882,12 @@ in
           ProtectSystem = "strict";
           PrivateTmp = true;
           UMask = "0007";
+          Slice = "system-outline.slice";
+
+          LoadCredential = [
+            "secretKey:${cfg.secretKeyFile}"
+            "utilsSecret:${cfg.utilsSecretFile}"
+          ];
 
           StateDirectory = "outline";
           StateDirectoryMode = "0750";
diff --git a/nixos/tests/outline.nix b/nixos/tests/outline.nix
index 0956d2607f7b..e077cc74193a 100644
--- a/nixos/tests/outline.nix
+++ b/nixos/tests/outline.nix
@@ -7,7 +7,7 @@
     xanderio
   ];
 
-  containers.outline = {
+  nodes.outline = {
     services.outline = {
       enable = true;
       forceHttps = false;
@@ -18,6 +18,8 @@
   };
 
   testScript = ''
+    outline.wait_for_unit("outline-generate-secret-key.service")
+    outline.wait_for_unit("outline-generate-utils-secret.service")
     outline.wait_for_unit("outline.service")
     outline.wait_for_open_port(3000)
     outline.succeed("curl --fail http://localhost:3000/")
