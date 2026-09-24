From: "Kellan Stevens" <github@kellanstevens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/unifi-endpoint: init
Date: Thu, 24 Sep 2026 11:06:49 +0000
Message-ID: <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
In-Reply-To: <566483@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483/commits/ba0bdf6f9cf09e5018cbd4b2d930008c04ae34bc
X-GitHub-Login: KellanStevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/unifi-endpoint.nix     | 89 +++++++++++++++++++
 3 files changed, 92 insertions(+)
 create mode 100644 nixos/modules/programs/unifi-endpoint.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b4f95457eef0..328b94022aa1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -38,6 +38,8 @@
 
 - [Cardwire](https://github.com/OpenGamingCollective/cardwire), a GPU manager for Linux that uses eBPF+LSM hooks to control GPUs. Available as [services.cardwired](#opt-services.cardwired.enable).
 
+- [UniFi Endpoint](https://ui.com/download/app/identity-desktop), Ubiquiti's UniFi Identity VPN and WiFi client. Available as [programs.unifi-endpoint](#opt-programs.unifi-endpoint.enable).
+
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
 
 - [udp514-journal](https://github.com/eworm-de/udp514-journal), a service to forward remote syslog messages to systemd-journal. Available as [services.udp514-journal](#opt-services.udp514-journal.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..6e765c7c3bcd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -352,6 +352,7 @@
   ./programs/tsm-client.nix
   ./programs/turbovnc.nix
   ./programs/udevil.nix
+  ./programs/unifi-endpoint.nix
   ./programs/upki.nix
   ./programs/usbtop.nix
   ./programs/vellum.nix
diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
new file mode 100644
index 000000000000..c96954934bfb
--- /dev/null
+++ b/nixos/modules/programs/unifi-endpoint.nix
@@ -0,0 +1,89 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.unifi-endpoint;
+in
+{
+  options.programs.unifi-endpoint = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to enable UniFi Endpoint, Ubiquiti's UniFi Identity VPN and WiFi client.
+
+        Installing a workspace CA certificate from the app does not work on
+        NixOS: the app calls `update-ca-certificates` or `update-ca-trust`,
+        and neither exists here. Add the certificate to the system trust
+        store through your configuration instead:
+
+        ```nix
+        security.pki.certificateFiles = [ ./workspace-ca.crt ];
+        ```
+
+        WiFi and wired 802.1X authentication from the app need
+        [](#opt-networking.networkmanager.enable).
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "unifi-endpoint" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.package
+      # The closed-source binaries run these by name. The privileged helper
+      # runs as root under pkexec, which resets PATH to /usr/sbin:/usr/bin:/sbin:/bin,
+      # so the tools have to be in the system profile rather than a wrapper's PATH.
+      pkgs.wireguard-tools # wg-quick
+      (lib.getBin pkgs.libsecret) # secret-tool
+      (lib.getBin pkgs.libnotify) # notify-send
+      (lib.getBin pkgs.xdg-utils) # xdg-open
+      (lib.getBin pkgs.glib) # gio, for mounting UniFi Drive shares
+    ];
+
+    # The executables, systemd units and polkit exec.path all hardcode
+    # /usr/lib/UniFi-Endpoint, and the daemon rejects any client whose
+    # /proc/<pid>/exe is not under it. A symlink would resolve to the store
+    # path, so the package has to be bind-mounted there. LazyUnmount lets
+    # switch-to-configuration swap in a new package while the app is running;
+    # a plain unmount fails with "target is busy".
+    systemd.mounts = [
+      {
+        description = "UniFi Endpoint at /usr/lib/UniFi-Endpoint";
+        what = "${cfg.package}/lib/UniFi-Endpoint";
+        where = "/usr/lib/UniFi-Endpoint";
+        type = "none";
+        options = "bind,ro";
+        wantedBy = [ "multi-user.target" ];
+        mountConfig.LazyUnmount = true;
+      }
+    ];
+
+    # The package ships a socket-activated user daemon that the GUI talks to.
+    # NixOS ignores [Install] sections in packaged units, so enable the socket
+    # here; this matches `systemctl --global enable` in upstream's postinst.
+    systemd.packages = [ cfg.package ];
+    systemd.user.sockets.UniFi-Endpoint-Daemon.wantedBy = [ "sockets.target" ];
+
+    # The daemon runs the privileged helper through pkexec. Upstream's rules
+    # let the active local session do so without a password prompt.
+    security.polkit.enable = true;
+    security.polkit.enablePkexecWrapper = true;
+    environment.etc."polkit-1/rules.d/50-unifi-endpoint.rules".source =
+      "${cfg.package}/etc/polkit-1/rules.d/50-unifi-endpoint.rules";
+
+    # Upstream ships this so NetworkManager ignores the wg-quick tunnel.
+    networking.networkmanager.unmanaged = [ "interface-name:ui-vpn" ];
+
+    # The privileged helper checks for this group before installing or
+    # removing a CA certificate; upstream's postinst creates it.
+    users.groups.unifi-endpoint = { };
+  };
+
+  meta.maintainers = with lib.maintainers; [ kellanstevens ];
+}
