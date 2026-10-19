From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] nixos/clevis-luks-askpass: Drop systemd stage 1 assertion
Date: Mon, 19 Oct 2026 04:22:00 +0000
Message-ID: <575840.patch.9fcf1aed1ba4@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/9fcf1aed1ba4e57150b84274c51c300fa2f47dcc
X-GitHub-Login: zowoq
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
