From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/48] lib/types: refactor loaOf
Date: Tue, 30 Sep 2025 17:02:42 +0000
Message-ID: <447536.patch.dd865ce40d50@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/dd865ce40d50864a2df4545d92ea3a05c125814a
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5e2af26377e4..779a536269cf 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -944,15 +944,16 @@ let
       # TODO: deprecate this in the future:
       loaOf =
         elemType:
-        types.attrsOf elemType
-        // {
-          name = "loaOf";
-          deprecationMessage =
-            "Mixing lists with attribute values is no longer"
-            + " possible; please use `types.attrsOf` instead. See"
-            + " https://github.com/NixOS/nixpkgs/issues/1800 for the motivation.";
-          nestedTypes.elemType = elemType;
-        };
+        (types.attrsOf elemType).extend (
+          final: prev: {
+            name = "loaOf";
+            deprecationMessage =
+              "Mixing lists with attribute values is no longer"
+              + " possible; please use `types.attrsOf` instead. See"
+              + " https://github.com/NixOS/nixpkgs/issues/1800 for the motivation.";
+            nestedTypes.elemType = elemType;
+          }
+        );
 
       attrTag = mkOptionType (
         self: tags':
