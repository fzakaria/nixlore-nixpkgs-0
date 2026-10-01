From: "heki" <186204649+ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zapret: add restartInterval option
Date: Thu, 01 Oct 2026 12:03:54 +0000
Message-ID: <569001.patch.e867e6a5b14c@nixpkgs.nixlore.dev>
In-Reply-To: <569001@nixpkgs.nixlore.dev>
References: <569001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569001/commits/e867e6a5b14c33756253384fb28e1b7320ba5bb9
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The periodic restart was hardcoded to one hour. Make the interval
configurable, and let `null` turn the restart off for setups where
nfqws stays healthy on its own.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/zapret.nix | 21 +++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 3f6e252c55d1..c94e44fabdc0 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -127,6 +127,17 @@ in
         Port ranges are delimited with a colon like this "50000:50099".
       '';
     };
+    restartInterval = lib.mkOption {
+      default = "1h";
+      type = with lib.types; nullOr str;
+      example = "6h";
+      description = ''
+        How often to restart the service, as a time span in the format of
+        {manpage}`systemd.time(7)`. A timer runs `systemctl try-restart`, so the
+        restart ends with result `success` and doesn't count as a unit failure.
+        Set to `null` to disable the periodic restart.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable (
@@ -183,19 +194,19 @@ in
         # This service loves to crash silently or cause network slowdowns. It also restarts instantly. Restarting it at least hourly provided the best experience.
         # A timer does the restart, so it ends with result `success` instead of
         # counting as a unit failure, as a `RuntimeMaxSec` stop does.
-        systemd.services.zapret-restart = {
+        systemd.services.zapret-restart = lib.mkIf (cfg.restartInterval != null) {
           description = "Restart the DPI bypass service";
           serviceConfig = {
             Type = "oneshot";
             ExecStart = "${config.systemd.package}/bin/systemctl try-restart zapret.service";
           };
         };
-        systemd.timers.zapret-restart = {
-          description = "Restart the DPI bypass service hourly";
+        systemd.timers.zapret-restart = lib.mkIf (cfg.restartInterval != null) {
+          description = "Restart the DPI bypass service periodically";
           wantedBy = [ "timers.target" ];
           timerConfig = {
-            OnActiveSec = "1h";
-            OnUnitActiveSec = "1h";
+            OnActiveSec = cfg.restartInterval;
+            OnUnitActiveSec = cfg.restartInterval;
           };
         };
       }
