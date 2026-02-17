From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/clevis: Add back curl to extraBin
Date: Tue, 17 Feb 2026 07:32:50 +0000
Message-ID: <491314.patch.d2423a46ee26@nixpkgs.nixlore.dev>
In-Reply-To: <491314@nixpkgs.nixlore.dev>
References: <491314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491314/commits/d2423a46ee266f6c7a98b2c53ee20021e5b4987c
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts #382585, and fixes #490395.
---
 nixos/modules/system/boot/clevis.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
index be6615bbc439..9ac8496297f2 100644
--- a/nixos/modules/system/boot/clevis.nix
+++ b/nixos/modules/system/boot/clevis.nix
@@ -106,6 +106,7 @@ in
       systemd = {
         extraBin = lib.mkIf systemd.enable {
           clevis = "${cfg.package}/bin/clevis";
+          curl = "${pkgs.curl}/bin/curl";
         };
 
         storePaths = lib.mkIf systemd.enable [
