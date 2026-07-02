From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level/stage: abort lazily in internallyDisallowedAttrPathsOverlay
Date: Thu, 02 Jul 2026 13:22:13 +0000
Message-ID: <537799.patch.beefc61e16a7@nixpkgs.nixlore.dev>
In-Reply-To: <537799@nixpkgs.nixlore.dev>
References: <537799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537799/commits/beefc61e16a7c462e639ab1b0b461ccf24f59d1b
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of replacing internally disallowed attrs entirely with an abort,
we now abort lazily on instantiation.

This allows evaluating and/or reusing metadata and utilities from
problematic packages while still blocking dependencies on their outputs.

Not to be confused with `lib.warnOnInstantiate`, which actually warns on
almost all usage, not just instantiation.

Also: refactored abort message to use `lib.showAttrPath`.
---
 pkgs/top-level/stage.nix | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 8a01dc2f6aa8..bff83de7f13b 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -319,15 +319,36 @@ let
     if config.attrPathsDisallowedForInternalUse == [ ] then
       { }
     else
+      let
+        # Abort only when this derivation, or one of its `outputs`, is instantiated.
+        # That is, when a `drvPath`, `outPath`, or `shellPath` is evaluated.
+        # Not to be confused with `lib.warnOnInstantiate`, which warns on much more than just instantiation.
+        abortOnInstantiate =
+          msg: drv:
+          let
+            paths = lib.filter (name: drv ? ${name}) [
+              "drvPath"
+              "outPath"
+              "shellPath"
+            ];
+          in
+          drv
+          // lib.genAttrs paths (name: abort msg drv.${name})
+          // lib.genAttrs (drv.outputs or [ ]) (name: abortOnInstantiate msg drv.${name})
+          // {
+            ${if lib.isFunction (drv.override or null) then "override" else null} =
+              args: abortOnInstantiate msg (drv.override args);
+            ${if lib.isFunction (drv.overrideAttrs or null) then "overrideAttrs" else null} =
+              args: abortOnInstantiate msg (drv.overrideAttrs args);
+          };
+      in
       lib.updateManyAttrsByPath (map (
         { attrPath, reason }:
         {
           path = attrPath;
-          update =
-            _:
-            abort "${lib.concatStringsSep "." attrPath} is disallowed from being used within Nixpkgs${
-              lib.optionalString (reason != null) ", because ${reason}"
-            }";
+          update = abortOnInstantiate "${lib.showAttrPath attrPath} is disallowed from being used within Nixpkgs${
+            lib.optionalString (reason != null) ", because ${reason}"
+          }";
         }
       ) config.attrPathsDisallowedForInternalUse) prev;
 
