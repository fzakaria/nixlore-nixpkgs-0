From: "heki" <186204649+ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/zapret: restart hourly with a timer instead of RuntimeMaxSec
Date: Thu, 01 Oct 2026 12:03:53 +0000
Message-ID: <569001.patch.b484525f0b02@nixpkgs.nixlore.dev>
In-Reply-To: <569001@nixpkgs.nixlore.dev>
References: <569001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569001/commits/b484525f0b023c4662e18969f0bd2ae2a650f064
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module restarts nfqws hourly because it "loves to crash silently or
cause network slowdowns". With RuntimeMaxSec, systemd stops the service
with result `timeout` every hour, so each planned restart logs "Failed
with result 'timeout'", triggers OnFailure= dependencies and counts as a
unit failure.

A timer running `systemctl try-restart zapret.service` keeps the hourly
restart, and it ends with result `success`. try-restart leaves a stopped
service alone, and Restart=always still covers real crashes.

Fixes #568518

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/zapret.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 53e602670b9f..3f6e252c55d1 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -160,7 +160,6 @@ in
             Type = "simple";
             PIDFile = "/run/nfqws.pid";
             Restart = "always";
-            RuntimeMaxSec = "1h"; # This service loves to crash silently or cause network slowdowns. It also restarts instantly. Restarting it at least hourly provided the best experience.
 
             # Hardening.
             DevicePolicy = "closed";
@@ -180,6 +179,25 @@ in
             SystemCallArchitectures = "native";
           };
         };
+
+        # This service loves to crash silently or cause network slowdowns. It also restarts instantly. Restarting it at least hourly provided the best experience.
+        # A timer does the restart, so it ends with result `success` instead of
+        # counting as a unit failure, as a `RuntimeMaxSec` stop does.
+        systemd.services.zapret-restart = {
+          description = "Restart the DPI bypass service";
+          serviceConfig = {
+            Type = "oneshot";
+            ExecStart = "${config.systemd.package}/bin/systemctl try-restart zapret.service";
+          };
+        };
+        systemd.timers.zapret-restart = {
+          description = "Restart the DPI bypass service hourly";
+          wantedBy = [ "timers.target" ];
+          timerConfig = {
+            OnActiveSec = "1h";
+            OnUnitActiveSec = "1h";
+          };
+        };
       }
 
       # Route system traffic via service for specified ports.
