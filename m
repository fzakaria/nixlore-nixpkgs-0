From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] lib.makeOverridable: inline helper function into its usages
Date: Thu, 30 Apr 2026 17:40:13 +0000
Message-ID: <515116.patch.cb1edb818340@nixpkgs.nixlore.dev>
In-Reply-To: <515116@nixpkgs.nixlore.dev>
References: <515116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515116/commits/cb1edb818340d88e7bd33f061dfa59e058199e89
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also perform some manual beta reductions.
---
 lib/customisation.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index f20298cb8808..95f1d5ebf69e 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -192,14 +192,12 @@ rec {
           */
           newArgs: makeOverridable f (origArgs // (if isFunction newArgs then newArgs origArgs else newArgs))
         );
-        # Change the result of the function call by applying g to it
-        overrideResult = g: makeOverridable (mirrorArgs (args: g (f args))) origArgs;
       in
       if isAttrs result then
         result
         // {
           override = overrideArgs;
-          overrideDerivation = fdrv: overrideResult (x: overrideDerivation x fdrv);
+          overrideDerivation = fdrv: makeOverridable (mirrorArgs (args: overrideDerivation (f args) fdrv)) origArgs;
           ${if result ? overrideAttrs then "overrideAttrs" else null} =
             /**
               Override the attributes that were passed to `mkDerivation` in order to generate this derivation.
@@ -211,7 +209,7 @@ rec {
             */
             # NOTE: part of the above documentation had to be duplicated in `mkDerivation`'s `overrideAttrs`.
             #       design/tech debt issue: https://github.com/NixOS/nixpkgs/issues/273815
-            fdrv: overrideResult (x: x.overrideAttrs fdrv);
+            fdrv: makeOverridable (mirrorArgs (args: (f args).overrideAttrs fdrv)) origArgs;
         }
       else if isFunction result then
         # Transform the result into a functor while propagating its arguments
