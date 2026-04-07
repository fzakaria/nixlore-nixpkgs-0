From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] nixos/etc-activation: use 'or false' for userborn/sysusers reads
Date: Tue, 07 Apr 2026 18:19:56 +0000
Message-ID: <507676.patch.7222e2bf6867@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/7222e2bf6867f3d92bd80bdf5a8cafc8a818b46f
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same guards as nixos/nixos-init — etc-activation's overlay assertion
reads services.userborn.enable and systemd.sysusers.enable.
---
 nixos/modules/system/etc/etc-activation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index bb4f1a6ce382..252d2c5173cf 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -28,7 +28,7 @@
         {
           assertion =
             (!config.system.etc.overlay.mutable)
-            -> (config.systemd.sysusers.enable || config.services.userborn.enable);
+            -> ((config.systemd.sysusers.enable or false) || (config.services.userborn.enable or false));
           message = "`!system.etc.overlay.mutable` requires `systemd.sysusers.enable` or `services.userborn.enable`";
         }
         {
