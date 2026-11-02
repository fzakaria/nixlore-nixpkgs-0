From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/btrfs-assistant: init module
Date: Mon, 02 Nov 2026 22:58:45 +0000
Message-ID: <582450.patch.e2dbdb67c48b@nixpkgs.nixlore.dev>
In-Reply-To: <582450@nixpkgs.nixlore.dev>
References: <582450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582450/commits/e2dbdb67c48b79f89475b4d5e02d792e25530a9b
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   | 11 +++++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/btrfs-assistant.nix    | 30 +++++++++++++++++++
 3 files changed, 42 insertions(+)
 create mode 100644 nixos/modules/programs/btrfs-assistant.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ea2fd743ac31..3ef20c1c408b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,17 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Enable [Btrfs Assistant](#opt-programs.btrfs-assistant.enable):
+
+  ```nix
+  {
+    programs.btrfs-assistant.enable = true;
+  }
+  ```
+
+  Btrfs Assistant is a GUI for managing Btrfs subvolumes and Snapper snapshots.
+  It needs a root helper that the system bus starts on demand. The module registers the helper, its systemd unit and its polkit actions.
+
 - Enable [Dux Calendar](#opt-programs.dux-calendar.enable):
 
   ```nix
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e2edab7ec4b3..5560d3446a0c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -185,6 +185,7 @@
   ./programs/bcc.nix
   ./programs/benchexec.nix
   ./programs/browserpass.nix
+  ./programs/btrfs-assistant.nix
   ./programs/btrfs-heatmap.nix
   ./programs/calls.nix
   ./programs/captive-browser.nix
diff --git a/nixos/modules/programs/btrfs-assistant.nix b/nixos/modules/programs/btrfs-assistant.nix
new file mode 100644
index 000000000000..4eb7d2e9287d
--- /dev/null
+++ b/nixos/modules/programs/btrfs-assistant.nix
@@ -0,0 +1,30 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.btrfs-assistant;
+in
+{
+  options.programs.btrfs-assistant = {
+    enable = lib.mkEnableOption "Btrfs Assistant, a GUI for managing Btrfs subvolumes and Snapper snapshots";
+
+    package = lib.mkPackageOption pkgs "btrfs-assistant" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # The GUI talks to a root helper that the system bus starts on demand
+    services.dbus.packages = [ cfg.package ];
+    systemd.packages = [ cfg.package ];
+
+    # The helper authorizes every request through polkit
+    security.polkit.enable = true;
+  };
+
+  meta.maintainers = with lib.maintainers; [ mirdukkkkk ];
+}
