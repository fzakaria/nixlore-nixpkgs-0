From: "Jake Park" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/mantle: init module
Date: Mon, 30 Nov 2026 03:55:33 +0000
Message-ID: <595357.patch.c500d71815f6@nixpkgs.nixlore.dev>
In-Reply-To: <595357@nixpkgs.nixlore.dev>
References: <595357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595357/commits/c500d71815f6f27234523858df0930b7a0a95de9
X-GitHub-Login: JakeHPark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install Mantle and allow inbound UDP traffic on port 56700 when enabled so Mantle can receive LIFX discovery replies.
---
 .../manual/release-notes/rl-2705.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/mantle.nix             | 24 +++++++++++++++++++
 3 files changed, 27 insertions(+)
 create mode 100644 nixos/modules/programs/mantle.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 805eb4ed11e9..d6a4cf219289 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [Mantle](https://github.com/samclane/mantle), a desktop application for discovering and controlling LIFX smart lights. Available as [programs.mantle](#opt-programs.mantle.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a1b6b75b83c3..2d2f613e4f4b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -275,6 +275,7 @@
   ./programs/librepods.nix
   ./programs/lix.nix
   ./programs/localsend.nix
+  ./programs/mantle.nix
   ./programs/mdevctl.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
diff --git a/nixos/modules/programs/mantle.nix b/nixos/modules/programs/mantle.nix
new file mode 100644
index 000000000000..a0cb1708b40b
--- /dev/null
+++ b/nixos/modules/programs/mantle.nix
@@ -0,0 +1,24 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.mantle;
+in
+{
+  options.programs.mantle = {
+    enable = lib.mkEnableOption "Mantle, a desktop application for controlling LIFX smart lights";
+
+    package = lib.mkPackageOption pkgs "mantle" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    networking.firewall.allowedUDPPorts = [ 56700 ];
+  };
+
+  meta.maintainers = [ lib.maintainers.JakeHPark ];
+}
