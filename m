From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/56] linux-builder-vz: persist Nix database
Date: Sat, 19 Sep 2026 18:28:16 +0000
Message-ID: <565007.patch.8e2dade8b293@nixpkgs.nixlore.dev>
In-Reply-To: <565007@nixpkgs.nixlore.dev>
References: <565007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565007/commits/8e2dade8b2931bb5c81a5de110bfb763cf6e22f5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise on reboot the builder "forgets" about any store paths present
under /nix/store that are not part of the initial registration.
---
 nixos/modules/virtualisation/vz-vm.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vz-vm.nix b/nixos/modules/virtualisation/vz-vm.nix
index 5d1fa1a23ae2..4011545e3df4 100644
--- a/nixos/modules/virtualisation/vz-vm.nix
+++ b/nixos/modules/virtualisation/vz-vm.nix
@@ -255,8 +255,9 @@ in
         };
       }
       // lib.optionalAttrs (!cfg.writableStoreUseTmpfs && vzCfg.diskImage != null) {
-        # Second disk, hence /dev/vdb: store image is always first.
-        "/nix/.rw-store" = lib.mkVMOverride {
+        # Second disk, hence /dev/vdb: store image is always first. Mount all of
+        # /nix so the Nix database persists together with the writable store.
+        "/nix" = lib.mkVMOverride {
           device = "/dev/vdb";
           fsType = "ext4";
           autoFormat = true;
