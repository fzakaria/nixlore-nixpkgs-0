From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/48] lib/types: refactor ints.positive
Date: Tue, 30 Sep 2025 17:02:51 +0000
Message-ID: <447536.patch.818e08b4fa1b@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/818e08b4fa1b9a47d7b49c67ef2b166d1f1c45a4
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index c76b7a732896..284e02e20274 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -510,11 +510,6 @@ let
           */
           inherit between;
 
-          positive = addCheck types.int (x: x > 0) // {
-            name = "positiveInt";
-            description = "positive integer, meaning >0";
-            descriptionClass = "nonRestrictiveClause";
-          };
           unsigned = (addCheck types.int (x: x >= 0)).extend (
             final: prev: {
               name = "unsignedInt";
@@ -522,6 +517,13 @@ let
               descriptionClass = "nonRestrictiveClause";
             }
           );
+          positive = (addCheck types.int (x: x > 0)).extend (
+            final: prev: {
+              name = "positiveInt";
+              description = "positive integer, meaning >0";
+              descriptionClass = "nonRestrictiveClause";
+            }
+          );
           u8 = unsign 8 256;
           u16 = unsign 16 65536;
           # the biggest int Nix accepts is 2^63 - 1 (9223372036854775808)
