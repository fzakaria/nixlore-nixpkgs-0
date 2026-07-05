From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hardware/facter: enable tlp for laptops if power-profiles-daemon is disabled
Date: Sun, 05 Jul 2026 15:29:07 +0000
Message-ID: <538704.patch.850ee509e2dd@nixpkgs.nixlore.dev>
In-Reply-To: <538704@nixpkgs.nixlore.dev>
References: <538704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538704/commits/850ee509e2dd67029e9cc939b6a24823d7a392fd
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/facter/default.nix |  1 +
 nixos/modules/hardware/facter/laptop.nix  | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 nixos/modules/hardware/facter/laptop.nix

diff --git a/nixos/modules/hardware/facter/default.nix b/nixos/modules/hardware/facter/default.nix
index 0321c0316d06..5cff19783480 100644
--- a/nixos/modules/hardware/facter/default.nix
+++ b/nixos/modules/hardware/facter/default.nix
@@ -16,6 +16,7 @@
     ./firmware.nix
     ./graphics
     ./keyboard.nix
+    ./laptop.nix
     ./networking
     ./system.nix
     ./virtualisation.nix
diff --git a/nixos/modules/hardware/facter/laptop.nix b/nixos/modules/hardware/facter/laptop.nix
new file mode 100644
index 000000000000..1c78016bdd67
--- /dev/null
+++ b/nixos/modules/hardware/facter/laptop.nix
@@ -0,0 +1,11 @@
+{ config, lib, ... }:
+let
+  inherit (config.hardware.facter) report;
+in
+{
+  config =
+    lib.mkIf (config.hardware.facter.enable && report.hardware.system.form_factor == "laptop")
+      {
+        services.tlp.enable = lib.mkDefault (!config.services.power-profiles-daemon.enable);
+      };
+}
