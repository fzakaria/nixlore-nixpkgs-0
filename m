From: "Anton Lydike" <me@antonlydike.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/fwupd: add missing lib.mkDefault for EspLocation
Date: Sat, 15 Aug 2026 22:26:01 +0000
Message-ID: <553136.patch.a1b280a969e4@nixpkgs.nixlore.dev>
In-Reply-To: <553136@nixpkgs.nixlore.dev>
References: <553136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553136/commits/a1b280a969e4ffa5a1eb3d0964021a9f7004ffd0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/fwupd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
index 9c0a9cedc4a7..3ff901e257d9 100644
--- a/nixos/modules/services/hardware/fwupd.nix
+++ b/nixos/modules/services/hardware/fwupd.nix
@@ -187,7 +187,7 @@ in
   config = lib.mkIf cfg.enable {
     # Disable test related plug-ins implicitly so that users do not have to care about them.
     services.fwupd.daemonSettings = {
-      EspLocation = config.boot.loader.efi.efiSysMountPoint;
+      EspLocation = lib.mkDefault config.boot.loader.efi.efiSysMountPoint;
     };
 
     environment.systemPackages = [ cfg.package ];
