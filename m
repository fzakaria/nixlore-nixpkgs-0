From: "Scandiravian" <nixos@scandiravian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/facter: set amd_pstate when cppc is available
Date: Wed, 22 Apr 2026 14:38:59 +0000
Message-ID: <512393.patch.ef0a3add6225@nixpkgs.nixlore.dev>
In-Reply-To: <512393@nixpkgs.nixlore.dev>
References: <512393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512393/commits/ef0a3add6225400be4b0d489876849e8ebf290cb
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/cpu.nix     | 23 +++++++++++++++++++++++
 nixos/modules/hardware/facter/default.nix |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/modules/hardware/facter/cpu.nix

diff --git a/nixos/modules/hardware/facter/cpu.nix b/nixos/modules/hardware/facter/cpu.nix
new file mode 100644
index 000000000000..fb622f5b29e9
--- /dev/null
+++ b/nixos/modules/hardware/facter/cpu.nix
@@ -0,0 +1,23 @@
+{ lib, config, ... }:
+let
+  facterLib = import ./lib.nix lib;
+
+  cfg = config.hardware.facter;
+in
+{
+  options.hardware.facter.detected.cpu.amd = {
+    enable = lib.mkEnableOption "Enable the Facter AMD CPU module" // {
+      default = lib.hasAttrByPath [ "hardware" "cpu" ] cfg.report -> facterLib.hasAmdCpu cfg.report;
+      defaultText = "Enabled if the CPU vendor is `AuthenticAMD`.";
+    };
+
+    cppc = lib.mkEnableOption "Collaborative Processor Performance Control" // {
+      default = lib.all (cpu: lib.elem "cppc" cpu.features) cfg.report.hardware.cpu;
+      defaultText = "Enabled if the cpu supports Collaborative Processor Performance Control (`cppc`).";
+    };
+  };
+
+  config.hardware.cpu.amd = lib.mkIf cfg.detected.cpu.amd.enable {
+    pstate.enable = lib.mkDefault cfg.detected.cpu.amd.cppc;
+  };
+}
diff --git a/nixos/modules/hardware/facter/default.nix b/nixos/modules/hardware/facter/default.nix
index a748be44d411..d8a4d0cf81ee 100644
--- a/nixos/modules/hardware/facter/default.nix
+++ b/nixos/modules/hardware/facter/default.nix
@@ -8,6 +8,7 @@
     ./boot.nix
     ./bluetooth.nix
     ./camera
+    ./cpu.nix
     ./debug.nix
     ./disk.nix
     ./fingerprint
