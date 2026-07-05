From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hardware/facter: blacklist `ath3k` module if redistributable firmware is disabled
Date: Sun, 05 Jul 2026 15:29:06 +0000
Message-ID: <538704.patch.4464485ec5db@nixpkgs.nixlore.dev>
In-Reply-To: <538704@nixpkgs.nixlore.dev>
References: <538704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538704/commits/4464485ec5dbd93b284ffff582494d6a63e940bb
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/bare-metal.nix | 11 +++++++++++
 nixos/modules/hardware/facter/default.nix    |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 nixos/modules/hardware/facter/bare-metal.nix

diff --git a/nixos/modules/hardware/facter/bare-metal.nix b/nixos/modules/hardware/facter/bare-metal.nix
new file mode 100644
index 000000000000..0070f78fec33
--- /dev/null
+++ b/nixos/modules/hardware/facter/bare-metal.nix
@@ -0,0 +1,11 @@
+{ config, lib, ... }:
+let
+  isBaremetal = config.hardware.facter.detected.virtualisation.none.enable;
+in
+{
+  config = lib.mkIf (config.hardware.facter.enable && isBaremetal) {
+    boot.blacklistedKernelModules = lib.optionals (!config.hardware.enableRedistributableFirmware) [
+      "ath3k"
+    ];
+  };
+}
diff --git a/nixos/modules/hardware/facter/default.nix b/nixos/modules/hardware/facter/default.nix
index 7174f4afe160..0321c0316d06 100644
--- a/nixos/modules/hardware/facter/default.nix
+++ b/nixos/modules/hardware/facter/default.nix
@@ -6,6 +6,7 @@
 {
   imports = [
     ./amd-cpu.nix
+    ./bare-metal.nix
     ./boot.nix
     ./bluetooth.nix
     ./camera
