From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/comlsldd: init
Date: Sun, 28 Jun 2026 07:14:09 +0000
Message-ID: <536218.patch.0002b50f7049@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/0002b50f7049d118de97565d6930164e51171b9e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/comlsldd.nix  | 104 ++++++++++++++++++
 3 files changed, 107 insertions(+)
 create mode 100644 nixos/modules/services/hardware/comlsldd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 32f2bab23a62..578d279fa945 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -16,6 +16,8 @@
 
 - [Nezha](https://github.com/nezhahq/nezha), a self-hosted, lightweight server and website monitoring and O&M tool. Available as [services.nezha](#opt-services.nezha.enable).
 
+- [comlsldd](https://codeberg.org/Pandapip1/comlsldd), a daemon that exposes various devices (primarily EEGs) as LSL streams
+
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5d23788ca4a0..351d09feb7c5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -665,6 +665,7 @@
   ./services/hardware/bolt.nix
   ./services/hardware/brltty.nix
   ./services/hardware/buffyboard.nix
+  ./services/hardware/comlsldd.nix
   ./services/hardware/ddccontrol.nix
   ./services/hardware/deepcool-digital-linux.nix
   ./services/hardware/dell-bios-fan-control.nix
diff --git a/nixos/modules/services/hardware/comlsldd.nix b/nixos/modules/services/hardware/comlsldd.nix
new file mode 100644
index 000000000000..d8b0f3c01748
--- /dev/null
+++ b/nixos/modules/services/hardware/comlsldd.nix
@@ -0,0 +1,104 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  cfg = config.services.comlsldd;
+
+  generateEvenOddPortsFromRange =
+    from: range:
+    if range <= 0 then [ ] else [ from ] ++ (generateEvenOddPortsFromRange (from + 2) (range - 2));
+
+  portsToOpen =
+    let
+      portRange = if (cfg ? liblslConfig.ports.PortRange) then cfg.liblslConfig.ports.PortRange else 32;
+      multicastPort =
+        if (cfg ? liblslConfig.ports.MulticastPort) then cfg.liblslConfig.ports.MulticastPort else 16571;
+      basePort = if (cfg ? liblslConfig.ports.BasePort) then cfg.liblslConfig.ports.BasePort else 16572;
+    in
+    (generateEvenOddPortsFromRange multicastPort portRange)
+    ++ (generateEvenOddPortsFromRange basePort portRange);
+in
+{
+  options.services.comlsldd = {
+    enable = mkEnableOption "COMmon LSL Driver Daemon service";
+
+    package = mkPackageOption pkgs "comlsldd" { };
+
+    openFirewall = mkEnableOption "firewall rules to expose LSL";
+
+    liblslConfig = mkOption {
+      type = lib.types.attrs;
+      default = { };
+      description = ''
+        liblsl configuration options
+
+        See https://labstreaminglayer.readthedocs.io/info/lslapicfg.html for more information
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.comlsldd = {
+      inherit (cfg.package.meta) description;
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        RUST_LOG = mkDefault "info";
+        LSLAPICFG = pkgs.writers.writeTOML "lsl_api.cfg" cfg.liblslConfig;
+      };
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Type = "notify";
+
+        # Hardening
+        AmbientCapabilities = [ "CAP_SYS_NICE" ];
+        CapabilityBoundingSet = [ "CAP_SYS_NICE" ];
+        DynamicUser = true;
+        KeyringMode = "private";
+        ProtectHome = true;
+        ProcSubset = "pid";
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectClock = true;
+        PrivateDevices = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictAddressFamilies = [
+          # D-Bus
+          "AF_UNIX"
+          # LSL
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" ];
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = portsToOpen;
+      allowedUDPPorts = portsToOpen;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ pandapip1 ];
+}
