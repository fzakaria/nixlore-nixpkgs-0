From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: improve implementation of `foldAttrs`
Date: Thu, 30 Jul 2026 15:46:55 +0000
Message-ID: <547436.patch.331c4cf6997c@nixpkgs.nixlore.dev>
In-Reply-To: <547436@nixpkgs.nixlore.dev>
References: <547436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547436/commits/331c4cf6997c480aee2575a8fd3c6333def3a6d5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d006ed79a2ae..14b1e014509b 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -832,9 +832,7 @@ rec {
   */
   foldAttrs =
     op: nul: list_of_attrs:
-    foldr (
-      n: a: foldr (name: o: o // { ${name} = op n.${name} (a.${name} or nul); }) a (attrNames n)
-    ) { } list_of_attrs;
+    mapAttrs (name: foldr op nul) (zipAttrs list_of_attrs);
 
   /**
     Recursively collect sets that verify a given predicate named `pred`
