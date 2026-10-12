From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/61] nixos/resolved: Drop systemd stage 1 assertion
Date: Mon, 12 Oct 2026 01:05:55 +0000
Message-ID: <573038.patch.04ea116260e5@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/04ea116260e5753cc32bbb12305e6d0d08b58d8b
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/resolved.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index b6ee65c56676..3e6ef4b0d43d 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -237,13 +237,6 @@ in
 
     (mkIf config.boot.initrd.services.resolved.enable {
 
-      assertions = [
-        {
-          assertion = config.boot.initrd.systemd.enable;
-          message = "'boot.initrd.services.resolved.enable' can only be enabled with systemd stage 1.";
-        }
-      ];
-
       boot.initrd.systemd = {
         contents = {
           "/etc/systemd/resolved.conf".text = resolvedConf;
