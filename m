From: "Matthew_Cash" <matthew@matthew-cash.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/hyperv: use udev to disable IO scheduler for virtual disks
Date: Tue, 02 Dec 2025 20:30:24 +0000
Message-ID: <467257.patch.fec8bcaa76d7@nixpkgs.nixlore.dev>
In-Reply-To: <467257@nixpkgs.nixlore.dev>
References: <467257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467257/commits/fec8bcaa76d7196e5c04e47c0eebfa9b014cfd6d
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "elevator=..." kernel cmdline option was removed back in 5.4 it only shows a warning now

Using udev also makes more sense, only explicitly disabling the scheduler for virtual disks
---
 nixos/modules/virtualisation/hyperv-guest.nix | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
index 80634c6d72d5..6c47326ef6c6 100644
--- a/nixos/modules/virtualisation/hyperv-guest.nix
+++ b/nixos/modules/virtualisation/hyperv-guest.nix
@@ -37,17 +37,13 @@ in
       ];
 
       initrd.availableKernelModules = [ "hyperv_keyboard" ];
-
-      kernelParams = [
-        "elevator=noop"
-      ];
     };
 
     environment.systemPackages = [ config.boot.kernelPackages.hyperv-daemons.bin ];
 
-    # enable hotadding cpu/memory
-    services.udev.packages = lib.singleton (
-      pkgs.writeTextFile {
+    services.udev.packages = [
+      # enable hotadding cpu/memory
+      (pkgs.writeTextFile {
         name = "hyperv-cpu-and-memory-hotadd-udev-rules";
         destination = "/etc/udev/rules.d/99-hyperv-cpu-and-memory-hotadd.rules";
         text = ''
@@ -57,8 +53,17 @@ in
           # CPU hotadd
           SUBSYSTEM=="cpu", ACTION=="add", DEVPATH=="/devices/system/cpu/cpu[0-9]*", TEST=="online", ATTR{online}=="0", ATTR{online}="1"
         '';
-      }
-    );
+      })
+
+      # disable IO scheduler for virtual disks
+      (pkgs.writeTextFile {
+        name = "hyperv-disable-vdisk-scheduler-udev-rules";
+        destination = "/etc/udev/rules.d/99-hyperv-disable-vdisk-scheduler.rules";
+        text = ''
+          SUBSYSTEM=="block", ACTION=="add|change", ENV{DEVTYPE}=="disk", KERNEL=="sd[a-z]*", ATTRS{vendor}=="Msft*", ATTRS{model}=="Virtual Disk*", ATTR{queue/scheduler}="none"
+        '';
+      })
+    ];
 
     systemd = {
       packages = [ config.boot.kernelPackages.hyperv-daemons.lib ];
