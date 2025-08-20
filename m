From: "Menken Philipp" <mepzbo@bosch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] nixos/virtualbox: Enable virtualbox guest additions module on aarch64
Date: Wed, 20 Aug 2025 16:39:29 +0000
Message-ID: <435318.patch.43023b9630f2@nixpkgs.nixlore.dev>
In-Reply-To: <435318@nixpkgs.nixlore.dev>
References: <435318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435318/commits/43023b9630f2de78ecd82bb60a765e5c44bde194
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-guest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
index 68731ddc1783..66b0aeb83c7a 100644
--- a/nixos/modules/virtualisation/virtualbox-guest.nix
+++ b/nixos/modules/virtualisation/virtualbox-guest.nix
@@ -104,7 +104,7 @@ in
       {
         assertions = [
           {
-            assertion = pkgs.stdenv.hostPlatform.isx86;
+            assertion = pkgs.stdenv.hostPlatform.isx86 || pkgs.stdenv.hostPlatform.isAarch64;
             message = "Virtualbox not currently supported on ${pkgs.stdenv.hostPlatform.system}";
           }
         ];
