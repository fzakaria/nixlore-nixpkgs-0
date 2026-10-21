From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/zammad: add gnupg to service path
Date: Wed, 21 Oct 2026 09:55:27 +0000
Message-ID: <576760.patch.67fa5c6ee989@nixpkgs.nixlore.dev>
In-Reply-To: <576760@nixpkgs.nixlore.dev>
References: <576760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576760/commits/67fa5c6ee98994a173d62082d14117aaf61b8271
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PGP integration needs gpg in all Zammad services. Mail signing,
encryption and decryption happen in the background worker, and without
gpg there Zammad silently treats PGP as inactive, sending mails meant
to be encrypted in plaintext.

Closes #478032

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/development/zammad.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 256850056eb7..f404d5e532cf 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -26,6 +26,8 @@ let
     RAILS_LOG_TO_STDOUT = "true";
     REDIS_URL = "redis://${cfg.redis.host}:${toString cfg.redis.port}";
   };
+  # required for the PGP integration
+  path = [ pkgs.gnupg ];
   databaseConfig = settingsFormat.generate "database.yml" cfg.database.settings;
   package = cfg.package.override {
     dataDir = cfg.dataDir;
@@ -335,7 +337,7 @@ in
     };
 
     systemd.services.zammad-web = {
-      inherit environment;
+      inherit environment path;
       serviceConfig = serviceConfig // {
         # loading all the gems takes time
         TimeoutStartSec = 1200;
@@ -414,7 +416,7 @@ in
     ];
 
     systemd.services.zammad-websocket = {
-      inherit environment;
+      inherit environment path;
       after = [ "zammad-web.service" ];
       requires = [ "zammad-web.service" ];
       description = "Zammad websocket";
@@ -425,7 +427,7 @@ in
     };
 
     systemd.services.zammad-worker = {
-      inherit environment;
+      inherit environment path;
       after = [ "zammad-web.service" ];
       requires = [ "zammad-web.service" ];
       description = "Zammad background worker";
