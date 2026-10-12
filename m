From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/61] nixos/pymouth-tpm2-totp: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:56 +0000
Message-ID: <573038.patch.064b2b954d95@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/064b2b954d9592626c190ddd731c5eba92b423e7
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/plymouth-tpm2-totp.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth-tpm2-totp.nix b/nixos/modules/system/boot/plymouth-tpm2-totp.nix
index 2c688f82c6c2..ee54d25077e0 100644
--- a/nixos/modules/system/boot/plymouth-tpm2-totp.nix
+++ b/nixos/modules/system/boot/plymouth-tpm2-totp.nix
@@ -23,13 +23,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = config.boot.initrd.systemd.enable;
-        message = "boot.plymouth.tpm2-totp is only supported with boot.initrd.systemd.";
-      }
-    ];
-
     environment.systemPackages = [
       cfg.package
     ];
