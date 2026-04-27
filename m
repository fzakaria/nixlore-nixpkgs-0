From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] nixos/systemd/initrd: fix modprobe
Date: Mon, 27 Apr 2026 09:54:16 +0000
Message-ID: <513966.patch.24babe91828d@nixpkgs.nixlore.dev>
In-Reply-To: <513966@nixpkgs.nixlore.dev>
References: <513966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513966/commits/24babe91828d9cce5e35ee34ff9691223dda6275
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains the same fix as in d36077c0b686c91cea9d20edd58da632d4f28318 but
now for the initrd.

(cherry picked from commit 7fed7a400d3605d8a390607eaabda0fba00d900f)
---
 nixos/modules/system/boot/systemd/initrd.nix | 4 ++++
 nixos/tests/systemd-initrd-modprobe.nix      | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 53a73641f245..fc86edbc51b4 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -613,6 +613,10 @@ in
           ) cfg.automounts
         );
 
+      services."modprobe@" = lib.mkIf (config.system.build.kernel.config.isYes "MODULES") {
+        serviceConfig.ExecSearchPath = lib.makeBinPath [ cfg.package.kmod ];
+      };
+
       services.initrd-find-nixos-closure = lib.mkIf (!config.system.nixos-init.enable) {
         description = "Find NixOS closure";
 
diff --git a/nixos/tests/systemd-initrd-modprobe.nix b/nixos/tests/systemd-initrd-modprobe.nix
index 88237f5ab801..894de6e29ffd 100644
--- a/nixos/tests/systemd-initrd-modprobe.nix
+++ b/nixos/tests/systemd-initrd-modprobe.nix
@@ -18,6 +18,10 @@
     rtt = machine.succeed("cat /sys/module/tcp_hybla/parameters/rtt0")
     assert int(rtt) == 42, "Parameter should be respected for initrd kernel modules"
 
+    with subtest("modprobe@ services work"):
+      modprobe_service_status = machine.succeed("systemctl show --property ExecMainStatus modprobe@9pnet_virtio.service")
+      t.assertEqual("ExecMainStatus=0\n", modprobe_service_status)
+
     # Make sure it sticks in stage 2
     machine.switch_root()
     machine.wait_for_unit("multi-user.target")
