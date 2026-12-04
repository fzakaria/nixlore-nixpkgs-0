From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] nixos/image/repart-verity-store: ship /usr/bin/sh
Date: Fri, 04 Dec 2026 11:44:18 +0000
Message-ID: <597473.patch.4014f905c8b2@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/4014f905c8b2084b8920f2cd82ac26221764ce7e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/bin is now a symlink to usr/bin, and /usr is the read-only verity
partition. So /bin/sh can't be created at activation anymore and has
to be part of the image.
---
 nixos/modules/image/repart-verity-store.nix     | 17 ++++++++++++++++-
 .../appliance-repart-image-verity-store.nix     |  8 +++-----
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
index 600e436a165d..eae8279ffb3d 100644
--- a/nixos/modules/image/repart-verity-store.nix
+++ b/nixos/modules/image/repart-verity-store.nix
@@ -11,6 +11,12 @@ let
 
   verityMatchKey = "store";
 
+  # /usr is read-only, so /usr/bin/sh has to be in the image.
+  usrBin = pkgs.runCommand "verity-store-usr-bin" { } ''
+    mkdir -p $out
+    ln -s ${config.environment.binsh} $out/sh
+  '';
+
   # TODO: make these and other arch mappings available from systemd-lib for example
   partitionTypes = {
     usr =
@@ -89,6 +95,9 @@ in
       };
     };
 
+    environment.createBinSh = lib.mkDefault false;
+    environment.createUsrBinEnv = lib.mkDefault false;
+
     fileSystems."/nix/store" = lib.mkDefault {
       device = "/usr/nix/store";
       fsType = "none";
@@ -106,7 +115,13 @@ in
       };
       # dm-verity data partition that contains the nix store
       ${cfg.partitionIds.store} = {
-        storePaths = [ config.system.build.toplevel ];
+        storePaths = [
+          config.system.build.toplevel
+        ]
+        ++ lib.optional (config.environment.binsh != null) usrBin;
+        contents = lib.optionalAttrs (config.environment.binsh != null) {
+          "/bin".source = usrBin;
+        };
         repartConfig = {
           Type = lib.mkDefault partitionTypes.usr;
           Verity = "data";
diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index 163af42f48f5..b56954a57001 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -58,11 +58,6 @@
       boot.loader.grub.enable = false;
 
       system.image.id = "nixos-appliance";
-
-      # don't create /usr/bin/env
-      # this would require some extra work on read-only /usr
-      # and it is not a strict necessity
-      environment.createUsrBinEnv = false;
     };
 
   nodes.machine = {
@@ -104,6 +99,9 @@
           backing_device = machine.succeed("df --output=source /nix/store | tail -n1").strip()
           assert "/dev/mapper/usr" == backing_device, f"unexpected backing device: {backing_device}"
 
+        with subtest("/bin/sh comes from the image"):
+          machine.succeed("/bin/sh -c true")
+
       tmp_disk_machine = create_disk_image(
         "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img",
         "${nodes.machine.system.build.image}/${nodes.machine.image.filePath}",
