From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/szurubooru: load secrets with systemd credentials
Date: Tue, 22 Jul 2025 17:56:45 +0000
Message-ID: <427525.patch.022deffd197b@nixpkgs.nixlore.dev>
In-Reply-To: <427525@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525/commits/022deffd197b25be224718695475a9ad5d3d8924
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/szurubooru.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
index 90d4bf1a74ee..e688690d3c0f 100644
--- a/nixos/modules/services/web-apps/szurubooru.nix
+++ b/nixos/modules/services/web-apps/szurubooru.nix
@@ -299,10 +299,10 @@ in
           ]);
 
         script = ''
-          export SZURUBOORU_SECRET="$(<${cfg.server.settings.secretFile})"
-          export SZURUBOORU_DATABASE_PASSWORD="$(<${cfg.database.passwordFile})"
+          export SZURUBOORU_SECRET="$(<$CREDENTIALS_DIRECTORY/secret)"
+          export SZURUBOORU_DATABASE_PASSWORD="$(<$CREDENTIALS_DIRECTORY/database)"
           ${lib.optionalString (cfg.server.settings.smtp.passFile != null) ''
-            export SZURUBOORU_SMTP_PASS=$(<${cfg.server.settings.smtp.passFile})
+            export SZURUBOORU_SMTP_PASS=$(<$CREDENTIALS_DIRECTORY/smtp)
           ''}
           install -m0640 ${cfg.server.package.src}/config.yaml.dist ${cfg.dataDir}/config.yaml.dist
           envsubst -i ${configFile} -o ${cfg.dataDir}/config.yaml
@@ -312,6 +312,15 @@ in
         '';
 
         serviceConfig = {
+          LoadCredential =
+            [
+              "secret:${cfg.server.settings.secretFile}"
+              "database:${cfg.database.passwordFile}"
+            ]
+            ++ (lib.optionals (cfg.server.settings.smtp.passFile != null) [
+              "smtp:${cfg.server.settings.smtp.passFile}"
+            ]);
+
           User = cfg.user;
           Group = cfg.group;
 
