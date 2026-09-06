From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/incus/virtual-machine: increase ESP to allow for >=10 kernels
Date: Sun, 06 Sep 2026 16:47:56 +0000
Message-ID: <560600.patch.7c9acd1d1834@nixpkgs.nixlore.dev>
In-Reply-To: <560600@nixpkgs.nixlore.dev>
References: <560600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560600/commits/7c9acd1d183477969c889fb56fe364d136e40ccb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus-virtual-machine.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/incus-virtual-machine.nix b/nixos/modules/virtualisation/incus-virtual-machine.nix
index 53d5c743ae5f..e87e6d23f494 100644
--- a/nixos/modules/virtualisation/incus-virtual-machine.nix
+++ b/nixos/modules/virtualisation/incus-virtual-machine.nix
@@ -61,7 +61,8 @@ in
             Type = "esp";
             Format = "vfat";
             Label = "ESP";
-            SizeMinBytes = "256M";
+            # support 10 kernels, assuming 50MB on x86 and 100MB on aarch64
+            SizeMinBytes = if pkgs.stdenv.hostPlatform.isx86 then "512M" else "1G";
           };
         };
         root = {
