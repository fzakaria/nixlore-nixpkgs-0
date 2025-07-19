From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] nixos/systemd: remove obsolete DefaultCPUAccounting option
Date: Sat, 19 Jul 2025 15:34:01 +0000
Message-ID: <426692.patch.231c14276631@nixpkgs.nixlore.dev>
In-Reply-To: <426692@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692/commits/231c14276631a2f9530c9af93f27616abd3bfb69
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is made uncondiotional in systemd 258 [1].
Earlier, it defaulted to true on kernels newer than 4.15,
which applies to all supported nixos kernels.
This means removing the option does not change behavior.

[1] https://github.com/systemd/systemd/commit/29da53dde32a0097134f6c3ba5fb5220dd6e5423
---
 nixos/modules/system/boot/systemd.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c1eb904134cf..c158f1bab429 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -425,13 +425,6 @@ in
       type = lib.types.submodule {
         freeformType = types.attrsOf unitOption;
         options = {
-          DefaultCPUAccounting = mkOption {
-            type = types.bool;
-            default = cfg.enableCgroupAccounting;
-            defaultText = lib.literalExpression "config.systemd.enableCgroupAccounting";
-            description = "Turn on CPU usage accounting";
-          };
-
           DefaultIOAccounting = mkOption {
             type = types.bool;
             default = cfg.enableCgroupAccounting;
