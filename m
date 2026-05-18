From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autorandr: add support for lid listener service
Date: Mon, 18 May 2026 12:38:08 +0000
Message-ID: <521560.patch.1812e6a65622@nixpkgs.nixlore.dev>
In-Reply-To: <521560@nixpkgs.nixlore.dev>
References: <521560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521560/commits/1812e6a65622158062029d51c85fd8178f3a6292
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/autorandr.nix | 42 ++++++++++++++++++-----
 1 file changed, 34 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index 35a610305b04..5fec519ea79f 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -273,6 +273,21 @@ let
         off
       '';
 
+  autorandrChangeScript = pkgs.writeShellScript "autorandr-change" ''
+    ${pkgs.autorandr}/bin/autorandr \
+      --batch \
+      --change \
+      --default ${cfg.defaultTarget} \
+      ${lib.optionalString cfg.ignoreLid "--ignore-lid"} \
+      ${lib.optionalString cfg.matchEdid "--match-edid"}
+  '';
+
+  autorandrLidListenerScript = pkgs.writeShellScript "autorandr-lid-listener" ''
+    stdbuf -oL ${pkgs.libinput}/bin/libinput debug-events | \
+      grep -E --line-buffered '^[[:space:]-]+event[0-9]+[[:space:]]+SWITCH_TOGGLE[[:space:]]' | \
+      while read line; do ${autorandrChangeScript}; done
+  '';
+
 in
 {
 
@@ -297,6 +312,12 @@ in
         description = "Treat outputs as connected even if their lids are closed";
       };
 
+      enableLidListener = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = "Whether to run the autorandr-lid-listener service";
+      };
+
       matchEdid = lib.mkOption {
         default = false;
         type = lib.types.bool;
@@ -389,20 +410,25 @@ in
       startLimitIntervalSec = 5;
       startLimitBurst = 1;
       serviceConfig = {
-        ExecStart = ''
-          ${pkgs.autorandr}/bin/autorandr \
-            --batch \
-            --change \
-            --default ${cfg.defaultTarget} \
-            ${lib.optionalString cfg.ignoreLid "--ignore-lid"} \
-            ${lib.optionalString cfg.matchEdid "--match-edid"}
-        '';
+        ExecStart = autorandrChangeScript;
         Type = "oneshot";
         RemainAfterExit = false;
         KillMode = "process";
       };
     };
 
+    systemd.services.autorandr-lid-listener = lib.mkIf cfg.enableLidListener {
+      wantedBy = [ "multi-user.target" ];
+      description = "Runs autorandr whenever the lid state changes";
+
+      serviceConfig = {
+        ExecStart = autorandrLidListenerScript;
+        Type = "simple";
+        Restart = "always";
+        RestartSec = 30;
+        SyslogIdentifier = "autorandr";
+      };
+    };
   };
 
   meta.maintainers = with lib.maintainers; [ alexnortung ];
