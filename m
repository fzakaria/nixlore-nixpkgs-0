From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/paretosecurity: Add support for declarative linking
Date: Sat, 06 Sep 2025 10:50:23 +0000
Message-ID: <440641.patch.090d064c1fb2@nixpkgs.nixlore.dev>
In-Reply-To: <440641@nixpkgs.nixlore.dev>
References: <440641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440641/commits/090d064c1fb20a855a05c5d6d624228b11cc41c4
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR, users that wanted to link their Pareto Desktop
to Pareto Cloud had to imperatively run `paretosecurity link ...`.
This PR adds a oneshot systemd service that does the linking
so the entire Pareto app can be configured declaratively with nix.
---
 .../services/security/paretosecurity.nix      | 102 ++++++++++++++++--
 nixos/tests/paretosecurity.nix                |   9 +-
 pkgs/by-name/pa/paretosecurity/package.nix    |  20 ++--
 3 files changed, 112 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/security/paretosecurity.nix b/nixos/modules/services/security/paretosecurity.nix
index d942fe67c62a..fc504d3d315f 100644
--- a/nixos/modules/services/security/paretosecurity.nix
+++ b/nixos/modules/services/security/paretosecurity.nix
@@ -6,16 +6,38 @@
 }:
 let
   cfg = config.services.paretosecurity;
+
+  # Define user-specific paretosecurity options
+  userOptions = {
+    options.paretosecurity = {
+      inviteId = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = ''
+          A unique ID that links the agent to Pareto Cloud.
+          Get it from the Join Team page on `https://cloud.paretosecurity.com/team/join/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`.
+          In Step 2, under Linux tab, enter your email then copy it from the generated command.
+        '';
+        example = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
+      };
+    };
+  };
 in
 {
 
-  options.services.paretosecurity = {
-    enable = lib.mkEnableOption "[ParetoSecurity](https://paretosecurity.com) [agent](https://github.com/ParetoSecurity/agent) and its root helper";
-    package = lib.mkPackageOption pkgs "paretosecurity" { };
-    trayIcon = lib.mkOption {
-      type = lib.types.bool;
-      default = true;
-      description = "Set to false to disable the tray icon and run as a CLI tool only.";
+  options = {
+    services.paretosecurity = {
+      enable = lib.mkEnableOption "[ParetoSecurity](https://paretosecurity.com) [agent](https://github.com/ParetoSecurity/agent) and its root helper";
+      package = lib.mkPackageOption pkgs "paretosecurity" { };
+      trayIcon = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Set to false to disable the tray icon and run as a CLI tool only.";
+      };
+    };
+
+    users.users = lib.mkOption {
+      type = with lib.types; attrsOf (submodule userOptions);
     };
   };
 
@@ -38,9 +60,69 @@ in
     # if one is installed.
     # The `paretosecurity-user` timer service that is configured lower has
     # the same need.
-    systemd.services.paretosecurity.serviceConfig.Environment = [
-      "PATH=${config.system.path}/bin:${config.system.path}/sbin"
-    ];
+    systemd.services = {
+      paretosecurity.serviceConfig.Environment = [
+        "PATH=${config.system.path}/bin:${config.system.path}/sbin"
+      ];
+    }
+    // (
+
+      # Each user can set their inviteID, which creates a systemd service
+      # that runs `paretosecurity link ...` to link their device to Pareto Cloud.
+      let
+        usersWithInvites = lib.filterAttrs (
+          name: user: user.paretosecurity.inviteId != null
+        ) config.users.users;
+      in
+      lib.mapAttrs' (
+        username: user:
+        lib.nameValuePair "paretosecurity-link-${username}" {
+          description = "Link Pareto Desktop to Pareto Cloud for user ${username}";
+          after = [ "network-online.target" ];
+          wants = [ "network-online.target" ];
+
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            User = username;
+            StateDirectory = "paretosecurity/${username}";
+
+            ExecStart = pkgs.writeShellScript "paretosecurity-link-${username}" ''
+              set -euo pipefail
+
+              INVITE_ID="${user.paretosecurity.inviteId}"
+              STATE_FILE="/var/lib/paretosecurity/${username}/linked-$INVITE_ID"
+              CONFIG_FILE="$HOME/.config/pareto.toml"
+
+              # Check if already linked with this specific invite
+              if [ -f "$STATE_FILE" ]; then
+                echo "Device already linked with invite $INVITE_ID for user ${username}"
+                exit 0
+              fi
+
+              # Ensure config directory exists
+              mkdir -p "$(dirname "$CONFIG_FILE")"
+
+              # Perform linking
+              echo "Linking device to Pareto Cloud for user ${username}..."
+              ${cfg.package}/bin/paretosecurity link \
+                "paretosecurity://linkDevice/?invite_id=$INVITE_ID"
+
+              # Verify linking succeeded
+              if [ -f "$CONFIG_FILE" ] && grep -q "TeamID" "$CONFIG_FILE"; then
+                echo "Successfully linked to Pareto Cloud for user ${username}"
+                touch "$STATE_FILE"
+              else
+                echo "Failed to link to Pareto Cloud for user ${username}"
+                exit 1
+              fi
+            '';
+          };
+
+          wantedBy = [ "multi-user.target" ];
+        }
+      ) usersWithInvites
+    );
 
     # Enable the tray icon and timer services if the trayIcon option is enabled
     systemd.user = lib.mkIf cfg.trayIcon {
diff --git a/nixos/tests/paretosecurity.nix b/nixos/tests/paretosecurity.nix
index 9c4c51271ad5..5daf1e585fc0 100644
--- a/nixos/tests/paretosecurity.nix
+++ b/nixos/tests/paretosecurity.nix
@@ -9,7 +9,7 @@
       imports = [ ./common/user-account.nix ];
 
       services.paretosecurity.enable = true;
-
+      users.users.alice.paretosecurity.inviteId = "test-invite-xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
     };
 
   nodes.xfce =
@@ -63,6 +63,12 @@
       + "'"
     )
 
+    # Test 3: Test linking to Pareto Cloud
+    # The linking service will fail because there is no Internet,
+    # but we can check that it tried
+    terminal.succeed('systemctl list-units --type=service | grep paretosecurity-link-alice')
+    terminal.succeed('journalctl -u paretosecurity-link-alice.service | grep "Linking device to Pareto Cloud for user alice"')
+
     # Test 3: Test the tray icon
     xfce.wait_for_x()
     for unit in [
@@ -87,5 +93,6 @@
 
     # Test 5: paretosecurity:// URL handler is registered
     xfce.succeed("su - alice -c 'xdg-open paretosecurity://foo'")
+
   '';
 }
diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
index 791b7cba2f04..5f7dc0e2e15f 100644
--- a/pkgs/by-name/pa/paretosecurity/package.nix
+++ b/pkgs/by-name/pa/paretosecurity/package.nix
@@ -78,13 +78,15 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
-    description = "Agent that makes sure your laptop is correctly configured for security";
+    description = "A simple trayicon app that makes sure your laptop is correctly configured for security";
     longDescription = ''
-      The Pareto Security agent is a free and open source app to help you make
-      sure that your laptop is configured for security.
+      [Pareto Desktop](https://paretosecurity.com/linux) is a free and open
+      source trayicon app to help you configure your laptop for security. It
+      nudges you to take care of 20% of security-related tasks that bring 80% of
+      protection.
 
-      By default, it's a CLI command that prints out a report on basic security
-      settings such as if you have disk encryption and firewall enabled.
+      In it's simplest form, it's a CLI command that prints out a report on basic
+      security settings such as if you have disk encryption and firewall enabled.
 
       If you use the `services.paretosecurity` NixOS module, you also get a
       root helper that allows you to run the checker in userspace. Some checks
@@ -96,9 +98,11 @@ buildGoModule (finalAttrs: {
       once per hour. If you want to use just the CLI mode, set
       `services.paretosecurity.trayIcon` to `false`.
 
-      Finally, you can run `paretosecurity link` to configure the agent
-      to send the status of checks to https://dash.paretosecurity.com to make
-      compliance people happy. No sending happens until your device is linked.
+      Finally, if you set `users.users.alice.paretosecurity.inviteId = "..."`
+      to the `inviteId` you get on [Pareto Cloud](https://cloud.paretosecurity.com/),
+      then Pareto Desktop acts as a read-only and push-only agent that sends the
+      status of checks to https://cloud.paretosecurity.com which makes
+      compliance people happy and your privacy intact.
     '';
     homepage = "https://github.com/ParetoSecurity/agent";
     license = lib.licenses.gpl3Only;
