From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/polkit: allow devices: yubico and fprintd
Date: Tue, 01 Sep 2026 17:16:49 +0000
Message-ID: <558856.patch.c8068a405827@nixpkgs.nixlore.dev>
In-Reply-To: <558856@nixpkgs.nixlore.dev>
References: <558856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558856/commits/c8068a40582768ce6d73b798f62985a197eca463
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/polkit.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
index 94237502160e..841554ab5729 100644
--- a/nixos/modules/security/polkit.nix
+++ b/nixos/modules/security/polkit.nix
@@ -151,6 +151,17 @@ in
         # ~/.config/Yubico/u2f_keys (the default key file location)
         ProtectHome = "read-only";
       })
+      (mkIf config.security.pam.yubico.enable {
+        # Override upstream PrivateDevices=yes to allow access to /dev/hidraw*
+        PrivateDevices = false;
+        DeviceAllow = [ "char-hidraw rw" ];
+      })
+      (mkIf config.services.fprintd.enable {
+        # Override upstream PrivateDevices=yes to allow access to /dev/bus/usb/**
+        PrivateDevices = false;
+        DeviceAllow = [ "char-usb_device rw" ];
+        RestrictAddressFamilies = [ "AF_NETLINK" ];
+      })
       (mkIf config.security.pam.zfs.enable {
         PrivateDevices = false;
         DeviceAllow = [
