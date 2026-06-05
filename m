From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.submoduleWith: add `apply` option
Date: Fri, 05 Jun 2026 15:32:10 +0000
Message-ID: <528474.patch.5562981b9632@nixpkgs.nixlore.dev>
In-Reply-To: <528474@nixpkgs.nixlore.dev>
References: <528474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528474/commits/5562981b9632f51c6dd7e73255e320d1a53d2639
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows applying final transformations to the merge result.

For example, one could remove internal sub-options from the final value:

    value: removeAttrs value [
      "warnings"
      "assertions"
    ]
---
 lib/types.nix                                       |  3 ++-
 .../doc/manual/development/option-types.section.md  | 13 ++++++++++++-
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 3cb3c64baf05..f29ec2b2288a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1412,6 +1412,7 @@ rec {
       modules,
       specialArgs ? { },
       shorthandOnlyDefinesConfig ? false,
+      apply ? lib.id,
       description ? null,
       class ? null,
     }@attrs:
@@ -1500,7 +1501,7 @@ rec {
           in
           {
             headError = checkDefsForError check loc defs;
-            value = configuration.config;
+            value = apply configuration.config;
             valueMeta = { inherit configuration; };
           };
       };
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 720f5823d068..7dcb6b18f473 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -282,7 +282,7 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
     options. This is equivalent to
     `types.submoduleWith { modules = toList o; shorthandOnlyDefinesConfig = true; }`.
 
-`types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`shorthandOnlyDefinesConfig`* ? false }
+`types.submoduleWith` { *`modules`*, *`specialArgs`* ? {}, *`shorthandOnlyDefinesConfig`* ? false, *`apply`* ? `lib.id` }
 
 :   Like `types.submodule`, but more flexible and with better defaults.
     It has parameters
@@ -322,6 +322,17 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
         requires using a function:
         `the-submodule = { ... }: { options = { ... }; }`.
 
+    -   *`apply`* A function applied to the merged value.
+        Allows applying final transformations to the merge result.
+
+        For example, one could remove internal sub-options from the final value:
+        ```nix
+        value: removeAttrs value [
+          "warnings"
+          "assertions"
+        ]
+        ```
+
 `types.deferredModule`
 
 :   Whereas `submodule` represents an option tree, `deferredModule` represents
