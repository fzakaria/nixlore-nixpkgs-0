From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] nixos/zitadel: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:51 +0000
Message-ID: <481641.patch.a229acee0a92@nixpkgs.nixlore.dev>
In-Reply-To: <481641@nixpkgs.nixlore.dev>
References: <481641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481641/commits/a229acee0a92ee9f34ca50954ae6f21c2726fb0e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/zitadel.nix | 50 ++++++++++-----------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index 6cfd1bbd4680..f936c11ecd13 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -202,34 +202,30 @@ in
 
     networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.Port ];
 
-    systemd.services.zitadel =
-      let
-        configFile = settingsFormat.generate "config.yaml" cfg.settings;
-        stepsFile = settingsFormat.generate "steps.yaml" cfg.steps;
-
-        args = lib.cli.toCommandLineShellGNU { } {
-          config = cfg.extraSettingsPaths ++ [ configFile ];
-          steps = cfg.extraStepsPaths ++ [ stepsFile ];
-          masterkeyFile = cfg.masterKeyFile;
-          inherit (cfg) tlsMode;
-        };
-      in
-      {
-        description = "ZITADEL identity access management";
-        path = [ cfg.package ];
-        wantedBy = [ "multi-user.target" ];
-
-        script = ''
-          zitadel start-from-init ${args}
-        '';
-
-        serviceConfig = {
-          Type = "simple";
-          User = cfg.user;
-          Group = cfg.group;
-          Restart = "on-failure";
-        };
+    systemd.services.zitadel = {
+      description = "ZITADEL identity access management";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart =
+          let
+            configFile = settingsFormat.generate "config.yaml" cfg.settings;
+            stepsFile = settingsFormat.generate "steps.yaml" cfg.steps;
+
+            args = lib.cli.toCommandLineShellGNU { } {
+              config = cfg.extraSettingsPaths ++ [ configFile ];
+              steps = cfg.extraStepsPaths ++ [ stepsFile ];
+              masterkeyFile = cfg.masterKeyFile;
+              inherit (cfg) tlsMode;
+            };
+          in
+          "${lib.getExe cfg.package} start-from-init ${args}";
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
       };
+    };
 
     users.users.zitadel = lib.mkIf (cfg.user == "zitadel") {
       isSystemUser = true;
