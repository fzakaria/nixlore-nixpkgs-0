From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] lib.callPackageWith: throw when alias is used as argument
Date: Thu, 11 Sep 2025 15:33:30 +0000
Message-ID: <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
In-Reply-To: <442066@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066/commits/8fad5a40067499bda7f3d510f8105492a7430c3a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix              | 23 ++++++++++++++++++-----
 pkgs/top-level/by-name-overlay.nix |  2 ++
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 5c099b795dbd..52d463602bee 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -261,6 +261,18 @@ rec {
       f = if isFunction fn then fn else import fn;
       fargs = functionArgs f;
 
+      aliasArgs = filterAttrs (name: _: autoArgs._isAlias or (_: false) name) fargs;
+
+      aliasErrorForArg =
+        arg:
+        let
+          loc = builtins.unsafeGetAttrPos arg fargs;
+        in
+        "Function expects alias \"${arg}\" at ${loc.file}:${toString loc.line}.";
+
+      # Only show the error for the first alias
+      aliasError = aliasErrorForArg (head (attrNames aliasArgs));
+
       # All arguments that will be passed to the function
       # This includes automatic ones and ones passed explicitly
       allArgs = intersectAttrs fargs autoArgs // args;
@@ -312,11 +324,12 @@ rec {
       missingError = missingErrorForArg (head (attrNames missingArgs));
 
     in
-    # This needs to be an abort so it can't be caught with `builtins.tryEval`,
-    # which is used by nix-env and ofborg to filter out packages that don't evaluate.
-    # This way we're forced to fix such errors in Nixpkgs,
-    # which is especially relevant with allowAliases = false
-    if missingArgs != { } then
+    # These need to be abort so they can't be caught with `builtins.tryEval`,
+    # which is used by nix-env and CI to filter out packages that don't evaluate.
+    # This way we're forced to fix such errors in Nixpkgs.
+    if aliasArgs != { } then
+      abort "lib.customisation.callPackageWith: ${aliasError}"
+    else if missingArgs != { } then
       abort "lib.customisation.callPackageWith: ${missingError}"
     else
       makeOverridable f allArgs;
diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index 66ad4d40d928..c39c330b211f 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -51,6 +51,8 @@ in
 # and ideally https://github.com/NixOS/nix/pull/8895
 self: super:
 {
+  _isAlias = name: packages.${name}.type or null == "alias";
+
   # This attribute is necessary to allow CI to ensure that all packages defined in `pkgs/by-name`
   # don't have an overriding definition in `all-packages.nix` with an empty (`{ }`) second `callPackage` argument.
   # It achieves that with an overlay that modifies both `callPackage` and this attribute to signal whether `callPackage` is used
