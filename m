From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] nixos/etc-activation: use 'or false' for system.switch.enable read
Date: Tue, 07 Apr 2026 18:19:50 +0000
Message-ID: <507676.patch.fb223623c366@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/fb223623c36681a4ff13d89032137838e3ff61bf
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etc-activation.nix asserts kernel version for switchable systems.
system.switch.enable is defined in switchable-system.nix.
---
 nixos/modules/system/etc/etc-activation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index 6cff22a1c0c6..bb4f1a6ce382 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -33,7 +33,7 @@
         }
         {
           assertion =
-            (config.system.switch.enable)
+            (config.system.switch.enable or false)
             -> (lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.6");
           message = "switchable systems with `system.etc.overlay.enable` require a newer kernel, at least version 6.6";
         }
