From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] check-meta.nix: Refactor for better use of parenthesis
Date: Mon, 01 Dec 2025 21:07:23 +0000
Message-ID: <466947.patch.43f81c8e08c7@nixpkgs.nixlore.dev>
In-Reply-To: <466947@nixpkgs.nixlore.dev>
References: <466947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466947/commits/43f81c8e08c7c8c7a7848a5e8ea73972c1f0f67a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove some clearly-unnecessary ones and add some direly-needed ones
---
 pkgs/stdenv/generic/check-meta.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index a5913c8a2e28..6c63b5a74bdf 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -100,7 +100,7 @@ let
   isUnfree =
     licenses:
     if isAttrs licenses then
-      !licenses.free or true
+      !(licenses.free or true)
     # TODO: Returning false in the case of a string is a bug that should be fixed.
     # In a previous implementation of this function the function body
     # was `licenses: lib.lists.any (l: !l.free or true) licenses;`
@@ -108,7 +108,7 @@ let
     else if isString licenses then
       false
     else
-      any (l: !l.free or true) licenses;
+      any (l: !(l.free or true)) licenses;
 
   hasUnfreeLicense = attrs: hasLicense attrs && isUnfree attrs.meta.license;
 
@@ -173,7 +173,7 @@ let
   isNonSource = sourceTypes: any (t: !t.isSource) sourceTypes;
 
   hasNonSourceProvenance =
-    attrs: (attrs ? meta.sourceProvenance) && isNonSource attrs.meta.sourceProvenance;
+    attrs: attrs ? meta.sourceProvenance && isNonSource attrs.meta.sourceProvenance;
 
   # Allow granular checks to allow only some non-source-built packages
   # Example:
@@ -753,15 +753,15 @@ let
           if valid == "yes" then
             true
           else if valid == "no" then
-            (handleEvalIssue {
+            handleEvalIssue {
               inherit meta attrs;
               inherit (validity) reason errormsg remediation;
-            })
+            }
           else if valid == "warn" then
-            (handleEvalWarning {
+            handleEvalWarning {
               inherit meta attrs;
               inherit (validity) reason errormsg remediation;
-            })
+            }
           else
             throw "Unknown validity: '${valid}'"
         );
