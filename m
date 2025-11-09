From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/xscreensaver: add event handler script
Date: Sun, 09 Nov 2025 01:55:56 +0000
Message-ID: <459937.patch.e1c27e75b424@nixpkgs.nixlore.dev>
In-Reply-To: <459937@nixpkgs.nixlore.dev>
References: <459937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459937/commits/e1c27e75b42427efc0fc7af2412bb7a49f74a0c8
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xscreensaver.nix | 66 ++++++++++++++++++---
 1 file changed, 58 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/xscreensaver.nix b/nixos/modules/services/x11/xscreensaver.nix
index b9523ef2ae53..dbd1a89b5ffd 100644
--- a/nixos/modules/services/x11/xscreensaver.nix
+++ b/nixos/modules/services/x11/xscreensaver.nix
@@ -13,6 +13,22 @@ in
     enable = lib.mkEnableOption "xscreensaver user service";
 
     package = lib.mkPackageOption pkgs "xscreensaver" { };
+
+    hooks = lib.mkOption {
+      type = with lib.types; attrsOf lines;
+      description = ''
+        An attrset of events and commands to run upon each event.
+        Refer to <https://www.jwz.org/xscreensaver/man3.html> for supported events.
+      '';
+      defaultText = lib.literalExpression "{ }";
+      default = { };
+      example = lib.literalExpression ''
+        # Reconfigure autorandr on screen wake up
+        {
+          "RUN" = "''${lib.getExe pkgs.autorandr} --change --ignore-lid";
+        };
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -25,14 +41,48 @@ in
       source = "${pkgs.xscreensaver}/libexec/xscreensaver/xscreensaver-auth";
     };
 
-    systemd.user.services.xscreensaver = {
-      enable = true;
-      description = "XScreenSaver";
-      after = [ "graphical-session-pre.target" ];
-      partOf = [ "graphical-session.target" ];
-      wantedBy = [ "graphical-session.target" ];
-      path = [ cfg.package ];
-      serviceConfig.ExecStart = "${cfg.package}/bin/xscreensaver -no-splash";
+    systemd.user.services = {
+      xscreensaver = {
+        enable = true;
+        description = "XScreenSaver";
+        after = [ "graphical-session-pre.target" ];
+        partOf = [ "graphical-session.target" ];
+        wantedBy = [ "graphical-session.target" ];
+        path = [ cfg.package ];
+        serviceConfig.ExecStart = "${cfg.package}/bin/xscreensaver -no-splash";
+      };
+
+      xscreensaver-hooks = lib.mkIf (cfg.enable && cfg.hooks != { }) {
+        enable = true;
+        description = "Run commands on XScreenSaver events";
+        after = [
+          "graphical-session.target"
+          "xscreensaver.service"
+        ];
+        partOf = [ "graphical-session.target" ];
+        wantedBy = [ "graphical-session.target" ];
+        path = [ cfg.package ];
+        serviceConfig = {
+          Restart = "always";
+        };
+        script =
+          let
+            handlers = lib.concatMapAttrsStringSep "\n" (event: action: ''
+              "${event}")
+                      ( ${action}
+                      )
+                      ;;
+            '') cfg.hooks;
+          in
+          ''
+            xscreensaver-command -watch | while read event rest; do
+              echo "XScreenSaver handler script got \"$event\""
+              case $event in
+                ${handlers}
+              esac
+            done
+          '';
+      };
     };
   };
 
