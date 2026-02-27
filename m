From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] nixos/kopia/web: expose extraServiceConfig passthrough
Date: Fri, 27 Feb 2026 16:46:32 +0000
Message-ID: <494870.patch.24412f120645@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/24412f120645a17338bcd2a12e1eef1f40f12533
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same pattern as the snapshot service
---
 .../services/backup/kopia/web-service.nix     | 23 ++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
index 982218507a14..1a2338e9e694 100644
--- a/nixos/modules/services/backup/kopia/web-service.nix
+++ b/nixos/modules/services/backup/kopia/web-service.nix
@@ -2,9 +2,11 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 let
+  inherit (utils.systemdUtils.unitOptions) unitOption;
   cfg = config.services.kopia;
 in
 {
@@ -69,6 +71,24 @@ in
               Path to a TLS key file for the Kopia web server.
             '';
           };
+
+          extraServiceConfig = lib.mkOption {
+            type = lib.types.attrsOf unitOption;
+            default = {
+              Nice = 19;
+              CPUWeight = 10;
+              IOSchedulingClass = "idle";
+              IOWeight = 10;
+            };
+            description = ''
+              Extra systemd service config merged on top of the module's
+              hardening and restart defaults. The default value sets
+              background-task priority (the web service runs a full kopia
+              process that handles its own scheduled snapshots and
+              maintenance). Override individual keys to tune. Any systemd
+              {manpage}`systemd.exec(5)` directive can be set here.
+            '';
+          };
         };
       }
     );
@@ -128,7 +148,8 @@ in
           Restart = "on-failure";
           RestartSec = 30;
           ExecStart = webScript;
-        };
+        }
+        // backup.web.extraServiceConfig;
       }
     ) (lib.filterAttrs (_: b: b.web.enable) cfg.backups);
   };
