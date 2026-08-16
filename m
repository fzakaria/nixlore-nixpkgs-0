From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] lib.options: URI percent-encode JSON pointer fragment references in optionToDoc
Date: Sun, 16 Aug 2026 16:10:59 +0000
Message-ID: <553364.patch.45c16e7fb727@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/45c16e7fb72786bd5ec045f9f82b65ed58949c52
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 3 ++-
 lib/tests/misc.nix | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index a8d5a83387a9..4daa2ef97ed4 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -41,6 +41,7 @@ let
   inherit (lib.strings)
     concatMapStrings
     concatStringsSep
+    escapeURL
     hasInfix
     hasPrefix
     isStringLike
@@ -715,7 +716,7 @@ rec {
 
   flattenAnyOf = list: unique (concatMap (s: if s ? anyOf then flattenAnyOf s.anyOf else [ s ]) list);
 
-  escapeJsonPointer = replaceStrings [ "~" "/" ] [ "~0" "~1" ];
+  escapeJsonPointer = s: escapeURL (replaceStrings [ "~" "/" ] [ "~0" "~1" ] s);
 
   typeToSchema' =
     seen: type: subDocs:
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f765da1e0e4e..e79841ae2f7c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3781,7 +3781,7 @@ runTests {
     expected = {
       hasSchema = true;
       hasDefs = true;
-      treeRef = "#/$defs/JSON value";
+      treeRef = "#/$defs/JSON%20value";
       treeNixType = "JSON value";
       slashTreeRef = "#/$defs/tree~1node";
       slashTreeNixType = "tree/node";
