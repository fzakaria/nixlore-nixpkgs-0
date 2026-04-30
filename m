From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] lib.callPackageWith: check if args are already empty before handling defaults
Date: Thu, 30 Apr 2026 17:40:19 +0000
Message-ID: <515116.patch.0b29c3289ede@nixpkgs.nixlore.dev>
In-Reply-To: <515116@nixpkgs.nixlore.dev>
References: <515116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515116/commits/0b29c3289edeb4730cb4b067edf03361cd8c9654
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 2801dafd59f2..e9e88aff7cb5 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -6,6 +6,8 @@ let
     unsafeGetAttrPos
     ;
   inherit (lib)
+    all
+    attrValues
     functionArgs
     isFunction
     mirrorFunctionArgs
@@ -265,8 +267,14 @@ rec {
   callPackageWith =
     let
       makeErrorMessage =
-        autoArgs: fn: args: fargs: arg:
+        autoArgs: fn: args: fargs: unpassedArgs:
         let
+          # The first missing arg
+          arg = head (
+            # Filter out the default args. We did a similar computation in the
+            # happy path, but we're okay recomputing it in an error case
+            filter (name: !fargs.${name}) (attrNames unpassedArgs)
+          );
           # Get a list of suggested argument names for a given missing one
           getSuggestions =
             arg:
@@ -306,16 +314,12 @@ rec {
       # This includes automatic ones and ones passed explicitly
       allArgs = intersectAttrs fargs autoArgs // args;
 
-      # a list of argument names that the function requires, but
-      # wouldn't be passed to it
-      missingNames =
-        # Filter out arguments that have a default value
-        filter (name: !fargs.${name})
-          # Filter out arguments that would be passed
-          (attrNames (removeAttrs fargs (attrNames allArgs)));
+      # arguments that weren't passed automatically to the function
+      unpassedArgs = removeAttrs fargs (attrNames allArgs);
 
     in
-    if missingNames == [ ] then
+    # if nonempty, check if the function has defaults for those other args
+    if unpassedArgs == { } || all (value: value) (attrValues unpassedArgs) then
       makeOverridable f allArgs
     else
       # Only show the error for the first missing argument
@@ -323,7 +327,7 @@ rec {
       # which is used by nix-env and ofborg to filter out packages that don't evaluate.
       # This way we're forced to fix such errors in Nixpkgs,
       # which is especially relevant with allowAliases = false
-      abort (makeErrorMessage autoArgs fn args fargs (head missingNames));
+      abort (makeErrorMessage autoArgs fn args fargs unpassedArgs);
 
   /**
     Like `callPackage`, but for a function that returns an attribute
