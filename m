From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/uptimed: use `DynamicUser`, deprecate dedicated uid
Date: Sat, 06 Sep 2025 11:34:31 +0000
Message-ID: <440650.patch.65183f33a0ce@nixpkgs.nixlore.dev>
In-Reply-To: <440650@nixpkgs.nixlore.dev>
References: <440650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440650/commits/65183f33a0ce9bf5328fa50ac37bdbb854f99dac
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                | 2 +-
 nixos/modules/services/system/uptimed.nix | 9 +--------
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index f96d90941323..8ab3a36310c9 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -224,7 +224,7 @@ in
       zabbix = 180;
       #redis = 181; removed 2018-01-03
       #unifi = 183; dynamically allocated as of 2021-09-17
-      uptimed = 184;
+      #uptimed = 184; dynamically allocated as of 2025-09-05
       #zope2 = 185; # dynamically allocated as of 2021-09-18
       #ripple-data-api = 186; dynamically allocated as of 2021-09-17
       mediatomb = 187;
diff --git a/nixos/modules/services/system/uptimed.nix b/nixos/modules/services/system/uptimed.nix
index 918e8e51ca79..1eda6da84335 100644
--- a/nixos/modules/services/system/uptimed.nix
+++ b/nixos/modules/services/system/uptimed.nix
@@ -26,14 +26,6 @@ in
 
     environment.systemPackages = [ pkgs.uptimed ];
 
-    users.users.uptimed = {
-      description = "Uptimed daemon user";
-      home = stateDir;
-      uid = config.ids.uids.uptimed;
-      group = "uptimed";
-    };
-    users.groups.uptimed = { };
-
     systemd.services.uptimed = {
       unitConfig.Documentation = "man:uptimed(8) man:uprecords(1)";
       description = "uptimed service";
@@ -43,6 +35,7 @@ in
         Type = "notify";
         Restart = "on-failure";
         User = "uptimed";
+        DynamicUser = true;
         Nice = 19;
         IOSchedulingClass = "idle";
         PrivateTmp = "yes";
