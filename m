From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] nixos/systemd: move systemd.watchdog.* to systemd.settings.Manager
Date: Sat, 19 Jul 2025 15:33:56 +0000
Message-ID: <426692.patch.62acc5914803@nixpkgs.nixlore.dev>
In-Reply-To: <426692@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692/commits/62acc59148037c85c71c5e9819e696c8c20c30e3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 54 ---------------------------
 1 file changed, 54 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index b5e22b07dce6..dc8072521715 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -424,60 +424,6 @@ in
       '';
       type = lib.types.submodule {
         freeformType = types.attrsOf unitOption;
-        options = {
-          WatchdogDevice = mkOption {
-            type = types.nullOr types.path;
-            default = null;
-            example = "/dev/watchdog";
-            description = ''
-              The path to a hardware watchdog device which will be managed by systemd.
-              If not specified, systemd will default to `/dev/watchdog`.
-            '';
-          };
-
-          RuntimeWatchdogSec = mkOption {
-            type = types.nullOr types.str;
-            default = null;
-            example = "30s";
-            description = ''
-              The amount of time which can elapse before a watchdog hardware device
-              will automatically reboot the system.
-
-              Valid time units include "ms", "s", "min", "h", "d", and "w";
-              see {manpage}`systemd.time(7)`.
-            '';
-          };
-
-          RebootWatchdogSec = mkOption {
-            type = types.nullOr types.str;
-            default = null;
-            example = "10m";
-            description = ''
-              The amount of time which can elapse after a reboot has been triggered
-              before a watchdog hardware device will automatically reboot the system.
-              If left `null`, systemd will use its default of 10 minutes;
-              see {manpage}`systemd-system.conf(5)`.
-
-              Valid time units include "ms", "s", "min", "h", "d", and "w";
-              see also {manpage}`systemd.time(7)`.
-            '';
-          };
-
-          KExecWatchdogSec = mkOption {
-            type = types.nullOr types.str;
-            default = null;
-            example = "10m";
-            description = ''
-              The amount of time which can elapse when `kexec` is being executed before
-              a watchdog hardware device will automatically reboot the system. This
-              option should only be enabled if `reloadTime` is also enabled;
-              see {manpage}`kexec(8)`.
-
-              Valid time units include "ms", "s", "min", "h", "d", and "w";
-              see also {manpage}`systemd.time(7)`.
-            '';
-          };
-        };
       };
       example = {
         WatchdogDevice = "/dev/watchdog";
