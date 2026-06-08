From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/btrfs-heatmap: init
Date: Mon, 08 Jun 2026 21:54:58 +0000
Message-ID: <529685.patch.377c1c1e33b8@nixpkgs.nixlore.dev>
In-Reply-To: <529685@nixpkgs.nixlore.dev>
References: <529685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529685/commits/377c1c1e33b87d1c51585325fe1d02f105a45922
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/btrfs-heatmap.nix      | 32 +++++++++++++++++++
 3 files changed, 35 insertions(+)
 create mode 100644 nixos/modules/programs/btrfs-heatmap.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e30c213f0bc0..bbd1d38cb09b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -28,6 +28,8 @@
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
 
+- [btrfs-heatmap](https://github.com/knorrie/btrfs-heatmap), setcap wrapper for `btrfs-heatmap` package, a visualizer of how a btrfs filesystem is using the underlying disk space of the block devices. Available as [programs.btrfs-heatmap](#opt-programs.btrfs-heatmap.enable)
+
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ac8d63ca0b10..e079c4bb3520 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -185,6 +185,7 @@
   ./programs/bcc.nix
   ./programs/benchexec.nix
   ./programs/browserpass.nix
+  ./programs/btrfs-heatmap.nix
   ./programs/calls.nix
   ./programs/captive-browser.nix
   ./programs/ccache.nix
diff --git a/nixos/modules/programs/btrfs-heatmap.nix b/nixos/modules/programs/btrfs-heatmap.nix
new file mode 100644
index 000000000000..1c6ef694cde6
--- /dev/null
+++ b/nixos/modules/programs/btrfs-heatmap.nix
@@ -0,0 +1,32 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+{
+  meta.maintainers = with lib.maintainers; [ sandarukasa ];
+
+  options = {
+    programs.btrfs-heatmap = {
+      enable = lib.mkEnableOption "btrfs-heatmap + setcap wrapper";
+      package = lib.mkPackageOption pkgs "btrfs-heatmap" { };
+    };
+  };
+
+  config =
+    let
+      cfg = config.programs.btrfs-heatmap;
+    in
+    lib.mkIf cfg.enable {
+      # for the man page
+      environment.systemPackages = [ cfg.package ];
+
+      security.wrappers.btrfs-heatmap = {
+        owner = config.users.users.root.name;
+        group = config.users.users.root.group;
+        capabilities = "cap_sys_admin+p";
+        source = lib.getExe cfg.package;
+      };
+    };
+}
