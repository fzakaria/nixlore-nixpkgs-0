From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lib.types: inherit builtins to global scope
Date: Thu, 07 May 2026 22:58:59 +0000
Message-ID: <517843.patch.6c84f96a9690@nixpkgs.nixlore.dev>
In-Reply-To: <517843@nixpkgs.nixlore.dev>
References: <517843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517843/commits/6c84f96a9690bdc5682b3569da5c686de574ad36
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index f2c5f7897cdc..067f8c3465e2 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -6,6 +6,7 @@ let
   inherit (lib)
     elem
     flip
+    hasContext
     isAttrs
     isBool
     isDerivation
@@ -13,8 +14,9 @@ let
     isFunction
     isInt
     isList
-    isString
+    isPath
     isStorePath
+    isString
     throwIf
     toDerivation
     toList
@@ -653,10 +655,7 @@ rec {
       let
         res = mergeOneOption loc defs;
       in
-      if builtins.isPath res || (builtins.isString res && !builtins.hasContext res) then
-        toDerivation res
-      else
-        res;
+      if isPath res || (isString res && !hasContext res) then toDerivation res else res;
   };
 
   shellPackage = package // {
