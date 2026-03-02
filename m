From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: fix paths inside compressed step files
Date: Mon, 02 Mar 2026 01:28:43 +0000
Message-ID: <495672.patch.21bfc50d78ac@nixpkgs.nixlore.dev>
In-Reply-To: <495672@nixpkgs.nixlore.dev>
References: <495672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495672/commits/21bfc50d78ac0d42dc2a91e269aa44d8ac2f24f6
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/libraries.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kicad/libraries.nix b/pkgs/by-name/ki/kicad/libraries.nix
index 5a4504e1120d..9dd439801019 100644
--- a/pkgs/by-name/ki/kicad/libraries.nix
+++ b/pkgs/by-name/ki/kicad/libraries.nix
@@ -28,7 +28,7 @@ let
 
       postInstall =
         lib.optionalString (name == "packages3d") ''
-          find $out -type f -name '*.step' | parallel 'stepreduce {} {} ${lib.optionalString compressStep "&& zip -9 {.}.stpZ {} && rm {}"}'
+          find $out -type f -name '*.step' | parallel 'stepreduce {} {} ${lib.optionalString compressStep "&& zip -j -9 {.}.stpZ {} && rm {}"}'
         ''
         + lib.optionalString ((name == "footprints") && compressStep) ''
           grep -rl '\.step' $out | xargs sed -i 's/\.step/.stpZ/g'
