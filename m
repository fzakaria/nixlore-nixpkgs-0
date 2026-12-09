From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: make less optional
Date: Wed, 09 Dec 2026 19:43:16 +0000
Message-ID: <599996.patch.561ef4c46452@nixpkgs.nixlore.dev>
In-Reply-To: <599996@nixpkgs.nixlore.dev>
References: <599996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599996/commits/561ef4c46452309f67282d229248536be640b2ba
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index b8ba4626a292..bf76a54ae4af 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -544,10 +544,12 @@ in
         pkgs.bashInteractive
       ];
       extraBin = {
-        less = "${pkgs.less}/bin/less";
         mount = "${cfg.package.util-linux}/bin/mount";
         umount = "${cfg.package.util-linux}/bin/umount";
         fsck = "${cfg.package.util-linux}/bin/fsck";
+      }
+      // lib.optionalAttrs (cfg.shell.enable && config.programs.less.enable) {
+        less = lib.getExe config.programs.less.package;
       };
 
       managerEnvironment.PATH = "/bin:/sbin";
