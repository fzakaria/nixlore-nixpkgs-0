From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openlogi: init module
Date: Thu, 05 Nov 2026 03:59:20 +0000
Message-ID: <583451.patch.c729bab1b82c@nixpkgs.nixlore.dev>
In-Reply-To: <583451@nixpkgs.nixlore.dev>
References: <583451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583451/commits/c729bab1b82c13b238391582459d0cdf08f2abf4
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/openlogi.nix           | 22 +++++++++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/openlogi.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ea2fd743ac31..063554b10d85 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -133,6 +133,8 @@
 
 - [VLC media player](https://www.videolan.org/), a free and open source cross-platform multimedia player. Available as [programs.vlc](#opt-programs.vlc.enable).
 
+- [OpenLogi](https://github.com/AprilNEA/OpenLogi), a local-first companion for Logitech HID++ peripherals. Available as [programs.openlogi](#opt-programs.openlogi.enable).
+
 - [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
 
 - [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5e77de96cb47..7059b485b586 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -305,6 +305,7 @@
   ./programs/oddjobd.nix
   ./programs/onlyoffice.nix
   ./programs/opengamepadui.nix
+  ./programs/openlogi.nix
   ./programs/openvpn3.nix
   ./programs/partition-manager.nix
   ./programs/passless.nix
diff --git a/nixos/modules/programs/openlogi.nix b/nixos/modules/programs/openlogi.nix
new file mode 100644
index 000000000000..4d93bdb86b39
--- /dev/null
+++ b/nixos/modules/programs/openlogi.nix
@@ -0,0 +1,22 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.openlogi;
+in
+{
+  options.programs.openlogi = {
+    enable = lib.mkEnableOption "OpenLogi, a local-first companion for Logitech HID++ peripherals";
+
+    package = lib.mkPackageOption pkgs "openlogi" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+  };
+}
