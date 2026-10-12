From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/61] nixos/stage-1/secrets: Drop systemd stage 1 condition
Date: Mon, 12 Oct 2026 01:06:01 +0000
Message-ID: <573038.patch.8b01337a94c3@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/8b01337a94c3086d71983b9886489b6df2d82bac
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd-secrets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/initrd-secrets.nix b/nixos/modules/system/boot/systemd/initrd-secrets.nix
index 50bc45babe15..2443661fc529 100644
--- a/nixos/modules/system/boot/systemd/initrd-secrets.nix
+++ b/nixos/modules/system/boot/systemd/initrd-secrets.nix
@@ -6,7 +6,7 @@
 }:
 
 {
-  config = lib.mkIf (config.boot.initrd.enable && config.boot.initrd.systemd.enable) {
+  config = lib.mkIf config.boot.initrd.enable {
     # Copy secrets into the initrd if they cannot be appended
     boot.initrd.systemd.contents = lib.mkIf (!config.boot.loader.supportsInitrdSecrets) (
       lib.mapAttrs' (
