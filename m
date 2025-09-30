From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/48] lib/types: refactor separatedString
Date: Tue, 30 Sep 2025 17:02:31 +0000
Message-ID: <447536.patch.6175772f5fb7@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/6175772f5fb7d2564f95f699587c592e2f417410
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index e80e140b7c97..e53a9c61fa87 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -616,9 +616,8 @@ let
 
       # Merge multiple definitions by concatenating them (with the given
       # separator between the values).
-      separatedString =
-        sep:
-        mkOptionType rec {
+      separatedString = mkOptionType (
+        self: sep: {
           name = "separatedString";
           description =
             if sep == "" then
@@ -628,12 +627,13 @@ let
           descriptionClass = "noun";
           check = isString;
           merge = loc: defs: concatStringsSep sep (getValues defs);
-          functor = (defaultFunctor name) // {
+          functor = defaultFunctor self // {
+            type = payload: self.__constructor__ payload.sep;
             payload = { inherit sep; };
-            type = payload: types.separatedString payload.sep;
             binOp = lhs: rhs: if lhs.sep == rhs.sep then { inherit (lhs) sep; } else null;
           };
-        };
+        }
+      );
 
       lines = separatedString "\n";
       commas = separatedString ",";
