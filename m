From: "Mikilio" <official.mikilio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/rosec: init module
Date: Tue, 12 May 2026 17:05:57 +0000
Message-ID: <519494.patch.451af617f311@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494/commits/451af617f3119b4136c3b32d326b3dd198f8076e
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a module for the rosec secrets daemon, a multi-provider
implementation of the freedesktop.org Secret Service API, as an
alternative to GNOME Keyring.

https://github.com/jmylchreest/rosec
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/security/rosec.nix     | 28 +++++++++++++++++++
 3 files changed, 31 insertions(+)
 create mode 100644 nixos/modules/services/security/rosec.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 97a2961d1870..672c8de5d850 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -88,6 +88,8 @@
 
 - [OO7](https://github.com/linux-credentials/oo7) is a desktop-agnostic Secret Service provider. Available as [services.oo7](#opt-services.oo7.enable)
 
+- [rosec](https://github.com/jmylchreest/rosec), a secrets daemon implementing the freedesktop.org Secret Service API with modular backend providers. It can automatically unlock the user's vault on login via PAM. Available as [services.rosec](#opt-services.rosec.enable).
+
 - [NordVPN](https://github.com/NordSecurity/nordvpn-linux), a NordVPN client for linux. Available as [services.nordvpn](options.html#opt-services.nordvpn.enable).
 
 - [RNSD](https://reticulum.network/), the Reticulum Network Stack Daemon. It provides a secure and efficient way to communicate over the Reticulum Network. Available as [services.rnsd](#opt-services.rnsd.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 112eeb651005..71ddebc59382 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1574,6 +1574,7 @@
   ./services/security/physlock.nix
   ./services/security/pocket-id.nix
   ./services/security/reaction.nix
+  ./services/security/rosec.nix
   ./services/security/shibboleth-sp.nix
   ./services/security/sks.nix
   ./services/security/spire/agent.nix
diff --git a/nixos/modules/services/security/rosec.nix b/nixos/modules/services/security/rosec.nix
new file mode 100644
index 000000000000..9386e7c21bef
--- /dev/null
+++ b/nixos/modules/services/security/rosec.nix
@@ -0,0 +1,28 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.rosec;
+in
+{
+  options.services.rosec = {
+    enable = lib.mkEnableOption "rosec, a secrets daemon implementing the freedesktop.org Secret Service API";
+
+    package = lib.mkPackageOption pkgs "rosec" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.dbus.packages = [ cfg.package ];
+
+    systemd.packages = [ cfg.package ];
+
+    xdg.portal.extraPortals = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ mikilio ];
+}
