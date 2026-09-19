From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/56] vz-vm: factor guest filesystem layout
Date: Sat, 19 Sep 2026 18:28:22 +0000
Message-ID: <565007.patch.7b9d19f734d6@nixpkgs.nixlore.dev>
In-Reply-To: <565007@nixpkgs.nixlore.dev>
References: <565007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565007/commits/7b9d19f734d69bd38ed62fcd8fa099195e23c648
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6-sol medium
---
 .../virtualisation/vz-vm-file-systems.nix     | 34 +++++++++++++++++++
 nixos/modules/virtualisation/vz-vm.nix        | 32 +++--------------
 2 files changed, 39 insertions(+), 27 deletions(-)
 create mode 100644 nixos/modules/virtualisation/vz-vm-file-systems.nix

diff --git a/nixos/modules/virtualisation/vz-vm-file-systems.nix b/nixos/modules/virtualisation/vz-vm-file-systems.nix
new file mode 100644
index 000000000000..22811162e745
--- /dev/null
+++ b/nixos/modules/virtualisation/vz-vm-file-systems.nix
@@ -0,0 +1,34 @@
+{
+  diskImage,
+  lib,
+  sharedDirectories,
+  writableStoreUseTmpfs,
+}:
+
+{
+  "/" = lib.mkVMOverride {
+    device = "tmpfs";
+    fsType = "tmpfs";
+    neededForBoot = true;
+    options = [ "mode=0755" ];
+  };
+}
+// lib.optionalAttrs (!writableStoreUseTmpfs && diskImage != null) {
+  # Second disk, hence /dev/vdb: store image is always first. Mount all of
+  # /nix so the Nix database persists together with the writable store.
+  "/nix" = lib.mkVMOverride {
+    device = "/dev/vdb";
+    fsType = "ext4";
+    autoFormat = true;
+    neededForBoot = true;
+  };
+}
+// lib.mapAttrs' (
+  _: share:
+  lib.nameValuePair share.target (
+    lib.mkVMOverride {
+      device = share.tag;
+      fsType = "virtiofs";
+    }
+  )
+) sharedDirectories
diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
index c993e4a267ff..c6fdc6e3a697 100644
--- a/nixos/modules/virtualisation/vz-vm.nix
+++ b/nixos/modules/virtualisation/vz-vm.nix
@@ -253,33 +253,11 @@ in
       ];
 
       # Override per entry and not as a whole: see note in vm-base.nix.
-      fileSystems = {
-        "/" = lib.mkVMOverride {
-          device = "tmpfs";
-          fsType = "tmpfs";
-          neededForBoot = true;
-          options = [ "mode=0755" ];
-        };
-      }
-      // lib.optionalAttrs (!cfg.writableStoreUseTmpfs && vzCfg.diskImage != null) {
-        # Second disk, hence /dev/vdb: store image is always first. Mount all of
-        # /nix so the Nix database persists together with the writable store.
-        "/nix" = lib.mkVMOverride {
-          device = "/dev/vdb";
-          fsType = "ext4";
-          autoFormat = true;
-          neededForBoot = true;
-        };
-      }
-      // lib.mapAttrs' (
-        _: share:
-        lib.nameValuePair share.target (
-          lib.mkVMOverride {
-            device = share.tag;
-            fsType = "virtiofs";
-          }
-        )
-      ) cfg.sharedDirectories;
+      fileSystems = import ./vz-vm-file-systems.nix {
+        inherit lib;
+        inherit (cfg) sharedDirectories writableStoreUseTmpfs;
+        diskImage = vzCfg.diskImage;
+      };
 
       # DHCP and DNS come from host NAT
       networking.useDHCP = lib.mkDefault true;
