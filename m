From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/61] nixos/clevis-luks-askpass: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:57 +0000
Message-ID: <573038.patch.9fcf1aed1ba4@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/9fcf1aed1ba4e57150b84274c51c300fa2f47dcc
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/clevis-luks-askpass.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/system/boot/clevis-luks-askpass.nix b/nixos/modules/system/boot/clevis-luks-askpass.nix
index 417daaf4499c..cdc23f3bb9ac 100644
--- a/nixos/modules/system/boot/clevis-luks-askpass.nix
+++ b/nixos/modules/system/boot/clevis-luks-askpass.nix
@@ -34,13 +34,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion = config.boot.initrd.systemd.enable;
-        message = "clevis-luks-askpass requires boot.initrd.systemd.enable = true";
-      }
-    ];
-
     warnings =
       if
         cfg.useTang && !config.boot.initrd.network.enable && !config.boot.initrd.systemd.network.enable
