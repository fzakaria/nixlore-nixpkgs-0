From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: include the right fido_id binary in the initrd
Date: Fri, 16 Jan 2026 10:21:28 +0000
Message-ID: <480655.patch.326c1b9b1df7@nixpkgs.nixlore.dev>
In-Reply-To: <480655@nixpkgs.nixlore.dev>
References: <480655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480655/commits/326c1b9b1df706d13e9d644b164da02c0d53f230
X-GitHub-Login: r-vdp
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
