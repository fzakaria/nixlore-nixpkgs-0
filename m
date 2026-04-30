From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] lib.callPackageWith: filter names instead of attributes
Date: Thu, 30 Apr 2026 17:40:18 +0000
Message-ID: <515116.patch.efd9c79a80ce@nixpkgs.nixlore.dev>
In-Reply-To: <515116@nixpkgs.nixlore.dev>
References: <515116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515116/commits/efd9c79a80ce8e4596bd60f72537f2c65a87b6fe
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9ce5f1eece3e..2801dafd59f2 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -264,7 +264,6 @@ rec {
   */
   callPackageWith =
     let
-      filterTrueAttrs = set: removeAttrs set (filter (name: set.${name}) (attrNames set));
       makeErrorMessage =
         autoArgs: fn: args: fargs: arg:
         let
@@ -309,14 +308,14 @@ rec {
 
       # a list of argument names that the function requires, but
       # wouldn't be passed to it
-      missingArgs =
+      missingNames =
         # Filter out arguments that have a default value
-        filterTrueAttrs
+        filter (name: !fargs.${name})
           # Filter out arguments that would be passed
-          (removeAttrs fargs (attrNames allArgs));
+          (attrNames (removeAttrs fargs (attrNames allArgs)));
 
     in
-    if missingArgs == { } then
+    if missingNames == [ ] then
       makeOverridable f allArgs
     else
       # Only show the error for the first missing argument
@@ -324,7 +323,7 @@ rec {
       # which is used by nix-env and ofborg to filter out packages that don't evaluate.
       # This way we're forced to fix such errors in Nixpkgs,
       # which is especially relevant with allowAliases = false
-      abort (makeErrorMessage autoArgs fn args fargs (head (attrNames missingArgs)));
+      abort (makeErrorMessage autoArgs fn args fargs (head missingNames));
 
   /**
     Like `callPackage`, but for a function that returns an attribute
