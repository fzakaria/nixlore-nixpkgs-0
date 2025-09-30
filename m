From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/power-management: fix powerDownCommands to also run before shutdown
Date: Tue, 30 Sep 2025 09:13:38 +0000
Message-ID: <447426.patch.ffff2a5f11dc@nixpkgs.nixlore.dev>
In-Reply-To: <447426@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426/commits/ffff2a5f11dc084db60555359500cb3f74921896
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/power-management.nix | 81 ++++++++++++++---------
 1 file changed, 48 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index b5ae488697a2..8fc4e5329591 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -83,42 +83,57 @@ in
       unitConfig.StopWhenUnneeded = true;
     };
 
-    # Service executed before suspending/hibernating.
-    systemd.services.pre-sleep = {
-      description = "Pre-Sleep Actions";
-      wantedBy = [ "sleep.target" ];
-      before = [ "sleep.target" ];
-      script = ''
-        ${cfg.powerDownCommands}
-      '';
-      serviceConfig.Type = "oneshot";
-    };
+    systemd.services = {
+      # Service executed before suspending/hibernating.
+      pre-sleep = {
+        description = "Pre-Sleep Actions";
+        wantedBy = [ "sleep.target" ];
+        before = [ "sleep.target" ];
+        script = cfg.powerDownCommands;
+        serviceConfig.Type = "oneshot";
+      };
 
-    systemd.services.post-boot = {
-      description = "Post-boot Actions";
-      # It's not well defined at what point in the bootup sequence this should run
-      # we should eventually just remove this.
-      wantedBy = [ "multi-user.target" ];
-      restartIfChanged = false;
-      serviceConfig = {
-        Type = "oneshot";
-        RemainAfterExit = true;
+      # Service executed after resuming from suspend/hibernate
+      post-resume = {
+        description = "Post-Resume Actions";
+        # Pulled in by post-resume.service above
+        after = [ "sleep.target" ];
+        script = ''
+          /run/current-system/systemd/bin/systemctl try-restart --no-block post-resume.target
+          ${cfg.resumeCommands}
+          ${cfg.powerUpCommands}
+        '';
+        serviceConfig.Type = "oneshot";
       };
-      script = ''
-        ${cfg.powerUpCommands}
-      '';
-    };
 
-    systemd.services.post-resume = {
-      description = "Post-Resume Actions";
-      # Pulled in by post-resume.service above
-      after = [ "sleep.target" ];
-      script = ''
-        /run/current-system/systemd/bin/systemctl try-restart --no-block post-resume.target
-        ${cfg.resumeCommands}
-        ${cfg.powerUpCommands}
-      '';
-      serviceConfig.Type = "oneshot";
+      # Service executed before shutdown
+      pre-shutdown = {
+        description = "Pre-Shutdown Actions";
+        wantedBy = [
+          "shutdown.target"
+        ];
+        before = [
+          "shutdown.target"
+        ];
+        script = cfg.powerDownCommands;
+        serviceConfig.Type = "oneshot";
+        unitConfig.DefaultDependencies = false;
+      };
+
+      post-boot = {
+        description = "Post-boot Actions";
+        # It's not well defined at what point in the bootup sequence this should run
+        # we should eventually just remove this.
+        wantedBy = [ "multi-user.target" ];
+        restartIfChanged = false;
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        script = ''
+          ${cfg.powerUpCommands}
+        '';
+      };
     };
 
   };
