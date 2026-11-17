From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/amazon-image: only set up what the boot loader installer uses
Date: Tue, 17 Nov 2026 23:33:35 +0000
Message-ID: <589684.patch.550486177af2@nixpkgs.nixlore.dev>
In-Reply-To: <589684@nixpkgs.nixlore.dev>
References: <589684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589684/commits/550486177af289a04d7897eb7f26d4957c9a118e
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../maintainers/scripts/ec2/amazon-image.nix  | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 623e118d7ab9..69a488d78d2f 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -70,8 +70,10 @@ let
       # Set up /nix/var/nix and root's channel the way nixos-install does.
       mkdir -p nix-state/profiles
       ln -s ${toplevel} nix-state/profiles/system-1-link
-      # Limine shows its mtime as the build date.
-      touch -h -d "@$SOURCE_DATE_EPOCH" nix-state/profiles/system-1-link
+      ${optionalString limine.enable ''
+        # Limine shows its mtime as the build date.
+        touch -h -d "@$SOURCE_DATE_EPOCH" nix-state/profiles/system-1-link
+      ''}
       ln -s system-1-link nix-state/profiles/system
       ${optionalString config.nix.enable ''
         NIX_STATE_DIR=$PWD/nix-state ${lib.getExe' config.nix.package.out "nix-store"} --load-db \
@@ -94,12 +96,17 @@ let
 
       # Install the boot loader into the build directory, so the store holds no
       # extra copies of the kernel and initrd.
-      mkdir -p esp root/{etc,tmp}
-      ln -s ${config.environment.etc."os-release".source} root/etc/os-release
-      ${optionalString (config.environment.etc ? machine-id) ''
-        ln -s ${config.environment.etc.machine-id.source} root/etc/machine-id
-      ''}
+      mkdir -p esp root/tmp
       bwrapArgs=()
+      ${optionalString systemdBoot ''
+        # bootctl reads os-release.
+        mkdir -p root/etc
+        ln -s ${config.environment.etc."os-release".source} root/etc/os-release
+        ${optionalString (config.environment.etc ? machine-id) ''
+          ln -s ${config.environment.etc.machine-id.source} root/etc/machine-id
+        ''}
+        bwrapArgs+=(--setenv NIXOS_INSTALL_BOOTLOADER 1 --setenv SYSTEMD_RELAX_ESP_CHECKS 1)
+      ''}
       ${optionalString limineBios ''
         # postBuild installs the BIOS stages into the image, so give the
         # installer a scratch disk.
@@ -115,14 +122,14 @@ let
         --proc /proc \
         --dev /dev \
         "''${bwrapArgs[@]}" \
-        --setenv NIXOS_INSTALL_BOOTLOADER 1 \
-        --setenv SYSTEMD_RELAX_ESP_CHECKS 1 \
         --setenv NIX_REMOTE "dummy://" \
         --setenv TMPDIR /tmp \
         -- ${config.system.build.installBootLoader} ${toplevel}
 
-      # systemd-boot-random-seed.service writes a seed for each instance on first boot.
-      rm -f esp/loader/random-seed
+      ${optionalString systemdBoot ''
+        # systemd-boot-random-seed.service writes a seed for each instance on first boot.
+        rm -f esp/loader/random-seed
+      ''}
       echo "CopyFiles=$PWD/esp:/" >> repart.d/esp.conf
     '';
     postBuild = optionalString limineBios ''
