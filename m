From: "Mariappan Ramasamy" <1221719+nappairam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ubootRock3C: enable strictDeps
Date: Mon, 04 May 2026 13:56:03 +0000
Message-ID: <516516.patch.7c97a31684be@nixpkgs.nixlore.dev>
In-Reply-To: <516516@nixpkgs.nixlore.dev>
References: <516516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516516/commits/7c97a31684befa0cc98672e664ca1a88680d0534
X-GitHub-Login: nappairam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added for fixing failing CI: nixpkgs-vet (NPV-164)

buildUBoot does not enable strictDeps by default and the
existing ubootRock* packages predate the rule, so the new ubootRock3C
attribute trips the lint.

Set strictDeps = true on the ubootRock3C derivation only to keep blast
radius minimal.
---
 pkgs/misc/uboot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index f4557ab8dd3e..00d3e68107a3 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -794,6 +794,7 @@ in
   ubootRock3C = buildUBoot {
     defconfig = "rock-3c-rk3566_defconfig";
     extraMeta.platforms = [ "aarch64-linux" ];
+    strictDeps = true;
     env = {
       BL31 = "${armTrustedFirmwareRK3568}/bl31.elf";
       ROCKCHIP_TPL = rkbin.TPL_RK3566;
