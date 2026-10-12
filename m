From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/61] nixos/uvesafb: Switch to systemd stage 1
Date: Mon, 12 Oct 2026 01:05:44 +0000
Message-ID: <573038.patch.297e0b01839f@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/297e0b01839f55f8484913527aa30ddae3dbb86e
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/uvesafb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/uvesafb.nix b/nixos/modules/system/boot/uvesafb.nix
index 67850b422e3f..5375337cf9bb 100644
--- a/nixos/modules/system/boot/uvesafb.nix
+++ b/nixos/modules/system/boot/uvesafb.nix
@@ -40,7 +40,7 @@ in
   config = mkIf cfg.enable {
     boot.initrd = {
       kernelModules = [ "uvesafb" ];
-      extraFiles."/usr/v86d".source = cfg.v86d.package;
+      systemd.contents."/usr/v86d".source = cfg.v86d.package;
     };
 
     boot.kernelParams = [
