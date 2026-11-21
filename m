From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/davis: use lib.mkDefault for default settings
Date: Sat, 21 Nov 2026 02:50:44 +0000
Message-ID: <591132.patch.dd0c369ce882@nixpkgs.nixlore.dev>
In-Reply-To: <591132@nixpkgs.nixlore.dev>
References: <591132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591132/commits/dd0c369ce88263fc1a207f112746587e068c9364
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without lib.mkDefault in the module, users would have to use lib.mkForce
if their settings do not agree with the default ones.
---
 nixos/modules/services/web-apps/davis.nix | 26 +++++++++++------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 498f5383b3eb..11881cd4195d 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -315,19 +315,19 @@ in
         }
       ];
       services.davis.config = {
-        APP_ENV = "prod";
-        APP_CACHE_DIR = "${cfg.dataDir}/var/cache";
-        APP_LOG_DIR = "${cfg.dataDir}/var/log";
-        LOG_FILE_PATH = "%kernel.logs_dir%/%kernel.environment%.log";
-        DATABASE_DRIVER = db.driver;
-        INVITE_FROM_ADDRESS = mail.inviteFromAddress;
-        APP_SECRET._secret = cfg.appSecretFile;
-        ADMIN_LOGIN = cfg.adminLogin;
-        ADMIN_PASSWORD._secret = cfg.adminPasswordFile;
-        APP_TIMEZONE = config.time.timeZone;
-        WEBDAV_ENABLED = false;
-        CALDAV_ENABLED = true;
-        CARDDAV_ENABLED = true;
+        APP_ENV = lib.mkDefault "prod";
+        APP_CACHE_DIR = lib.mkDefault "${cfg.dataDir}/var/cache";
+        APP_LOG_DIR = lib.mkDefault "${cfg.dataDir}/var/log";
+        LOG_FILE_PATH = lib.mkDefault "%kernel.logs_dir%/%kernel.environment%.log";
+        DATABASE_DRIVER = lib.mkDefault db.driver;
+        INVITE_FROM_ADDRESS = lib.mkDefault mail.inviteFromAddress;
+        APP_SECRET._secret = lib.mkDefault cfg.appSecretFile;
+        ADMIN_LOGIN = lib.mkDefault cfg.adminLogin;
+        ADMIN_PASSWORD._secret = lib.mkDefault cfg.adminPasswordFile;
+        APP_TIMEZONE = lib.mkDefault config.time.timeZone;
+        WEBDAV_ENABLED = lib.mkDefault false;
+        CALDAV_ENABLED = lib.mkDefault true;
+        CARDDAV_ENABLED = lib.mkDefault true;
       }
       // (
         if mail.dsn != null then
