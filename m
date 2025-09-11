From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.callPackageWith: refactor for more error handling
Date: Thu, 11 Sep 2025 15:33:29 +0000
Message-ID: <442066.patch.b12b23d15000@nixpkgs.nixlore.dev>
In-Reply-To: <442066@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066/commits/b12b23d15000f1a03889eeacffda6f2ccec48bf2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows adding more error conditions easily.
---
 lib/customisation.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 1666477590e1..5c099b795dbd 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -300,7 +300,7 @@ rec {
         else
           ", did you mean ${concatStringsSep ", " (lib.init suggestions)} or ${lib.last suggestions}?";
 
-      errorForArg =
+      missingErrorForArg =
         arg:
         let
           loc = builtins.unsafeGetAttrPos arg fargs;
@@ -309,17 +309,17 @@ rec {
         + "${loc.file}:${toString loc.line}${prettySuggestions (getSuggestions arg)}";
 
       # Only show the error for the first missing argument
-      error = errorForArg (head (attrNames missingArgs));
+      missingError = missingErrorForArg (head (attrNames missingArgs));
 
     in
-    if missingArgs == { } then
-      makeOverridable f allArgs
     # This needs to be an abort so it can't be caught with `builtins.tryEval`,
     # which is used by nix-env and ofborg to filter out packages that don't evaluate.
     # This way we're forced to fix such errors in Nixpkgs,
     # which is especially relevant with allowAliases = false
+    if missingArgs != { } then
+      abort "lib.customisation.callPackageWith: ${missingError}"
     else
-      abort "lib.customisation.callPackageWith: ${error}";
+      makeOverridable f allArgs;
 
   /**
     Like callPackage, but for a function that returns an attribute
