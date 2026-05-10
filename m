From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib/types: add plistData
Date: Sun, 10 May 2026 11:28:49 +0000
Message-ID: <518660.patch.e4b1c17ce194@nixpkgs.nixlore.dev>
In-Reply-To: <518660@nixpkgs.nixlore.dev>
References: <518660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518660/commits/e4b1c17ce194cb7ecb25b58e38d6302643b6c391
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix                                        | 9 +++++++++
 nixos/doc/manual/development/option-types.section.md | 6 ++++++
 2 files changed, 15 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index f2c5f7897cdc..c0a7f797b306 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1043,6 +1043,15 @@ rec {
     merge = mergeEqualOption;
   };
 
+  # A value produced by `lib.generators.mkPlistData`
+  plistData = mkOptionType {
+    name = "plistData";
+    description = "plist <data> value";
+    descriptionClass = "noun";
+    check = x: x._type or null == "plistData" && isString (x.base64 or null);
+    merge = mergeEqualOption;
+  };
+
   uniq = unique { message = ""; };
 
   unique =
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index cc195abcc37b..068602e9ae34 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -270,6 +270,12 @@ Users must still be careful about how they reference these paths.
 :   A string wrapped using `lib.mkLuaInline`. Allows embedding lua expressions
     inline within generated lua. Multiple definitions cannot be merged.
 
+`types.plistData`
+
+:   A base64-encoded string wrapped using `lib.mkPlistData`. Allows embedding
+    binary data as a `<data>` element within generated plists. Multiple
+    definitions cannot be merged.
+
 ## Submodule types {#sec-option-types-submodule}
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
