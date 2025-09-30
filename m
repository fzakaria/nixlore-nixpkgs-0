From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/48] lib/types: refactor numbers.positive
Date: Tue, 30 Sep 2025 17:02:54 +0000
Message-ID: <447536.patch.d3402477cd1e@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/d3402477cd1e62e4cf8044c083e026ea836e3c19
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 8e1d1edaa821..27bf2dbafded 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -565,11 +565,6 @@ let
               }
             );
 
-          positive = addCheck number (x: x > 0) // {
-            name = "numberPositive";
-            description = "positive integer or floating point number, meaning >0";
-            descriptionClass = "nonRestrictiveClause";
-          };
           nonnegative = (addCheck number (x: x >= 0)).extend (
             final: prev: {
               name = "numberNonnegative";
@@ -577,6 +572,13 @@ let
               descriptionClass = "nonRestrictiveClause";
             }
           );
+          positive = (addCheck number (x: x > 0)).extend (
+            final: prev: {
+              name = "numberPositive";
+              description = "positive integer or floating point number, meaning >0";
+              descriptionClass = "nonRestrictiveClause";
+            }
+          );
         };
 
       str = mkOptionType {
