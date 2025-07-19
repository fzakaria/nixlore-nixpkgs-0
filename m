From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] nixos/systemd: remove obsolete DefaultBlockIOAccounting option
Date: Sat, 19 Jul 2025 15:34:00 +0000
Message-ID: <426692.patch.f47b10076368@nixpkgs.nixlore.dev>
In-Reply-To: <426692@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692/commits/f47b100763688781069914595aaf9261d426672a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option is now being ignored by systemd,
so we do not need to explicitly define it.
---
 nixos/modules/system/boot/systemd.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c5317b1c40af..c1eb904134cf 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -439,13 +439,6 @@ in
             description = "Turn on Block I/O accounting.";
           };
 
-          DefaultBlockIOAccounting = mkOption {
-            type = types.bool;
-            default = cfg.enableCgroupAccounting;
-            defaultText = lib.literalExpression "config.systemd.enableCgroupAccounting";
-            description = "(Deprecated since systemd 252).";
-          };
-
           DefaultIPAccounting = mkOption {
             type = types.bool;
             default = cfg.enableCgroupAccounting;
