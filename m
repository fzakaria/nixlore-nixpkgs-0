From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/48] lib/types: refactor numbers.nonnegative
Date: Tue, 30 Sep 2025 17:02:53 +0000
Message-ID: <447536.patch.185ec2fb80c5@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/185ec2fb80c5f996a7ff0fd92ffa7f9fa501bf93
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index aae7a4246a28..8e1d1edaa821 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -565,16 +565,18 @@ let
               }
             );
 
-          nonnegative = addCheck number (x: x >= 0) // {
-            name = "numberNonnegative";
-            description = "nonnegative integer or floating point number, meaning >=0";
-            descriptionClass = "nonRestrictiveClause";
-          };
           positive = addCheck number (x: x > 0) // {
             name = "numberPositive";
             description = "positive integer or floating point number, meaning >0";
             descriptionClass = "nonRestrictiveClause";
           };
+          nonnegative = (addCheck number (x: x >= 0)).extend (
+            final: prev: {
+              name = "numberNonnegative";
+              description = "nonnegative integer or floating point number, meaning >=0";
+              descriptionClass = "nonRestrictiveClause";
+            }
+          );
         };
 
       str = mkOptionType {
