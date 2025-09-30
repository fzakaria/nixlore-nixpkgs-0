From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/48] lib/types: refactor strMatching
Date: Tue, 30 Sep 2025 17:02:30 +0000
Message-ID: <447536.patch.06997a2acdd7@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/06997a2acdd7a778f0ab944ec27c0cfce98f16fe
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 8610fea1e3f0..e80e140b7c97 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -599,20 +599,20 @@ let
           merge = loc: defs: lib.removeSuffix "\n" (merge loc defs);
         };
 
-      strMatching =
-        pattern:
-        mkOptionType {
+      strMatching = mkOptionType (
+        self: pattern: {
           name = "strMatching ${escapeNixString pattern}";
           description = "string matching the pattern ${pattern}";
           descriptionClass = "noun";
           check = x: str.check x && builtins.match pattern x != null;
           inherit (str) merge;
-          functor = defaultFunctor "strMatching" // {
-            type = payload: strMatching payload.pattern;
+          functor = defaultFunctor self // {
+            type = payload: self.__constructor__ payload.pattern;
             payload = { inherit pattern; };
             binOp = lhs: rhs: if lhs == rhs then lhs else null;
           };
-        };
+        }
+      );
 
       # Merge multiple definitions by concatenating them (with the given
       # separator between the values).
