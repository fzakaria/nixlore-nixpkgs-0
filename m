From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/36] nixos/systemd-initrd: include the right fido_id binary in the initrd
Date: Sun, 18 Jan 2026 07:45:35 +0000
Message-ID: <481252.patch.326c1b9b1df7@nixpkgs.nixlore.dev>
In-Reply-To: <481252@nixpkgs.nixlore.dev>
References: <481252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481252/commits/326c1b9b1df706d13e9d644b164da02c0d53f230
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/fido2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/fido2.nix b/nixos/modules/system/boot/systemd/fido2.nix
index c43089f4d7c3..02b4a1389fba 100644
--- a/nixos/modules/system/boot/systemd/fido2.nix
+++ b/nixos/modules/system/boot/systemd/fido2.nix
@@ -24,7 +24,7 @@ in
       '')
     ];
     boot.initrd.systemd.storePaths = [
-      "${pkgs.systemd}/lib/udev/fido_id"
+      "${cfg.package}/lib/udev/fido_id"
       "${cfg.package}/lib/cryptsetup/libcryptsetup-token-systemd-fido2.so"
       "${pkgs.libfido2}/lib/libfido2.so.1"
     ];
