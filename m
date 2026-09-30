From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.fixed-points.composeManyExtensions: beta reduce fold
Date: Wed, 30 Sep 2026 02:33:35 +0000
Message-ID: <568472.patch.7bd2aa7e0834@nixpkgs.nixlore.dev>
In-Reply-To: <568472@nixpkgs.nixlore.dev>
References: <568472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568472/commits/7bd2aa7e083498fee85532b68ce70de0ab90fc02
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index c80a7f72eba8..8fd3acb59813 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -409,7 +409,7 @@ rec {
     ```
     :::
   */
-  composeManyExtensions = lib.foldr (x: y: composeExtensions x y) (final: prev: { });
+  composeManyExtensions = lib.foldr composeExtensions (final: prev: { });
 
   /**
     Create an overridable, recursive attribute set. For example:
