From: "Lyndon Sanche" <lsanche@lyndeno.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] automatic-timezoned: Harden systemd services
Date: Sat, 10 Oct 2026 23:32:47 +0000
Message-ID: <572635.patch.9cda77085b7c@nixpkgs.nixlore.dev>
In-Reply-To: <572635@nixpkgs.nixlore.dev>
References: <572635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572635/commits/9cda77085b7ca9de5ed2e78e4924b7b336b127be
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

automatic-timezoned and automatic-timezoned-geoclue-agent both only need
to talk to geoclue and timedated over Dbus. We can lock them down to
only the bare requirements needed for this functionality.

`systemd-analyze security` scores are at 0.8, down from 9.2 and 8.8,
respectively.

Assisted-by: Claude Sonnet 5
(cherry picked from commit 89e8ed8f0c9b5ec558beb6358309d04cba522783)
---
 .../services/system/automatic-timezoned.nix   | 34 +++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/system/automatic-timezoned.nix b/nixos/modules/services/system/automatic-timezoned.nix
index f6e347e2729f..c1156a269d39 100644
--- a/nixos/modules/services/system/automatic-timezoned.nix
+++ b/nixos/modules/services/system/automatic-timezoned.nix
@@ -6,6 +6,33 @@
 }:
 let
   cfg = config.services.automatic-timezoned;
+  commonHardening = {
+    ProtectSystem = "strict";
+    ProtectHome = true;
+    PrivateTmp = true;
+    PrivateDevices = true;
+    ProtectKernelTunables = true;
+    ProtectControlGroups = true;
+    RestrictSUIDSGID = true;
+    PrivateMounts = true;
+    RemoveIPC = true;
+    UMask = "0077";
+    CapabilityBoundingSet = "";
+    NoNewPrivileges = true;
+    ProtectKernelModules = true;
+    SystemCallArchitectures = "native";
+    SystemCallFilter = [ "@system-service" ];
+    ProtectKernelLogs = true;
+    ProtectClock = true;
+    RestrictAddressFamilies = [ "AF_UNIX" ];
+    PrivateNetwork = true;
+    LockPersonality = true;
+    ProtectHostname = true;
+    RestrictRealtime = true;
+    MemoryDenyWriteExecute = true;
+    PrivateUsers = true;
+    RestrictNamespaces = true;
+  };
 in
 {
   options = {
@@ -65,7 +92,8 @@ in
           Type = "exec";
           User = "automatic-timezoned";
           ExecStart = "${cfg.package}/bin/automatic-timezoned";
-        };
+        }
+        // commonHardening;
         wantedBy = [ "multi-user.target" ];
       };
 
@@ -78,8 +106,8 @@ in
           User = "automatic-timezoned";
           ExecStart = "${pkgs.geoclue2-with-demo-agent}/libexec/geoclue-2.0/demos/agent";
           Restart = "on-failure";
-          PrivateTmp = true;
-        };
+        }
+        // commonHardening;
       };
 
     };
