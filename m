From: "mitchmindtree" <mail@mitchellnordine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntsync: new module, enabled by default with Steam
Date: Mon, 04 May 2026 02:52:16 +0000
Message-ID: <516311.patch.ef01a62666e3@nixpkgs.nixlore.dev>
In-Reply-To: <516311@nixpkgs.nixlore.dev>
References: <516311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516311/commits/ef01a62666e3d2a799a1c88fe53c1ed6f53df0f9
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides a module for enabling ntsync, a Linux kernel driver that
emulates Windows NT synchronization primitives via /dev/ntsync. Used by
Wine/Proton (>= Proton 11) for better performance and compatibility than
the userspace esync/fsync alternatives.

Enables the module by default for Steam now that Proton 11 onwards
uses ntsync by default when available. This improves performance and
compatibility by default for some games.
---
 nixos/modules/hardware/ntsync.nix | 23 +++++++++++++++++++++++
 nixos/modules/module-list.nix     |  1 +
 nixos/modules/programs/steam.nix  |  5 +++++
 3 files changed, 29 insertions(+)
 create mode 100644 nixos/modules/hardware/ntsync.nix

diff --git a/nixos/modules/hardware/ntsync.nix b/nixos/modules/hardware/ntsync.nix
new file mode 100644
index 000000000000..56ff7dac34e9
--- /dev/null
+++ b/nixos/modules/hardware/ntsync.nix
@@ -0,0 +1,23 @@
+{ config, lib, ... }:
+{
+  options.hardware.ntsync.enable = lib.mkEnableOption ''
+    ntsync, a Linux kernel driver that emulates Windows NT
+    synchronization primitives via /dev/ntsync. Used by Wine/Proton
+    (>= Proton 11) for better performance and compatibility than the
+    userspace esync/fsync alternatives.
+
+    Requires Linux kernel 6.14 or newer
+  '';
+
+  config = lib.mkIf config.hardware.ntsync.enable {
+    assertions = [
+      {
+        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.14";
+        message = "hardware.ntsync requires kernel >= 6.14";
+      }
+    ];
+    boot.kernelModules = [ "ntsync" ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ mitchmindtree ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 74d4753a913b..10b0eec201b0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -98,6 +98,7 @@
   ./hardware/new-lg4ff.nix
   ./hardware/nfc-nci.nix
   ./hardware/nitrokey.nix
+  ./hardware/ntsync.nix
   ./hardware/onlykey/default.nix
   ./hardware/openrazer.nix
   ./hardware/opentabletdriver.nix
diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 2ae30243c432..3bee85a861fe 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -241,6 +241,11 @@ in
 
     hardware.steam-hardware.enable = true;
 
+    # ntsync is enabled by default if the module is available in Proton 11 onwards.
+    hardware.ntsync.enable = lib.mkDefault (
+      lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.14"
+    );
+
     environment.systemPackages = [
       cfg.package
       cfg.package.run
