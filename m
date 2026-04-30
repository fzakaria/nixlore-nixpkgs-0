From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lib.makeOverridable: inline several variables
Date: Thu, 30 Apr 2026 17:40:11 +0000
Message-ID: <515116.patch.1e022acbf586@nixpkgs.nixlore.dev>
In-Reply-To: <515116@nixpkgs.nixlore.dev>
References: <515116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515116/commits/1e022acbf5861841e47e8fbac78fb483dc488e94
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index d6a1eb8d9bab..fdaf80c9b6b8 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -159,28 +159,28 @@ rec {
       # When f is a callable attribute set,
       # it may contain its own `f.override` and additional attributes.
       # This helper function recovers those attributes and decorate the overrider.
-      recoverMetadata =
+      decorate =
+        f':
         if isAttrs f then
-          fDecorated:
-          # Preserve additional attributes for f
-          f
-          // fDecorated
-          # Decorate f.override if presented
-          // lib.optionalAttrs (f ? override) {
-            override = fdrv: makeOverridable (f.override fdrv);
-          }
+          (
+            fDecorated:
+            # Preserve additional attributes for f
+            f
+            // fDecorated
+            # Decorate f.override if presented
+            // lib.optionalAttrs (f ? override) {
+              override = fdrv: makeOverridable (f.override fdrv);
+            }
+          )
+            (mirrorArgs f')
         else
-          id;
-      decorate = f': recoverMetadata (mirrorArgs f');
+          mirrorArgs f';
     in
     decorate (
       origArgs:
       let
         result = f origArgs;
 
-        # Changes the original arguments with (potentially a function that returns) a set of new attributes
-        overrideWith = newArgs: origArgs // (if isFunction newArgs then newArgs origArgs else newArgs);
-
         # Re-call the function but with different arguments
         overrideArgs = mirrorArgs (
           /**
@@ -190,7 +190,7 @@ rec {
 
             This function was provided by `lib.makeOverridable`.
           */
-          newArgs: makeOverridable f (overrideWith newArgs)
+          newArgs: makeOverridable f (origArgs // (if isFunction newArgs then newArgs origArgs else newArgs))
         );
         # Change the result of the function call by applying g to it
         overrideResult = g: makeOverridable (mirrorArgs (args: g (f args))) origArgs;
