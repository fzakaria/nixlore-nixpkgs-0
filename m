From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib.types.submoduleWith: use continuation passing
Date: Tue, 04 Aug 2026 18:58:20 +0000
Message-ID: <549252.patch.ceb46fa8adf0@nixpkgs.nixlore.dev>
In-Reply-To: <549252@nixpkgs.nixlore.dev>
References: <549252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549252/commits/ceb46fa8adf076502ab6ba7cf5b4cf92a66fe337
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index b5e8edf29626..a962a65aa87c 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1428,21 +1428,19 @@ rec {
       class ? null,
     }@attrs:
     let
-      allModules =
-        defs:
-        map (
-          { value, file }:
-          if isAttrs value && shorthandOnlyDefinesConfig then
-            {
-              _file = file;
-              config = value;
-            }
-          else
-            {
-              _file = file;
-              imports = [ value ];
-            }
-        ) defs;
+      allModules = map (
+        { value, file }:
+        if isAttrs value && shorthandOnlyDefinesConfig then
+          {
+            _file = file;
+            config = value;
+          }
+        else
+          {
+            _file = file;
+            imports = [ value ];
+          }
+      );
 
       base = evalModules {
         inherit class specialArgs;
