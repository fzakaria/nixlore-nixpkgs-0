From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iso-image: ensure `boot.loader.grub.enable` is disabled by default
Date: Fri, 01 Aug 2025 04:39:51 +0000
Message-ID: <430027.patch.7fd37352038c@nixpkgs.nixlore.dev>
In-Reply-To: <430027@nixpkgs.nixlore.dev>
References: <430027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430027/commits/7fd37352038c2400a59062e66fbd68a6ec2eedbe
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use `mkImageMediaOverride` to ensure that GRUB is actually disabled
if a user enables it using the default priority but still allows them to
enable it using `mkForce`.
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 35afdc3a3f76..e49159c5964f 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -865,7 +865,7 @@ in
 
     # Don't build the GRUB menu builder script, since we don't need it
     # here and it causes a cyclic dependency.
-    boot.loader.grub.enable = false;
+    boot.loader.grub.enable = lib.mkImageMediaOverride false;
 
     environment.systemPackages = [
       grubPkgs.grub2
