From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/48] lib/types: refactor numbers.between
Date: Tue, 30 Sep 2025 17:02:52 +0000
Message-ID: <447536.patch.eb500e2afb78@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/eb500e2afb78abe3ed9b30dcd975ff2e631631d0
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 284e02e20274..aae7a4246a28 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -558,11 +558,12 @@ let
           between =
             lowest: highest:
             assert lib.assertMsg (lowest <= highest) "numbers.between: lowest must be smaller than highest";
-            addCheck number (x: x >= lowest && x <= highest)
-            // {
-              name = "numberBetween";
-              description = "integer or floating point number between ${betweenDesc lowest highest}";
-            };
+            (addCheck number (x: x >= lowest && x <= highest)).extend (
+              final: prev: {
+                name = "numberBetween";
+                description = "integer or floating point number between ${betweenDesc lowest highest}";
+              }
+            );
 
           nonnegative = addCheck number (x: x >= 0) // {
             name = "numberNonnegative";
