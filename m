From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: drop redundant initrd-switch-root deps
Date: Wed, 09 Dec 2026 20:41:07 +0000
Message-ID: <600011.patch.8b23fa9cda89@nixpkgs.nixlore.dev>
In-Reply-To: <600011@nixpkgs.nixlore.dev>
References: <600011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600011/commits/8b23fa9cda89081c84979bb7ca3908989e25ad15
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index b8ba4626a292..fbe20aae5f84 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -799,11 +799,6 @@ in
       services.initrd-switch-root =
         if config.system.nixos-init.enable then
           {
-            path = [
-              cfg.package
-              cfg.package.util-linux
-              config.system.nixos-init.package
-            ];
             serviceConfig = {
               ExecStart = [
                 ""
