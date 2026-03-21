From: "RiversJin" <riversjin1999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma-login-manager: use display-manager.service to prevent session kill on switch
Date: Sat, 21 Mar 2026 07:16:02 +0000
Message-ID: <501863.patch.ce3149a4c82d@nixpkgs.nixlore.dev>
In-Reply-To: <501863@nixpkgs.nixlore.dev>
References: <501863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501863/commits/ce3149a4c82d3f9070fc5eb1efad6dd162cf5dba
X-GitHub-Login: RiversJin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream plasmalogin.service unit has `Alias=display-manager.service`,
which causes systemd to establish a `ConsistsOf` relationship between
`graphical.target` and `plasmalogin.service`. When `nixos-rebuild switch`
runs, `switch-to-configuration` restarts `graphical.target`, which
cascades to stop PLM via the `ConsistsOf` dependency. This kills the
entire user session (kwin, plasmashell, etc.), resulting in a black screen.

This is the same approach used by the SDDM module: instead of importing
the upstream systemd unit via `systemd.packages`, we use NixOS's own
`display-manager.service` which has `restartIfChanged = false` and no
`Alias` that would create problematic dependency chains.

Changes:
- Remove `systemd.packages` to avoid importing upstream plasmalogin.service
- Use `services.displayManager.execCmd` to launch PLM via display-manager.service
- Force-enable display-manager.service (default.nix disables it when no
  known DM is detected)
- Add PLM package to PATH and copy upstream After/Conflicts dependencies
- Remove the now-unnecessary `systemd.services.plasmalogin` block
---
 .../display-managers/plasma-login-manager.nix | 30 +++++++++++++++----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/display-managers/plasma-login-manager.nix b/nixos/modules/services/display-managers/plasma-login-manager.nix
index 2101873bad93..71405c5ad3c6 100644
--- a/nixos/modules/services/display-managers/plasma-login-manager.nix
+++ b/nixos/modules/services/display-managers/plasma-login-manager.nix
@@ -53,18 +53,36 @@ in
   };
 
   config = mkIf cfg.enable {
-    services.displayManager.enable = true;
+    # Use NixOS's display-manager.service instead of upstream's plasmalogin.service.
+    # The upstream unit has Alias=display-manager.service, which causes systemd to
+    # establish a ConsistsOf relationship with graphical.target. When
+    # switch-to-configuration restarts graphical.target, PLM gets stopped as a
+    # side effect, killing the user session.
+    services.displayManager = {
+      enable = true;
+      execCmd = "exec ${cfg.package}/bin/plasmalogin";
+    };
 
     environment.systemPackages = [ cfg.package ];
-    systemd.packages = [ cfg.package ];
+    # Don't use systemd.packages as it imports the upstream plasmalogin.service
     systemd.tmpfiles.packages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
 
-    systemd.services.plasmalogin = {
-      aliases = [ "display-manager.service" ];
+    # Force enable display-manager.service (default.nix disables it when no
+    # known DM like sddm/gdm is enabled)
+    systemd.services.display-manager.enable = true;
+
+    # Copy the After/Conflicts from the upstream unit and add PLM to PATH
+    systemd.services.display-manager = {
+      after = [
+        "systemd-user-sessions.service"
+        "plymouth-quit.service"
+        "systemd-logind.service"
+      ];
+      conflicts = [
+        "getty@tty1.service"
+      ];
       path = [ cfg.package ];
-      wantedBy = [ "graphical.target" ];
-      restartIfChanged = false;
     };
 
     systemd.defaultUnit = "graphical.target";
