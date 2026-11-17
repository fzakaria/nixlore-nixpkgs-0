From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/amazon-image: mount the ESP readable only by root
Date: Tue, 17 Nov 2026 23:33:36 +0000
Message-ID: <589684.patch.5454fe4c1c58@nixpkgs.nixlore.dev>
In-Reply-To: <589684@nixpkgs.nixlore.dev>
References: <589684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589684/commits/5454fe4c1c589eb7843d0fefc49bbae647da8d8d
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/virtualisation/amazon-image.nix | 4 ++++
 nixos/tests/ec2-image.nix                     | 1 +
 2 files changed, 5 insertions(+)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index e6a5d7de33d6..6ffa5307bed2 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -52,6 +52,10 @@ in
       lib.mkDefault {
         device = "/dev/disk/by-label/ESP";
         fsType = "vfat";
+        options = [
+          "fmask=0077"
+          "dmask=0077"
+        ];
       }
     );
 
diff --git a/nixos/tests/ec2-image.nix b/nixos/tests/ec2-image.nix
index c71dd7fd6d37..715df37ef1f9 100644
--- a/nixos/tests/ec2-image.nix
+++ b/nixos/tests/ec2-image.nix
@@ -306,6 +306,7 @@ in
           with subtest("Basic EC2 functionality"):
               machine.succeed("test -d /sys/firmware/efi")
               machine.succeed("findmnt ${imageCfg.boot.loader.efi.efiSysMountPoint}")
+              machine.succeed("test $(stat -c %a ${imageCfg.boot.loader.efi.efiSysMountPoint}) = 700")
               machine.succeed("findmnt / -o SIZE -n | grep -E '[0-9]+G'")
 
           with subtest("Store paths and profiles"):
