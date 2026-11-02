From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nixos/amazon-image: put xen-blkfront in the initrd
Date: Mon, 02 Nov 2026 17:25:21 +0000
Message-ID: <582325.patch.5ed12b21723b@nixpkgs.nixlore.dev>
In-Reply-To: <582325@nixpkgs.nixlore.dev>
References: <582325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582325/commits/5ed12b21723b87eabbb2b910ec77a6817873995a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd initrd only contains listed modules, so Xen instance types
could not find their root disk. See NixOS/amis#376.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/virtualisation/amazon-image.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index a66687e3b36e..2388b03124a0 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -57,7 +57,11 @@ in
     boot.extraModulePackages = [
       config.boot.kernelPackages.ena
     ];
-    boot.initrd.availableKernelModules = [ "nvme" ];
+    boot.initrd.availableKernelModules = [
+      "nvme"
+    ]
+    # Xen instance types, such as t2, need it to find the root disk.
+    ++ lib.optional pkgs.stdenv.hostPlatform.isx86 "xen-blkfront";
     boot.kernelParams =
       let
         # Amazon recommends setting this to the highest possible value for a good EBS
