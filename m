From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wordpress: fix cross build
Date: Sat, 26 Sep 2026 06:09:25 +0000
Message-ID: <567068.patch.3847340ee10a@nixpkgs.nixlore.dev>
In-Reply-To: <567068@nixpkgs.nixlore.dev>
References: <567068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567068/commits/3847340ee10a806247e0a4c16317ef613947972b
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/wordpress.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
index 43119592e972..39c3402494c8 100644
--- a/nixos/modules/services/web-apps/wordpress.nix
+++ b/nixos/modules/services/web-apps/wordpress.nix
@@ -96,7 +96,7 @@ let
           require_once(ABSPATH . 'wp-settings.php');
         ?>
       '';
-      checkPhase = "${pkgs.php}/bin/php --syntax-check $target";
+      checkPhase = "${pkgs.buildPackages.php}/bin/php --syntax-check $target";
     };
 
   mkPhpValue =
