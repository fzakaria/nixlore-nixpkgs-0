From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/37] nixos/systemd: Use systemd-tpm2-clear.service only if withTpm2Units
Date: Wed, 04 Feb 2026 09:28:20 +0000
Message-ID: <486873.patch.22e8275ca3f9@nixpkgs.nixlore.dev>
In-Reply-To: <486873@nixpkgs.nixlore.dev>
References: <486873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486873/commits/22e8275ca3f9fa5f7b6c490655cffecbd52f3587
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move systemd-tpm2-clear.service so that it's conditional on
withTpm2Units. Fixes generateUnits build on MIPS.
---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index af394c17cabd..2d81b1bb3d44 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -167,6 +167,7 @@ let
   ++ lib.optionals cfg.package.withTpm2Units [
     "systemd-pcrlock@.service"
     "systemd-pcrlock.socket"
+    "systemd-tpm2-clear.service"
   ]
   ++ [
 
@@ -218,7 +219,6 @@ let
     "factory-reset.target"
     "systemd-factory-reset-request.service"
     "systemd-factory-reset-reboot.service"
-    "systemd-tpm2-clear.service"
   ]
   ++ cfg.additionalUpstreamSystemUnits;
 
