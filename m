From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/zeronet: update meta.maintainers
Date: Sun, 14 Sep 2025 09:26:59 +0000
Message-ID: <442867.patch.982ede410897@nixpkgs.nixlore.dev>
In-Reply-To: <442867@nixpkgs.nixlore.dev>
References: <442867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442867/commits/982ede4108972fad3e7f7e77f08039ebeaa78402
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inherit maintainers from zeronet package.
---
 nixos/modules/services/networking/zeronet.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
index d293aa05758f..fd85f29e300e 100644
--- a/nixos/modules/services/networking/zeronet.nix
+++ b/nixos/modules/services/networking/zeronet.nix
@@ -133,5 +133,7 @@ with lib;
     ] "Zeronet will log by default in /var/lib/zeronet")
   ];
 
-  meta.maintainers = with maintainers; [ Madouura ];
+  meta = {
+    inherit (pkgs.zeronet) maintainers;
+  };
 }
