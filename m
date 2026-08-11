From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stdenv/make-derivation: throw on nested lists in derivations
Date: Tue, 11 Aug 2026 04:33:27 +0000
Message-ID: <551346.patch.74d06e033205@nixpkgs.nixlore.dev>
In-Reply-To: <551346@nixpkgs.nixlore.dev>
References: <551346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551346/commits/74d06e033205a312397b6dc0c222079d065aee3b
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 25 ++++++++-----------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 21d1c79848fd..4240ea7ebe60 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -14,7 +14,6 @@ let
     attrNames
     concatLists
     concatMap
-    concatMapStrings
     concatMapStringsSep
     concatStringsSep
     elem
@@ -486,31 +485,23 @@ let
           actualValue;
       outputs' = if separateDebugInfo' then outputs ++ [ "debug" ] else outputs;
 
-      checkDependencyList = checkDependencyList' [ ];
-      checkDependencyList' =
-        positions: name: deps:
+      checkDependencyList =
+        name: deps:
         if all isSingularDependency deps then
           deps
         else
-          # iterate again with the index if an invalid type was passed, or we
-          # need to recurse into a sublist. making sublists take longer is
-          # worth it, since nobody uses them and handling them makes normal
-          # dependencies slower
+          # iterate again with the index if an invalid type was passed
           seq (foldl' (
             index: dep:
             if isSingularDependency dep then
               index + 1
             else if isList dep then
-              warn
-                ''
-                  Dependency of package '${attrs.name or attrs.pname}' uses a nested list in attribute '${name}'.
-                  This is deprecated as of Nixpkgs release 26.05, and support will
-                  be removed in a future nixpkgs release.''
-                (seq (checkDependencyList' ([ index ] ++ positions) name dep) (index + 1))
+              throw ''
+                Dependency of package '${attrs.name or attrs.pname}' uses a nested list in attribute '${name}'.
+                Support for these is removed as of Nixpkgs release 26.11. Dependency lists should instead be
+                concatenated together using '++' or 'builtins.concatLists'.''
             else
-              throw "Dependency is not of a valid type: ${
-                concatMapStrings (ix: "element ${toString ix} of ") ([ index ] ++ positions)
-              }${name} for ${attrs.name or attrs.pname}"
+              throw "Dependency is not of a valid type: element ${toString index} of ${name} for ${attrs.name or attrs.pname}"
           ) 1 deps) deps;
     in
     if
