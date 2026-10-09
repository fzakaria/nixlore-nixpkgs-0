From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lib/generators/toINI: partially apply functions
Date: Fri, 09 Oct 2026 20:21:48 +0000
Message-ID: <572234.patch.01efd5876b0e@nixpkgs.nixlore.dev>
In-Reply-To: <572234@nixpkgs.nixlore.dev>
References: <572234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572234/commits/01efd5876b0eb83ffe478e20ec57ffb45e3e1ba8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index d7097416fa82..fabb439946c8 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -247,26 +247,31 @@ rec {
     :::
   */
   toINI =
-    {
-      mkSectionName ? (name: escape [ "[" "]" ] name),
-      mkKeyValue ? mkKeyValueDefault { } "=",
-      listsAsDuplicateKeys ? false,
-    }:
-    attrsOfAttrs:
     let
       # map function to string for each key val
       mapAttrsToStringsSep =
         sep: mapFn: attrs:
         concatStringsSep sep (mapAttrsToList mapFn attrs);
+    in
+    {
+      mkSectionName ? escape [
+        "["
+        "]"
+      ],
+      mkKeyValue ? mkKeyValueDefault { } "=",
+      listsAsDuplicateKeys ? false,
+    }:
+    let
+      toKeyValue' = toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; };
       mkSection =
         sectName: sectValues:
         ''
           [${mkSectionName sectName}]
         ''
-        + toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; } sectValues;
+        + toKeyValue' sectValues;
     in
     # map input to ini sections
-    mapAttrsToStringsSep "\n" mkSection attrsOfAttrs;
+    mapAttrsToStringsSep "\n" mkSection;
 
   /**
     Generate an INI-style config file from an attrset
