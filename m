From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/images: use hostPlatform for picking sd-image module
Date: Sun, 05 Apr 2026 19:45:09 +0000
Message-ID: <507043.patch.efedca859cd0@nixpkgs.nixlore.dev>
In-Reply-To: <507043@nixpkgs.nixlore.dev>
References: <507043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507043/commits/efedca859cd06c6ceabd29a4593040bd43d22f8d
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/images.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index 6b38eb700607..6f34196ca8b2 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -46,7 +46,7 @@ let
     sd-card = {
       imports =
         let
-          module = ../. + "/installer/sd-card/sd-image-${pkgs.stdenv.targetPlatform.qemuArch}.nix";
+          module = ../. + "/installer/sd-card/sd-image-${pkgs.stdenv.hostPlatform.qemuArch}.nix";
         in
         if builtins.pathExists module then
           [ module ]
