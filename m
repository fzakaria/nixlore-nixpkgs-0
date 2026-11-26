From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix UMask for systemd units
Date: Thu, 26 Nov 2026 11:15:46 +0000
Message-ID: <593572.patch.3ce88787d91c@nixpkgs.nixlore.dev>
In-Reply-To: <593572@nixpkgs.nixlore.dev>
References: <593572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593572/commits/3ce88787d91c2642818a2a44cbf3ba93fc995544
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/acme/default.md                        | 2 +-
 nixos/modules/services/admin/pgadmin.nix                      | 2 +-
 nixos/modules/services/audio/gmediarender.nix                 | 2 +-
 nixos/modules/services/backup/restic-rest-server.nix          | 2 +-
 .../services/continuous-integration/jenkins/default.nix       | 2 +-
 nixos/modules/services/games/terraria.nix                     | 2 +-
 nixos/modules/services/matrix/mautrix-meta.nix                | 4 ++--
 nixos/modules/services/matrix/mautrix-signal.nix              | 2 +-
 nixos/modules/services/matrix/mautrix-whatsapp.nix            | 2 +-
 nixos/modules/services/misc/gotenberg.nix                     | 2 +-
 nixos/modules/services/misc/redmine.nix                       | 2 +-
 nixos/modules/services/monitoring/beszel-agent.nix            | 2 +-
 nixos/modules/services/monitoring/beszel-hub.nix              | 2 +-
 nixos/modules/services/monitoring/grafana-image-renderer.nix  | 2 +-
 nixos/modules/services/monitoring/kener.nix                   | 2 +-
 nixos/modules/services/monitoring/uptime-kuma.nix             | 2 +-
 nixos/modules/services/networking/murmur.nix                  | 2 +-
 nixos/modules/services/networking/umurmur.nix                 | 2 +-
 nixos/modules/services/security/reaction.nix                  | 2 +-
 nixos/modules/services/system/nohang.nix                      | 2 +-
 nixos/modules/services/web-apps/agorakit.nix                  | 2 +-
 nixos/modules/services/web-apps/davis.nix                     | 2 +-
 nixos/modules/services/web-apps/gerrit.nix                    | 2 +-
 nixos/modules/services/web-apps/goupile.nix                   | 2 +-
 nixos/modules/services/web-apps/monica.nix                    | 2 +-
 pkgs/by-name/au/autopush-rs/service-autoconnect.nix           | 2 +-
 pkgs/by-name/au/autopush-rs/service-autoendpoint.nix          | 2 +-
 27 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/security/acme/default.md b/nixos/modules/security/acme/default.md
index cc5967f84fe9..f33f85964ac2 100644
--- a/nixos/modules/security/acme/default.md
+++ b/nixos/modules/security/acme/default.md
@@ -223,7 +223,7 @@ Nix config. Instead, generate them one time with a systemd service:
     };
     serviceConfig = {
       Type = "oneshot";
-      UMask = 77;
+      UMask = "0077";
     };
     path = [ pkgs.bind ];
     script = ''
diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
index b4792a28466b..a4b6e46954e4 100644
--- a/nixos/modules/services/admin/pgadmin.nix
+++ b/nixos/modules/services/admin/pgadmin.nix
@@ -245,7 +245,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
-        UMask = 27;
+        UMask = "0027";
       };
     };
 
diff --git a/nixos/modules/services/audio/gmediarender.nix b/nixos/modules/services/audio/gmediarender.nix
index 43217b9d1f05..16ea456652fe 100644
--- a/nixos/modules/services/audio/gmediarender.nix
+++ b/nixos/modules/services/audio/gmediarender.nix
@@ -124,7 +124,7 @@ in
             "@system-service"
             "~@privileged"
           ];
-          UMask = 66;
+          UMask = "0066";
         };
       };
     };
diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
index 9610cf0f7b1a..9b89d1b3780c 100644
--- a/nixos/modules/services/backup/restic-rest-server.nix
+++ b/nixos/modules/services/backup/restic-rest-server.nix
@@ -127,7 +127,7 @@ in
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
         SystemCallFilter = "@system-service";
-        UMask = 27;
+        UMask = "0027";
       };
     };
 
diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 97f1f037546d..fe7bb44ba90c 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -292,7 +292,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
-        UMask = 27;
+        UMask = "0027";
       };
     };
   };
diff --git a/nixos/modules/services/games/terraria.nix b/nixos/modules/services/games/terraria.nix
index b0726dd5fafe..ca43a34d8832 100644
--- a/nixos/modules/services/games/terraria.nix
+++ b/nixos/modules/services/games/terraria.nix
@@ -181,7 +181,7 @@ in
         Group = "terraria";
         Type = "forking";
         GuessMainPID = true;
-        UMask = 7;
+        UMask = "0007";
         ExecStart = "${tmuxCmd} new -d ${lib.getExe cfg.package} ${lib.concatStringsSep " " flags}";
         ExecStop = "${stopScript} $MAINPID";
       };
diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
index 9fbd58b18d2a..9525ba2a2ed5 100644
--- a/nixos/modules/services/matrix/mautrix-meta.nix
+++ b/nixos/modules/services/matrix/mautrix-meta.nix
@@ -509,7 +509,7 @@ in
 
             serviceConfig = {
               Type = "oneshot";
-              UMask = 27;
+              UMask = "0027";
 
               User = "mautrix-meta-${name}";
               Group = "mautrix-meta";
@@ -563,7 +563,7 @@ in
               SystemCallArchitectures = "native";
               SystemCallErrorNumber = "EPERM";
               SystemCallFilter = [ "@system-service" ];
-              UMask = 27;
+              UMask = "0027";
 
               WorkingDirectory = fullDataDir cfg;
               ReadWritePaths = fullDataDir cfg;
diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
index eca0ecdf1a9a..8fcf2482db1a 100644
--- a/nixos/modules/services/matrix/mautrix-signal.nix
+++ b/nixos/modules/services/matrix/mautrix-signal.nix
@@ -261,7 +261,7 @@ in
         SystemCallErrorNumber = "EPERM";
         SystemCallFilter = [ "@system-service" ];
         Type = "simple";
-        UMask = 27;
+        UMask = "0027";
       };
       restartTriggers = [ settingsFileUnsubstituted ];
     };
diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index c1e6c83c5ebf..6f326951df72 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -263,7 +263,7 @@ in
         SystemCallErrorNumber = "EPERM";
         SystemCallFilter = [ "@system-service" ];
         Type = "simple";
-        UMask = 27;
+        UMask = "0027";
       };
       restartTriggers = [ settingsFileUnsubstituted ];
     };
diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
index b80108dbf409..bdc24bf13291 100644
--- a/nixos/modules/services/misc/gotenberg.nix
+++ b/nixos/modules/services/misc/gotenberg.nix
@@ -331,7 +331,7 @@ in
         ];
         SystemCallArchitectures = "native";
 
-        UMask = 77;
+        UMask = "0077";
       }
       // optionalAttrs (cfg.environmentFile != null) { EnvironmentFile = cfg.environmentFile; };
     };
diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 693e601f9578..c6ffeed86721 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -495,7 +495,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
-        UMask = 27;
+        UMask = "0027";
       };
     };
 
diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
index 88ca335e953d..b1e23d339917 100644
--- a/nixos/modules/services/monitoring/beszel-agent.nix
+++ b/nixos/modules/services/monitoring/beszel-agent.nix
@@ -318,7 +318,7 @@ in
         SystemCallErrorNumber = "EPERM";
         SystemCallFilter = [ "@system-service" ] ++ collectorAttrs "systemCalls";
         Type = "simple";
-        UMask = 27;
+        UMask = "0027";
       };
     };
 
diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
index 88bfddd255df..920aaa37ddea 100644
--- a/nixos/modules/services/monitoring/beszel-hub.nix
+++ b/nixos/modules/services/monitoring/beszel-hub.nix
@@ -107,7 +107,7 @@ in
         SystemCallArchitectures = "native";
         SystemCallErrorNumber = "EPERM";
         SystemCallFilter = [ "@system-service" ];
-        UMask = 27;
+        UMask = "0027";
       };
     };
   };
diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
index aa43e38c621e..3a75bbfa5683 100644
--- a/nixos/modules/services/monitoring/grafana-image-renderer.nix
+++ b/nixos/modules/services/monitoring/grafana-image-renderer.nix
@@ -244,7 +244,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
-        UMask = 27;
+        UMask = "0027";
       };
     };
   };
diff --git a/nixos/modules/services/monitoring/kener.nix b/nixos/modules/services/monitoring/kener.nix
index 47a057dae812..bad2d6538171 100644
--- a/nixos/modules/services/monitoring/kener.nix
+++ b/nixos/modules/services/monitoring/kener.nix
@@ -147,7 +147,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
-        UMask = 27;
+        UMask = "0027";
         SupplementaryGroups = lib.mkIf (cfg.redis.createLocally && isRedisUnixSocket) [
           config.services.redis.servers.kener.group
         ];
diff --git a/nixos/modules/services/monitoring/uptime-kuma.nix b/nixos/modules/services/monitoring/uptime-kuma.nix
index e1b4bcf15c10..2e3ff4fa9678 100644
--- a/nixos/modules/services/monitoring/uptime-kuma.nix
+++ b/nixos/modules/services/monitoring/uptime-kuma.nix
@@ -94,7 +94,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
-        UMask = 27;
+        UMask = "0027";
       };
     };
   };
diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 1bd7da5ecd97..24f59bc02b21 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -404,7 +404,7 @@ in
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
         SystemCallFilter = "@system-service";
-        UMask = 27;
+        UMask = "0027";
       };
     };
 
diff --git a/nixos/modules/services/networking/umurmur.nix b/nixos/modules/services/networking/umurmur.nix
index 8a821534c585..b6bee0b9e1a1 100644
--- a/nixos/modules/services/networking/umurmur.nix
+++ b/nixos/modules/services/networking/umurmur.nix
@@ -196,7 +196,7 @@ in
         ReadWritePaths = "/dev/shm";
 
         # hardening
-        UMask = 27;
+        UMask = "0027";
         MemoryDenyWriteExecute = true;
         AmbientCapabilities = [ "" ];
         CapabilityBoundingSet = [ "" ];
diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
index f9fdcbd80785..0341ae113eb8 100644
--- a/nixos/modules/services/security/reaction.nix
+++ b/nixos/modules/services/security/reaction.nix
@@ -272,7 +272,7 @@ in
           StateDirectoryMode = "0750";
           LogsDirectory = "reaction";
           LogsDirectoryMode = "0750";
-          UMask = 0077;
+          UMask = "0077";
 
           RemoveIPC = true;
           PrivateTmp = true;
diff --git a/nixos/modules/services/system/nohang.nix b/nixos/modules/services/system/nohang.nix
index abc8d00f90e7..95a5af27119f 100644
--- a/nixos/modules/services/system/nohang.nix
+++ b/nixos/modules/services/system/nohang.nix
@@ -80,7 +80,7 @@ in
         MemoryMax = "100M";
         MemorySwapMax = "100M";
 
-        UMask = 27;
+        UMask = "0027";
         ProtectSystem = "strict";
         ReadWritePaths = "/var/log";
         InaccessiblePaths = "/home /root";
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index aab4a49a867a..94c7b4e07e8c 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -392,7 +392,7 @@ in
         Type = "oneshot";
         RemainAfterExit = true;
         User = user;
-        UMask = 77;
+        UMask = "0077";
         WorkingDirectory = "${agorakit}";
         RuntimeDirectory = "agorakit/cache";
         RuntimeDirectoryMode = 700;
diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index 498f5383b3eb..1029d5a82c3a 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -269,7 +269,7 @@ in
       defaultServiceConfig = {
         ReadWritePaths = "${cfg.dataDir}";
         User = user;
-        UMask = 77;
+        UMask = "0077";
         DeviceAllow = "";
         LockPersonality = true;
         NoNewPrivileges = true;
diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index 40b117ed576a..fa6e65156fd7 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -260,7 +260,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         SystemCallArchitectures = "native";
-        UMask = 27;
+        UMask = "0027";
       };
     };
   };
diff --git a/nixos/modules/services/web-apps/goupile.nix b/nixos/modules/services/web-apps/goupile.nix
index 2472cc3588a5..dd00b7910e1a 100644
--- a/nixos/modules/services/web-apps/goupile.nix
+++ b/nixos/modules/services/web-apps/goupile.nix
@@ -99,7 +99,7 @@ in
             RuntimeDirectory = "goupile";
             RuntimeDirectoryPreserve = "yes";
             StateDirectory = "goupile";
-            UMask = 0077;
+            UMask = "0077";
             WorkingDirectory = "%S/goupile";
 
             SystemCallArchitectures = "native";
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 7b9a38afd4ee..2c6e55d488db 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -394,7 +394,7 @@ in
         Type = "oneshot";
         RemainAfterExit = true;
         User = user;
-        UMask = 77;
+        UMask = "0077";
         WorkingDirectory = "${monica}";
         RuntimeDirectory = "monica/cache";
         RuntimeDirectoryMode = 700;
diff --git a/pkgs/by-name/au/autopush-rs/service-autoconnect.nix b/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
index 9a60d6eeda28..ad968981e075 100644
--- a/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
+++ b/pkgs/by-name/au/autopush-rs/service-autoconnect.nix
@@ -56,7 +56,7 @@ in
           #hardening
           MemoryDenyWriteExecute = true;
           StateDirectoryMode = 0700;
-          UMask = 077;
+          UMask = "0077";
           DynamicUser = true;
           PrivateUsers = true;
           PrivateTmp = true;
diff --git a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
index a1a3d8e22fed..501a115d4a6c 100644
--- a/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
+++ b/pkgs/by-name/au/autopush-rs/service-autoendpoint.nix
@@ -56,7 +56,7 @@ in
           #hardening
           MemoryDenyWriteExecute = true;
           StateDirectoryMode = 0700;
-          UMask = 077;
+          UMask = "0077";
           DynamicUser = true;
           PrivateUsers = true;
           PrivateTmp = true;
