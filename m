From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lib/generators/toINIWithGlobalSection: partially apply functions
Date: Fri, 09 Oct 2026 20:21:49 +0000
Message-ID: <572234.patch.c1a50c36ebc0@nixpkgs.nixlore.dev>
In-Reply-To: <572234@nixpkgs.nixlore.dev>
References: <572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572234/commits/c1a50c36ebc0d82849527618a0954a3541cfb1fa
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index fabb439946c8..5ed19cd987c7 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -336,21 +336,22 @@ rec {
   */
   toINIWithGlobalSection =
     {
-      mkSectionName ? (name: escape [ "[" "]" ] name),
+      mkSectionName ? escape [
+        "["
+        "]"
+      ],
       mkKeyValue ? mkKeyValueDefault { } "=",
       listsAsDuplicateKeys ? false,
     }:
+    let
+      toKeyValue' = toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; };
+      toINI' = toINI { inherit mkSectionName mkKeyValue listsAsDuplicateKeys; };
+    in
     {
       globalSection,
       sections ? { },
     }:
-    (
-      if globalSection == { } then
-        ""
-      else
-        (toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; } globalSection) + "\n"
-    )
-    + (toINI { inherit mkSectionName mkKeyValue listsAsDuplicateKeys; } sections);
+    (if globalSection == { } then "" else (toKeyValue' globalSection) + "\n") + (toINI' sections);
 
   /**
     Generate a git-config file from an attrset.
