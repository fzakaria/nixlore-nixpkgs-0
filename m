From: "fred21O4" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/images: replace use of pkgs.targetPlatform fixes eval warning when building sd-card image
Date: Wed, 30 Sep 2026 23:13:40 +0000
Message-ID: <568809.patch.184662a5afd8@nixpkgs.nixlore.dev>
In-Reply-To: <568809@nixpkgs.nixlore.dev>
References: <568809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568809/commits/184662a5afd84fd848af61052d716e9687d2c84f
X-GitHub-Login: fred21O4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/images.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index b8729e6e3e6a..6b38eb700607 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -46,7 +46,7 @@ let
     sd-card = {
       imports =
         let
-          module = ../. + "/installer/sd-card/sd-image-${pkgs.targetPlatform.qemuArch}.nix";
+          module = ../. + "/installer/sd-card/sd-image-${pkgs.stdenv.targetPlatform.qemuArch}.nix";
         in
         if builtins.pathExists module then
           [ module ]
