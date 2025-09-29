From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] nixos/tests/systemd-boot: use a valid machine-id
Date: Mon, 29 Sep 2025 13:15:17 +0000
Message-ID: <447173.patch.323ef6c123cc@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173/commits/323ef6c123cca6d60f827141ef6844c3ac1cfab3
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbus-broker (now the default since #512050) calls
sd_id128_get_machine() which returns -ENOMEDIUM for an
all-zero machine-id, causing it to crash-loop and the test
to hang on multi-user.target.
---
 nixos/tests/systemd-boot.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 3b205b20873d..1ccd09dcee6d 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -14,8 +14,10 @@ let
       boot.loader.efi.canTouchEfiVariables = true;
       environment.systemPackages = [ pkgs.efibootmgr ];
       system.switch.enable = true;
-      # Needed for machine-id to be persisted between reboots
-      environment.etc."machine-id".text = "00000000000000000000000000000000";
+      # Needed for machine-id to be persisted between reboots.
+      # Must be a valid (non-zero) ID, otherwise sd_id128_get_machine()
+      # returns -ENOMEDIUM and dbus-broker refuses to start.
+      environment.etc."machine-id".text = "1234567890abcdef1234567890abcdef\n";
     };
 
   commonXbootldr =
