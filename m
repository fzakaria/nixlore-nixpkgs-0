From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/75] nixos/luks: lib.filterAttrs -> lib.removeAttrs
Date: Mon, 22 Sep 2025 23:30:54 +0000
Message-ID: <445357.patch.1c6432a6dd9a@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/1c6432a6dd9abff8365d6511bfda32d730c001ab
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 9c9c56f53f90..db0917b3d565 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -1246,7 +1246,7 @@ in
 
     boot.initrd.systemd.services =
       let
-        devicesWithClevis = filterAttrs (device: _: (hasAttr device clevis.devices)) luks.devices;
+        devicesWithClevis = removeAttrs luks.devices (attrNames clevis.devices);
       in
       mkIf (clevis.enable && systemd.enable) (
         (mapAttrs' (
