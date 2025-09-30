From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/48] lib/types: refactor ints.unsigned
Date: Tue, 30 Sep 2025 17:02:50 +0000
Message-ID: <447536.patch.aad9c6ed79b4@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/aad9c6ed79b44c9998155b939fc99d23e0c782c3
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index b217dc303db4..c76b7a732896 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -510,16 +510,18 @@ let
           */
           inherit between;
 
-          unsigned = addCheck types.int (x: x >= 0) // {
-            name = "unsignedInt";
-            description = "unsigned integer, meaning >=0";
-            descriptionClass = "nonRestrictiveClause";
-          };
           positive = addCheck types.int (x: x > 0) // {
             name = "positiveInt";
             description = "positive integer, meaning >0";
             descriptionClass = "nonRestrictiveClause";
           };
+          unsigned = (addCheck types.int (x: x >= 0)).extend (
+            final: prev: {
+              name = "unsignedInt";
+              description = "unsigned integer, meaning >=0";
+              descriptionClass = "nonRestrictiveClause";
+            }
+          );
           u8 = unsign 8 256;
           u16 = unsign 16 65536;
           # the biggest int Nix accepts is 2^63 - 1 (9223372036854775808)
