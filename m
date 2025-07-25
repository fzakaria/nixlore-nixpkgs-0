From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.types: add a `fileset` type
Date: Fri, 25 Jul 2025 11:41:30 +0000
Message-ID: <428293.patch.9c00c9af7150@nixpkgs.nixlore.dev>
In-Reply-To: <428293@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293/commits/9c00c9af715093c34830a873ba499b0fb42551d5
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 6b51f9254a00..1085c36cab01 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -66,6 +66,11 @@ let
     fixupOptionType
     mergeOptionDecls
     ;
+  inherit (lib.fileset)
+    isFileset
+    unions
+    empty
+    ;
 
   inAttrPosSuffix =
     v: name:
@@ -612,6 +617,15 @@ let
         };
       };
 
+      fileset = mkOptionType {
+        name = "fileset";
+        description = "fileset";
+        descriptionClass = "noun";
+        check = isFileset;
+        merge = loc: defs: unions (map (x: x.value) defs);
+        emptyValue.value = empty;
+      };
+
       # A package is a top-level store path (/nix/store/hash-name). This includes:
       # - derivations
       # - more generally, attribute sets with an `outPath` or `__toString` attribute
