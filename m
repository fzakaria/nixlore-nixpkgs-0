From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] nixos/tests/ec2-image: add a resize variant
Date: Thu, 19 Nov 2026 21:21:56 +0000
Message-ID: <590611.patch.697d36e34b75@nixpkgs.nixlore.dev>
In-Reply-To: <590611@nixpkgs.nixlore.dev>
References: <590611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590611/commits/697d36e34b75616e1d11fc9bb154dcb4b5abdba4
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grows the disk and reboots, as after growing an EBS volume.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/tests/all-tests.nix |  4 ++++
 nixos/tests/ec2-image.nix | 21 +++++++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 40c3ba18ee30..d36e5e9778a9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -648,6 +648,10 @@ in
       verity = true;
     };
   };
+  ec2-image-resize = runTest {
+    imports = [ ./ec2-image.nix ];
+    _module.args.resize = true;
+  };
   ec2-image-root-growth = pkgs.callPackage ./ec2-image-root-growth.nix { };
   ec2-image-store-compression = pkgs.callPackage ./ec2-image-store-compression.nix { };
   ec2-image-systemd-boot = runTest {
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index 8caef4407ee6..63e66cd49f28 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -13,6 +13,7 @@
   firmware,
   perlless,
   verity,
+  resize,
   ...
 }:
 
@@ -140,6 +141,7 @@ in
   _module.args.firmware = lib.mkDefault "uefi";
   _module.args.perlless = lib.mkDefault false;
   _module.args.verity = lib.mkDefault false;
+  _module.args.resize = lib.mkDefault false;
 
   name =
     "ec2-image"
@@ -150,7 +152,8 @@ in
     + lib.optionalString (espSize != null) "-esp-${lib.toLower espSize}"
     + lib.optionalString (firmware == "bios") "-bios"
     + lib.optionalString perlless "-perlless"
-    + lib.optionalString verity "-verity";
+    + lib.optionalString verity "-verity"
+    + lib.optionalString resize "-resize";
   meta = {
     maintainers = with lib.maintainers; [
       roberth
@@ -185,6 +188,7 @@ in
       import subprocess
       import tempfile
 
+      RESIZE = ${if resize then "True" else "False"}
       QEMU_IMG = "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img"
 
       def partition_number(node):
@@ -312,7 +316,7 @@ in
               + " $QEMU_OPTS"
           )
 
-          return create_machine(start_command), metadata_dir
+          return create_machine(start_command), metadata_dir, disk_image
 
       store = "${store}"
       nix_enabled = ${if imageCfg.nix.enable then "True" else "False"}
@@ -342,7 +346,7 @@ in
       client_pubkey, client_private_key = generate_client_ssh_key()
 
       # Set up machine with client's public key in metadata service
-      machine, metadata_dir = setup_machine(temp_dir, client_pubkey)
+      machine, metadata_dir, disk_image = setup_machine(temp_dir, client_pubkey)
       user_data_path = os.path.join(metadata_dir, "1.0", "user-data")
 
       try:
@@ -531,7 +535,16 @@ in
                   assert fs_size > grown["size"] * 512 * 0.9, (fs_size, grown)
                   return fs_size
 
-              check_growth()
+              fs_size = check_growth()
+
+              if RESIZE:
+                  # As after growing the EBS volume and rebooting.
+                  machine.shutdown()
+                  subprocess.check_call([QEMU_IMG, "resize", disk_image, "12G"])
+                  machine.start()
+                  machine.wait_for_unit("multi-user.target")
+                  grown = check_growth()
+                  assert grown > fs_size + 1024**3, (fs_size, grown)
 
           with subtest("Store paths and profiles"):
               if nix_enabled:
