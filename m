From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/virtualisation/*-image: use buildPackages in postVM scripts
Date: Sun, 29 Nov 2026 16:49:53 +0000
Message-ID: <595117.patch.b4602a872a07@nixpkgs.nixlore.dev>
In-Reply-To: <595117@nixpkgs.nixlore.dev>
References: <595117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595117/commits/b4602a872a0747f5bc0beb92c82dd11495fec459
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/azure-image.nix       |  4 ++--
 .../modules/virtualisation/digital-ocean-image.nix |  4 ++--
 .../virtualisation/google-compute-image.nix        |  2 +-
 nixos/modules/virtualisation/hyperv-image.nix      |  2 +-
 nixos/modules/virtualisation/linode-image.nix      |  2 +-
 nixos/modules/virtualisation/proxmox-image.nix     | 14 +++++++-------
 nixos/modules/virtualisation/virtualbox-image.nix  |  2 +-
 nixos/modules/virtualisation/vmware-image.nix      |  2 +-
 8 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
index c3580274b4a6..7017ae74c807 100644
--- a/nixos/modules/virtualisation/azure-image.nix
+++ b/nixos/modules/virtualisation/azure-image.nix
@@ -91,12 +91,12 @@ in
       # generating raw format and convert with subformat args afterwards
       format = "raw";
       postVM = ''
-        ${lib.getExe' pkgs.vmTools.qemu "qemu-img"} convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/${config.image.fileName}
+        ${lib.getExe' pkgs.buildPackages.vmTools.qemu "qemu-img"} convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/${config.image.fileName}
         rm $diskImage
       ''
       + lib.optionalString (cfg.diskSize == "auto") ''
         truncate -s +${cfg.additionalSpace} "$out/${config.image.fileName}"
-        ${lib.getExe' pkgs.cloud-utils "growpart"} "$out/${config.image.fileName}" 1
+        ${lib.getExe' pkgs.buildPackages.cloud-utils "growpart"} "$out/${config.image.fileName}" 1
       '';
       configFile = ./azure-config-user.nix;
 
diff --git a/nixos/modules/virtualisation/digital-ocean-image.nix b/nixos/modules/virtualisation/digital-ocean-image.nix
index 3d9fe52bb0db..1fe8a8a0e045 100644
--- a/nixos/modules/virtualisation/digital-ocean-image.nix
+++ b/nixos/modules/virtualisation/digital-ocean-image.nix
@@ -89,8 +89,8 @@ in
           let
             compress =
               {
-                "gzip" = "${pkgs.gzip}/bin/gzip";
-                "bzip2" = "${pkgs.bzip2}/bin/bzip2";
+                "gzip" = "${pkgs.buildPackages.gzip}/bin/gzip";
+                "bzip2" = "${pkgs.buildPackages.bzip2}/bin/bzip2";
               }
               .${cfg.compressionMethod};
           in
diff --git a/nixos/modules/virtualisation/google-compute-image.nix b/nixos/modules/virtualisation/google-compute-image.nix
index 305758756a38..429864d18226 100644
--- a/nixos/modules/virtualisation/google-compute-image.nix
+++ b/nixos/modules/virtualisation/google-compute-image.nix
@@ -114,7 +114,7 @@ in
       inherit (config.image) baseName;
       postVM = ''
         PATH=$PATH:${
-          with pkgs;
+          with pkgs.buildPackages;
           lib.makeBinPath [
             gnutar
             gzip
diff --git a/nixos/modules/virtualisation/hyperv-image.nix b/nixos/modules/virtualisation/hyperv-image.nix
index 8f77d384a9ba..cb900bb1569b 100644
--- a/nixos/modules/virtualisation/hyperv-image.nix
+++ b/nixos/modules/virtualisation/hyperv-image.nix
@@ -64,7 +64,7 @@ in
       name = cfg.vmDerivationName;
       baseName = config.image.baseName;
       postVM = ''
-        ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=dynamic -O vhdx $diskImage $out/${config.image.fileName}
+        ${pkgs.buildPackages.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=dynamic -O vhdx $diskImage $out/${config.image.fileName}
         rm $diskImage
       '';
       format = "raw";
diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
index 80aefbf54a36..e3a5a74a16a7 100644
--- a/nixos/modules/virtualisation/linode-image.nix
+++ b/nixos/modules/virtualisation/linode-image.nix
@@ -67,7 +67,7 @@ in
       # NOTE: Linode specifically requires images to be `gzip`-ed prior to upload
       # See: https://www.linode.com/docs/products/tools/images/guides/upload-an-image/#requirements-and-considerations
       postVM = ''
-        ${pkgs.gzip}/bin/gzip -${toString cfg.compressionLevel} -c -- $diskImage > \
+        ${pkgs.buildPackages.gzip}/bin/gzip -${toString cfg.compressionLevel} -c -- $diskImage > \
         $out/${config.image.fileName}
         rm $diskImage
       '';
diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 22113785c297..4b1174787dcc 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -218,7 +218,7 @@ with lib;
       virtio0Storage = builtins.head (builtins.split ":" cfg.qemuConf.virtio0);
       cfgFile =
         fileName: properties:
-        pkgs.writeTextDir fileName ''
+        pkgs.buildPackages.writeTextDir fileName ''
           # generated by NixOS
           ${lib.concatStrings (lib.mapAttrsToList cfgLine properties)}
           #qmdump#map:virtio0:drive-virtio0:${virtio0Storage}:raw:
@@ -235,7 +235,7 @@ with lib;
         let
           # Build qemu with PVE's patch that adds support for the VMA format
           vma =
-            (pkgs.qemu_kvm.override {
+            (pkgs.buildPackages.qemu_kvm.override {
               alsaSupport = false;
               pulseSupport = false;
               sdlSupport = false;
@@ -255,14 +255,14 @@ with lib;
                 # Check https://github.com/proxmox/pve-qemu/tree/master for the version
                 # of qemu and patch to use
                 version = "9.0.0";
-                src = pkgs.fetchurl {
+                src = pkgs.buildPackages.fetchurl {
                   url = "https://download.qemu.org/qemu-${version}.tar.xz";
                   hash = "sha256-MnCKxmww2MiSYz6paMdxwcdtWX1w3erSGg0izPOG2mk=";
                 };
                 patches = [
                   # Proxmox' VMA tool is published as a particular patch upon QEMU
                   "${
-                    pkgs.fetchFromGitHub {
+                    pkgs.buildPackages.fetchFromGitHub {
                       owner = "proxmox";
                       repo = "pve-qemu";
                       rev = "14afbdd55f04d250bd679ca1ad55d3f47cd9d4c8";
@@ -271,8 +271,8 @@ with lib;
                   }/debian/patches/pve/0027-PVE-Backup-add-vma-backup-format-code.patch"
                 ];
 
-                buildInputs = super.buildInputs ++ [ pkgs.libuuid ];
-                nativeBuildInputs = super.nativeBuildInputs ++ [ pkgs.perl ];
+                buildInputs = super.buildInputs ++ [ pkgs.buildPackages.libuuid ];
+                nativeBuildInputs = super.nativeBuildInputs ++ [ pkgs.buildPackages.perl ];
 
               });
         in
@@ -282,7 +282,7 @@ with lib;
               cfgFile "qemu-server.conf" (cfg.qemuConf // cfg.qemuExtraConf)
             }/qemu-server.conf drive-virtio0=$diskImage
           rm $diskImage
-          ${pkgs.zstd}/bin/zstd "${config.image.baseName}.vma"
+          ${pkgs.buildPackages.zstd}/bin/zstd "${config.image.baseName}.vma"
           mv "${config.image.fileName}" $out/
 
           mkdir -p $out/nix-support
diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index 25de9ac0ce86..3cb179677c6e 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -227,7 +227,7 @@ in
 
       postVM = ''
         export HOME=$PWD
-        export PATH=${pkgs.virtualbox}/bin:$PATH
+        export PATH=${pkgs.buildPackages.virtualbox}/bin:$PATH
 
         echo "converting image to VirtualBox format..."
         VBoxManage convertfromraw $diskImage disk.vdi
diff --git a/nixos/modules/virtualisation/vmware-image.nix b/nixos/modules/virtualisation/vmware-image.nix
index 19b4105edba2..9f9b3d7bffe1 100644
--- a/nixos/modules/virtualisation/vmware-image.nix
+++ b/nixos/modules/virtualisation/vmware-image.nix
@@ -75,7 +75,7 @@ in
       name = cfg.vmDerivationName;
       baseName = config.image.baseName;
       postVM = ''
-        ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o compat6=${boolToStr cfg.vmCompat6},subformat=${cfg.vmSubformat} -O vmdk $diskImage $out/${config.image.fileName}
+        ${pkgs.buildPackages.vmTools.qemu}/bin/qemu-img convert -f raw -o compat6=${boolToStr cfg.vmCompat6},subformat=${cfg.vmSubformat} -O vmdk $diskImage $out/${config.image.fileName}
         rm $diskImage
       '';
       format = "raw";
