From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] make-derivation: don't create null attributes instead of filtering them
Date: Fri, 28 Aug 2026 20:54:28 +0000
Message-ID: <557507.patch.0c3e5d99fe9f@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/0c3e5d99fe9f88eb0013452af459e2e1efb40215
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 0a65224af28e..306b28ccc838 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -20,7 +20,6 @@ let
     elem
     extendDerivation
     filter
-    filterAttrs
     foldl'
     getDev
     head
@@ -165,14 +164,18 @@ let
     # having to wait while nix builds a derivation that might not be used.
     # See also https://github.com/NixOS/nix/issues/4629
     {
-      ${if (attrs ? disallowedReferences) then "disallowedReferences" else null} =
+      ${if attrs ? disallowedReferences then "disallowedReferences" else null} =
         map unsafeDerivationToUntrackedOutpath attrs.disallowedReferences;
-      ${if (attrs ? disallowedRequisites) then "disallowedRequisites" else null} =
+      ${if attrs ? disallowedRequisites then "disallowedRequisites" else null} =
         map unsafeDerivationToUntrackedOutpath attrs.disallowedRequisites;
-      ${if (attrs ? allowedReferences) then "allowedReferences" else null} =
-        mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
-      ${if (attrs ? allowedRequisites) then "allowedRequisites" else null} =
-        mapNullable unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
+      ${
+        if attrs ? allowedReferences && attrs.allowedReferences != null then "allowedReferences" else null
+      } =
+        unsafeDerivationToUntrackedOutpath attrs.allowedReferences;
+      ${
+        if attrs ? allowedRequisites && attrs.allowedRequisites != null then "allowedRequisites" else null
+      } =
+        unsafeDerivationToUntrackedOutpath attrs.allowedRequisites;
     };
 in
 config:
@@ -857,9 +860,8 @@ let
           ${if __structuredAttrs then "outputChecks" else null} =
             let
               attrsOutputChecks = makeOutputChecks attrs;
-              attrsOutputChecksFiltered = filterAttrs (_: v: v != null) attrsOutputChecks;
             in
-            if !attrs ? outputChecks && (attrsOutputChecks == { } || attrsOutputChecksFiltered == { }) then
+            if !attrs ? outputChecks && attrsOutputChecks == { } then
               { }
             else
               listToAttrs (
@@ -868,7 +870,7 @@ let
                   value =
                     let
                       raw = zipAttrsWith (_: concatLists) [
-                        attrsOutputChecksFiltered
+                        attrsOutputChecks
                         (makeOutputChecks (attrs.outputChecks.${name} or { }))
                       ];
                     in
