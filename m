From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/netextender: init module
Date: Fri, 12 Sep 2025 13:35:11 +0000
Message-ID: <442374.patch.e26e01e189c4@nixpkgs.nixlore.dev>
In-Reply-To: <442374@nixpkgs.nixlore.dev>
References: <442374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442374/commits/e26e01e189c48e64cfbfb85987503485c2c91263
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/netextender.nix        | 38 +++++++++++++++++++
 3 files changed, 41 insertions(+)
 create mode 100644 nixos/modules/programs/netextender.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 848fa1eb9b52..5546d51a4266 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -114,6 +114,8 @@
 
 - [PairDrop](https://github.com/schlagmichdoch/pairdrop), a peer-to-peer file transfer web app. Available as [services.pairdrop](#opt-services.pairdrop.enable).
 
+- [SonicWall NetExtender](https://www.sonicwall.com), an enterprice VPN client. Available as [programs.netextender](#opt-programs.netextender.enable).
+
 - [SuiteNumérique Docs](https://github.com/suitenumerique/docs), a collaborative note taking, wiki and documentation web platform and alternative to Notion or Outline. Available as [services.lasuite-docs](#opt-services.lasuite-docs.enable).
 
 - [dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 457d7923fd63..cc3781a1a552 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -271,6 +271,7 @@
   ./programs/nbd.nix
   ./programs/nekoray.nix
   ./programs/neovim.nix
+  ./programs/netextender.nix
   ./programs/nethoscope.nix
   ./programs/nexttrace.nix
   ./programs/nh.nix
diff --git a/nixos/modules/programs/netextender.nix b/nixos/modules/programs/netextender.nix
new file mode 100644
index 000000000000..e46f8aabde4c
--- /dev/null
+++ b/nixos/modules/programs/netextender.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  config,
+  netextender,
+  ...
+}:
+
+let
+  cfg = config.programs.netextender;
+in
+
+{
+  options = {
+    programs.netextender = {
+      enable = lib.mkEnableOption "SonicWall NetExtender service";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ netextender ];
+
+    systemd.services.netextender = {
+      description = "SonicWall NetExtender service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Restart = "on-failure";
+        ExecStart = "${netextender}/bin/NEService";
+        KillMode = "process";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    JacoMalan1
+  ];
+}
