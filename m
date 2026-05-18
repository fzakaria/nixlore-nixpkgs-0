From: "Kait" <39479354+katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.customisation: add `prevScope` to `makeScope`'s output set
Date: Mon, 18 May 2026 11:01:11 +0000
Message-ID: <521535.patch.96f0e51c1d52@nixpkgs.nixlore.dev>
In-Reply-To: <521535@nixpkgs.nixlore.dev>
References: <521535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521535/commits/96f0e51c1d52b71c4169989fa7473ba5beaf05d3
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index e9e88aff7cb5..04984a14dd46 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -497,7 +497,7 @@ rec {
 
        A function that takes an attribute set `attrs` and returns what ends up as `callPackage` in the output.
 
-       Typical values are `callPackageWith` or the output attribute `newScope`.
+       Typical values are `callPackageWith`, for a basic scope, or another scope's `newScope` function, to extend that scope.
 
     2. `f` (`AttrSet -> AttrSet`)
 
@@ -517,6 +517,7 @@ rec {
     scope :: {
       callPackage :: ((AttrSet -> a) | Path) -> AttrSet -> a
       newScope = AttrSet -> scope
+      prevScope :: AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a
       overrideScope = (scope -> scope -> AttrSet) -> scope
       packages :: AttrSet -> AttrSet
     }
@@ -536,7 +537,12 @@ rec {
 
     - `newScope` (`AttrSet -> scope`)
 
-      Takes an attribute set `attrs` and returns a scope that extends the original scope.
+      Constructs a new scope by extending this scope with the additional attribute set `attrs`.
+
+    - `prevScope` (`AttrSet -> ((AttrSet -> a) | Path) -> AttrSet -> a`)
+
+      The value of the argument `newScope` to this `makeScope` call.
+      This can be used to access the "outer" scope, particularly when there is a name clash with attributes in this scope.
 
     - `overrideScope` (`(scope -> scope -> AttrSet) -> scope`)
 
@@ -576,6 +582,7 @@ rec {
     {
       callPackage = «lambda»;
       newScope = «lambda»;
+      prevScope = «lambda»;
       overrideScope = «lambda»;
       packages = «lambda»;
       foo = «derivation»;
@@ -620,6 +627,7 @@ rec {
       // f self
       // {
         newScope = scope: newScope (self // scope);
+        prevScope = newScope;
         overrideScope = g: makeScope newScope (extends g f);
         packages = f;
       };
