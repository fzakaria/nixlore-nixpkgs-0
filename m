From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/limesurvey: install secrets in limesurvey-init service
Date: Sun, 22 Nov 2026 21:18:11 +0000
Message-ID: <591856.patch.6d4fa4411bfe@nixpkgs.nixlore.dev>
In-Reply-To: <591856@nixpkgs.nixlore.dev>
References: <591856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591856/commits/6d4fa4411bfed52ea831f525b726ad37f94f3858
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This runs as the correct user by default and doesn't abuse extended
permissions previously available in the phpfpm service.
---
 .../modules/services/web-apps/limesurvey.nix  | 31 +++++--------------
 1 file changed, 8 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
index 926c44894b17..247eb92463cd 100644
--- a/nixos/modules/services/web-apps/limesurvey.nix
+++ b/nixos/modules/services/web-apps/limesurvey.nix
@@ -331,6 +331,14 @@ in
         environment.DBENGINE = "${cfg.database.dbEngine}";
         environment.LIMESURVEY_CONFIG = limesurveyConfig;
         script = ''
+          install -o ${user} -g ${group} -m 0600 \
+            "$CREDENTIALS_DIRECTORY/encryption_key" \
+            "${stateDir}/credentials/encryption_key"
+
+          install -o ${user} -g ${group} -m 0600 \
+            "$CREDENTIALS_DIRECTORY/encryption_nonce" \
+            "${stateDir}/credentials/encryption_nonce"
+
           # update or install the database as required
           ${lib.getExe php} ${cfg.package}/share/limesurvey/application/commands/console.php updatedb || \
           ${lib.getExe php} ${cfg.package}/share/limesurvey/application/commands/console.php install admin password admin admin@example.com verbose
@@ -390,29 +398,6 @@ in
         };
       };
 
-      systemd.services.phpfpm-limesurvey.serviceConfig = {
-        ExecStartPre = pkgs.writeShellScript "limesurvey-phpfpm-exec-pre" ''
-          cp -f "''${CREDENTIALS_DIRECTORY}"/encryption_key "${stateDir}/credentials/encryption_key"
-          chown ${user}:${group} "${stateDir}/credentials/encryption_key"
-          cp -f "''${CREDENTIALS_DIRECTORY}"/encryption_nonce "${stateDir}/credentials/encryption_nonce"
-          chown ${user}:${group} "${stateDir}/credentials/encryption_nonce"
-        '';
-        LoadCredential = [
-          "encryption_key:${
-            if cfg.encryptionKeyFile != null then
-              cfg.encryptionKeyFile
-            else
-              pkgs.writeText "key" cfg.encryptionKey
-          }"
-          "encryption_nonce:${
-            if cfg.encryptionNonceFile != null then
-              cfg.encryptionNonceFile
-            else
-              pkgs.writeText "nonce" cfg.encryptionKey
-          }"
-        ];
-      };
-
       services.phpfpm.pools.limesurvey = {
         inherit user group;
         phpPackage = php;
