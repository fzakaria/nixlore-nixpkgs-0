From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users-groups: run the update-users-groups script in a systemd service
Date: Tue, 30 Dec 2025 13:01:18 +0000
Message-ID: <475306.patch.bad1167412c8@nixpkgs.nixlore.dev>
In-Reply-To: <475306@nixpkgs.nixlore.dev>
References: <475306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475306/commits/bad1167412c8d5f5687e7ca9d5f352a8bdd013cb
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/475305
---
 nixos/modules/config/users-groups.nix | 68 ++++++++++++++++++++-------
 1 file changed, 50 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index defde2707ae7..9950ead550e0 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -886,25 +886,57 @@ in
         clock.gid = ids.gids.clock;
       };
 
-      system.activationScripts.users =
-        if !config.systemd.sysusers.enable && !config.services.userborn.enable then
+      systemd.services.users-groups =
+        lib.mkIf (!config.systemd.sysusers.enable && !config.services.userborn.enable)
           {
-            supportsDryActivation = true;
-            text = ''
-              install -m 0700 -d /root
-              install -m 0755 -d /home
-
-              ${
-                pkgs.perl.withPackages (p: [
-                  p.FileSlurp
-                  p.JSON
-                ])
-              }/bin/perl \
-              -w ${./update-users-groups.pl} ${spec}
-            '';
-          }
-        else
-          ""; # keep around for backwards compatibility
+            wantedBy = [ "sysinit.target" ];
+            requiredBy = [ "sysinit-reactivation.target" ];
+            after = [
+              "systemd-remount-fs.service"
+              "systemd-tmpfiles-setup-dev-early.service"
+            ];
+            before = [
+              "systemd-tmpfiles-setup-dev.service"
+              "sysinit.target"
+              "shutdown.target"
+              "sysinit-reactivation.target"
+            ];
+            conflicts = [ "shutdown.target" ];
+            # This way we don't have to re-declare all the dependencies to other
+            # services again.
+            aliases = [ "systemd-sysusers.service" ];
+
+            restartTriggers = [
+              spec
+            ];
+
+            unitConfig = {
+              Description = "Manage Users and Groups";
+              DefaultDependencies = false;
+            };
+
+            serviceConfig = {
+              Type = "oneshot";
+              RemainAfterExit = true;
+              TimeoutSec = "90s";
+
+              ExecStartPre = [
+                "${lib.getExe' pkgs.coreutils "install"} -m 0700 -d /root"
+                "${lib.getExe' pkgs.coreutils "install"} -m 0755 -d /home"
+              ];
+
+              ExecStart =
+                let
+                  perl = pkgs.perl.withPackages (p: [
+                    p.FileSlurp
+                    p.JSON
+                  ]);
+                in
+                ''${lib.getExe perl} -w ${./update-users-groups.pl} ${spec}'';
+            };
+          };
+
+      system.activationScripts.users = ""; # keep around for backwards compatibility
 
       systemd.services.linger-users = lib.mkIf cfg.manageLingering {
         wantedBy = [ "multi-user.target" ];
