From: "luytan" <luytan@khora.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/cardwired: init
Date: Fri, 15 May 2026 16:53:02 +0000
Message-ID: <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
In-Reply-To: <520557@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557/commits/86c0b672fd117c59ae6170ae8baa028e78aa591e
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/hardware/cardwired.nix | 134 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/cardwire.nix                      |  65 +++++++++
 5 files changed, 203 insertions(+)
 create mode 100644 nixos/modules/services/hardware/cardwired.nix
 create mode 100644 nixos/tests/cardwire.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index a837dc7d2bd6..46c3e89ffa01 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -34,6 +34,8 @@
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
+- [Cardwire](https://github.com/OpenGamingCollective/cardwire), a GPU manager for Linux that uses eBPF+LSM hooks to control GPUs. Available as [services.cardwired](#opt-services.cardwired.enable).
+
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
 
 - [RomM](https://romm.app/), a self-hosted ROM manager and player. Available as [services.romm](#opt-services.romm.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3f6378485322..ce3b6529c0b6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -683,6 +683,7 @@
   ./services/hardware/bolt.nix
   ./services/hardware/brltty.nix
   ./services/hardware/buffyboard.nix
+  ./services/hardware/cardwired.nix
   ./services/hardware/ddccontrol.nix
   ./services/hardware/deepcool-digital-linux.nix
   ./services/hardware/dell-bios-fan-control.nix
diff --git a/nixos/modules/services/hardware/cardwired.nix b/nixos/modules/services/hardware/cardwired.nix
new file mode 100644
index 000000000000..a1c50905f7eb
--- /dev/null
+++ b/nixos/modules/services/hardware/cardwired.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    mkPackageOption
+    getExe'
+    ;
+  cfg = config.services.cardwired;
+  tomlFormat = pkgs.formats.toml { };
+in
+{
+  options.services.cardwired = {
+    enable = mkEnableOption "Cardwire eBPF-based GPU manager daemon";
+
+    package = mkPackageOption pkgs "cardwire" { };
+
+    settings = mkOption {
+      type = types.submodule {
+        options = {
+          auto_apply_gpu_state = mkOption {
+            type = types.bool;
+            default = true;
+            description = ''
+              Automatically restore GPU states on manual mode.
+            '';
+          };
+          experimental_nvidia_block = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Enable blocking specifics Nvidia files. This setting is experimental
+              because these files can be shared across multiple Nvidia GPUs.
+            '';
+          };
+          battery_auto_switch = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Automatically switch mode on AC power.
+            '';
+          };
+          battery_auto_switch_mode = mkOption {
+            type = types.enum [
+              "integrated"
+              "hybrid"
+              "manual"
+              "smart"
+            ];
+            default = "hybrid";
+            description = ''
+              The mode cardwire switches on AC power.
+            '';
+          };
+          external_display_auto_switch = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              Automatically make GPUs available for displays connected to dGPU-only ports.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration for {file}`/etc/cardwire.toml`
+        See <https://opengamingcollective.github.io/cardwire/getting-started/usage>
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.etc."cardwire/cardwire.toml".source = tomlFormat.generate "cardwire.toml" cfg.settings;
+
+    services.dbus.enable = true;
+    services.dbus.packages = [ cfg.package ];
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.cardwired = {
+      description = "Cardwire Daemon";
+
+      restartTriggers = [ config.environment.etc."cardwire/cardwire.toml".source ];
+
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "org.opengamingcollective.cardwire";
+        ExecStart = getExe' cfg.package "cardwired";
+        Restart = "on-failure";
+        RestartSec = "5s";
+        User = "root";
+        PrivateNetwork = true;
+        PrivateTmp = true;
+        ProtectHostname = true;
+        NoNewPrivileges = true;
+        ProtectClock = true;
+        ProtectSystem = "strict";
+        StateDirectory = "cardwire";
+        StateDirectoryMode = "0700";
+        ConfigurationDirectory = "cardwire";
+        ConfigurationDirectoryMode = "0700";
+        ProtectHome = "read-only";
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        UMask = "0077";
+        IPAddressDeny = "any";
+        CapabilityBoundingSet = [
+          "CAP_SYS_ADMIN"
+          "CAP_BPF"
+          "CAP_SYS_PTRACE"
+          "CAP_DAC_OVERRIDE"
+        ];
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d1264176df3e..ad80c111040e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -328,6 +328,7 @@ in
   calibre-server = import ./calibre-server.nix { inherit pkgs runTest; };
   calibre-web = runTest ./calibre-web.nix;
   canaille = runTest ./canaille.nix;
+  cardwire = runTest ./cardwire.nix;
   cassandra = runTest {
     imports = [ ./cassandra.nix ];
     _module.args.getPackage = pkgs: pkgs.cassandra;
diff --git a/nixos/tests/cardwire.nix b/nixos/tests/cardwire.nix
new file mode 100644
index 000000000000..24573dda5a4d
--- /dev/null
+++ b/nixos/tests/cardwire.nix
@@ -0,0 +1,65 @@
+{ pkgs, ... }:
+
+{
+  name = "cardwire";
+
+  nodes.machine =
+    { pkgs, lib, ... }:
+    {
+      services.cardwired.enable = true;
+      services.dbus.enable = true;
+
+      boot.kernelParams = [
+        "intel_iommu=on"
+        "iommu=pt"
+      ];
+
+      virtualisation.qemu.options = [
+        "-machine q35,accel=kvm,kernel-irqchip=split"
+        "-device intel-iommu,intremap=on,device-iotlb=on"
+        "-vga none"
+        "-device virtio-gpu-pci,id=igpu,max_outputs=2"
+        "-device virtio-gpu-pci,id=dgpu,max_outputs=1"
+      ];
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("default.target")
+    with subtest("Wait for boot and services"):
+        machine.wait_for_unit("multi-user.target")
+        machine.wait_for_unit("dbus.service")
+        machine.wait_for_unit("cardwired.service")
+
+    with subtest("Check for DRM Devices"):
+        dri_out = machine.succeed("ls -a /dev/dri")
+        assert "renderD128" in dri_out, "Missing DRM"
+        assert "card0" in dri_out, "Missing DRM"
+        assert "renderD129" in dri_out, "Missing DRM"
+        assert "card1" in dri_out, "Missing DRM"
+
+    with subtest("Ensure cardwire is started and dbus works"):
+        machine.wait_until_succeeds("cardwire help")
+
+    with subtest("Ensure files are present"):
+      machine.succeed("cat /etc/cardwire/cardwire.toml")
+      machine.succeed("cat /var/lib/cardwire/gpu_state.json")
+      machine.succeed("cat /var/lib/cardwire/mode.json")
+
+    with subtest("Switch to Integrated mode"):
+        assert "renderD128" in machine.succeed("cardwire list"), "Missing RenderD128 in cardwire"
+        machine.succeed("test -e /dev/dri/renderD129")
+        assert "Mode has been set to Integrated" in machine.succeed("cardwire set integrated")
+        machine.fail(": < /dev/dri/renderD129")
+        assert "integrated" in machine.succeed("cat /var/lib/cardwire/mode.json")
+
+    with subtest("Switchback to hybrid mode"):
+        assert "Mode has been set to Hybrid" in machine.succeed("cardwire set hybrid")
+        machine.succeed(": < /dev/dri/renderD129")
+        assert "hybrid" in machine.succeed("cat /var/lib/cardwire/mode.json")
+
+    with subtest("Try to block default gpu"):
+      cardwire_out = machine.fail("cardwire gpu 0 --block 2>&1")
+      assert "Per GPU block is only available on manual mode" in cardwire_out, "Default gpu got blocked"
+  '';
+}
