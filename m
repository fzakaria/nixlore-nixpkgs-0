From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] nixos/uvesafb: Switch to systemd stage 1
Date: Mon, 19 Oct 2026 04:21:47 +0000
Message-ID: <575840.patch.297e0b01839f@nixpkgs.nixlore.dev>
In-Reply-To: <575840@nixpkgs.nixlore.dev>
References: <575840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575840/commits/297e0b01839f55f8484913527aa30ddae3dbb86e
X-GitHub-Login: zowoq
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
