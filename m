From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/devolo-cockpit: init
Date: Tue, 18 Aug 2026 23:19:44 +0000
Message-ID: <554109.patch.0f6f65031812@nixpkgs.nixlore.dev>
In-Reply-To: <554109@nixpkgs.nixlore.dev>
References: <554109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554109/commits/0f6f650318128ce17c0e84afdc751a2f6807825d
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/devolo-cockpit.nix    | 33 +++++++++++++++++++
 nixos/tests/devolo-cockpit.nix                |  5 ++-
 4 files changed, 38 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/networking/devolo-cockpit.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 93116a7f4c20..dcc337a99851 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -135,6 +135,8 @@
 
 - [MinusPod](https://github.com/ttlequals0/MinusPod), a self-hosted server that removes ads from podcasts before you ever hit play. Available as [services.minuspod](#opt-services.minuspod.enable).
 
+- [devolo Cockpit](https://www.devolo.global/support/downloads/download/devolo-cockpit), a configuration utility and background network service daemon for devolo dLAN/Magic powerline devices. Available as [services.devolo-cockpit](#opt-services.devolo-cockpit.enable).
+
 - [Stump](https://www.stumpapp.dev/), a free and open source comics, manga and digital book server with OPDS support. Available as [services.stump](#opt-services.stump.enable).
 
 - [P2Pool](https://github.com/SChernykh/p2pool), a decentralized mining pool for Monero. Available as [services.p2pool](#opt-services.p2pool.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7256df13dcbf..904c294f1a36 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1230,6 +1230,7 @@
   ./services/networking/ddclient.nix
   ./services/networking/ddns-updater.nix
   ./services/networking/deconz.nix
+  ./services/networking/devolo-cockpit.nix
   ./services/networking/dhcpcd.nix
   ./services/networking/dnscache.nix
   ./services/networking/dnscrypt-proxy.nix
diff --git a/nixos/modules/services/networking/devolo-cockpit.nix b/nixos/modules/services/networking/devolo-cockpit.nix
new file mode 100644
index 000000000000..74e003c1542d
--- /dev/null
+++ b/nixos/modules/services/networking/devolo-cockpit.nix
@@ -0,0 +1,33 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.devolo-cockpit;
+in
+{
+  options.services.devolo-cockpit = {
+    enable = lib.mkEnableOption "devolo network service daemon for dLAN/Magic powerline adapters";
+
+    package = lib.mkPackageOption pkgs "devolo-cockpit" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.devolonetsvc = {
+      description = "devolo network service daemon";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      serviceConfig = {
+        ExecStart = lib.getExe' cfg.package "devolonetsvc";
+        Restart = "on-failure";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ malix ];
+}
diff --git a/nixos/tests/devolo-cockpit.nix b/nixos/tests/devolo-cockpit.nix
index 25f52951f030..7599d85dfbc7 100644
--- a/nixos/tests/devolo-cockpit.nix
+++ b/nixos/tests/devolo-cockpit.nix
@@ -15,13 +15,12 @@
       services.xserver.enable = true;
       test-support.displayManager.auto.user = "alice";
 
-      environment.systemPackages = [
-        pkgs.devolo-cockpit
-      ];
+      services.devolo-cockpit.enable = true;
     };
 
   testScript = ''
     start_all()
+    machine.wait_for_unit("devolonetsvc.service")
     machine.wait_for_x()
 
     # Test that devolo-cockpit starts in the user desktop session
