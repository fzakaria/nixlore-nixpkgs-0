From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: fix enabling non-existent service
Date: Thu, 28 Aug 2025 10:24:43 +0000
Message-ID: <437869.patch.093cc7588631@nixpkgs.nixlore.dev>
In-Reply-To: <437869@nixpkgs.nixlore.dev>
References: <437869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437869/commits/093cc758863188d36a1b296b4c7a9681248ddd11
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This service doesn't exist when withBootLoader is false.

Fixes: 2c98ea1e3309 ("nixos/systemd: add upstream units for boot counting")
---
 nixos/modules/system/boot/systemd.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 153ee54cb4b2..26ee1c46caf4 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -107,15 +107,16 @@ let
     # Maintaining state across reboots.
     "systemd-random-seed.service"
   ]
-  ++ (optional cfg.package.withBootloader "systemd-boot-random-seed.service")
+  ++ optionals cfg.package.withBootloader [
+    "systemd-boot-random-seed.service"
+    "systemd-bless-boot.service"
+  ]
   ++ [
     "systemd-backlight@.service"
     "systemd-rfkill.service"
     "systemd-rfkill.socket"
 
-    # Boot counting
     "boot-complete.target"
-    "systemd-bless-boot.service"
 
     # Hibernate / suspend.
     "hibernate.target"
