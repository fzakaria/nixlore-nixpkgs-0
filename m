From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] splicePackages: wrap <pkg>.overrideAttrs
Date: Wed, 22 Jul 2026 08:34:32 +0000
Message-ID: <544478.patch.12c0b7532f69@nixpkgs.nixlore.dev>
In-Reply-To: <544478@nixpkgs.nixlore.dev>
References: <544478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544478/commits/12c0b7532f69f169c51f8cd621073eb54f4c00bc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap the <pkg>.overrideAttrs of a spliced package
to have overridden <pkg>.__spliced after overriding.

If applied, package authors can override package dependencies
while keeping it spliced.
---
 pkgs/top-level/splice.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index e68815df0a51..6b62957bc7a9 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -41,6 +41,7 @@ let
           augmentedValue = defaultValue // {
             __spliced = lib.filterAttrs (k: v: inputs.${k} ? ${name}) value';
           };
+
           # Get the set of outputs of a derivation. If one derivation fails to
           # evaluate we don't want to diverge the entire splice, so we fall back
           # on {}
@@ -56,11 +57,27 @@ let
           outputSplice = spliceReal (
             mapCrossIndex tryGetOutputs value' // { hostTarget = getOutputs value'.hostTarget; }
           );
+
+          # Wrap the <pkg>.overrideAttrs for a spliced package
+          # to preserve <pkg>.__spliced after overriding.
+          wrapOverrideAttrs =
+            augmentedValue:
+            augmentedValue
+            // {
+              overrideAttrs =
+                newArgs:
+                wrapOverrideAttrs (
+                  augmentedValue.overrideAttrs newArgs
+                  // {
+                    __spliced = mapAttrs (_: drv: drv.overrideAttrs newArgs) augmentedValue.__spliced;
+                  }
+                );
+            };
         in
         # The derivation along with its outputs, which we recur
         # on to splice them together.
         if lib.isDerivation defaultValue then
-          augmentedValue // lib.genAttrs outputNames (out: outputSplice.${out})
+          wrapOverrideAttrs augmentedValue // lib.genAttrs outputNames (out: outputSplice.${out})
         else if lib.isAttrs defaultValue then
           spliceReal value'
         else
