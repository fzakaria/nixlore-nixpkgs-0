From: "Scandiravian" <nixos@scandiravian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/amd-pstate: init module
Date: Wed, 22 Apr 2026 14:38:58 +0000
Message-ID: <512393.patch.3b5d559484cd@nixpkgs.nixlore.dev>
In-Reply-To: <512393@nixpkgs.nixlore.dev>
References: <512393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512393/commits/3b5d559484cd4e8b206559e15f1c109461f11bee
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows configuring the performance control profile for AMD systems
---
 nixos/modules/hardware/cpu/amd-pstate.nix | 48 +++++++++++++++++++++++
 nixos/modules/module-list.nix             |  1 +
 2 files changed, 49 insertions(+)
 create mode 100644 nixos/modules/hardware/cpu/amd-pstate.nix

diff --git a/nixos/modules/hardware/cpu/amd-pstate.nix b/nixos/modules/hardware/cpu/amd-pstate.nix
new file mode 100644
index 000000000000..f6edc10153fe
--- /dev/null
+++ b/nixos/modules/hardware/cpu/amd-pstate.nix
@@ -0,0 +1,48 @@
+{ lib, config, ... }:
+let
+  inherit (lib) types;
+  cfg = config.hardware.cpu.amd.pstate;
+  kver = config.boot.kernelPackages.kernel.version;
+
+  kernel6_1To6_3 = (lib.versionAtLeast kver "6.1") && (lib.versionOlder kver "6.3");
+  kernel6_3OrLater = lib.versionAtLeast kver "6.3";
+in
+{
+  options.hardware.cpu.amd.pstate = {
+    enable = lib.mkEnableOption "AMD CPU performance control";
+
+    mode = lib.mkOption {
+      type = types.nullOr (
+        types.enum [
+          "active"
+          "passive"
+          "guided"
+        ]
+      );
+      default =
+        if kernel6_3OrLater then
+          "active"
+        else if kernel6_1To6_3 then
+          "passive"
+        else
+          null;
+
+      defaultText = "Dependent on the Linux kernel version";
+      description = ''
+        The different performance characteristics of `amd_pstate` modes are described here: https://www.kernel.org/doc/html/latest/admin-guide/pm/amd-pstate.html#amd-pstate-driver-operation-modes
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot = lib.mkMerge [
+      (lib.mkIf (cfg.mode == null) {
+        kernelParams = [ "initcall_blacklist=acpi_cpufreq_init" ];
+        kernelModules = [ "amd-pstate" ];
+      })
+      (lib.mkIf (cfg.mode != null) {
+        kernelParams = [ "amd_pstate=${cfg.mode}" ];
+      })
+    ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 774140f86d92..773a07588422 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -58,6 +58,7 @@
   ./hardware/coral.nix
   ./hardware/corectrl.nix
   ./hardware/cpu/amd-microcode.nix
+  ./hardware/cpu/amd-pstate.nix
   ./hardware/cpu/amd-ryzen-smu.nix
   ./hardware/cpu/amd-sev.nix
   ./hardware/cpu/intel-microcode.nix
