From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.options.mkModularPackageOption: Init
Date: Tue, 30 Dec 2025 18:46:59 +0000
Message-ID: <475372.patch.0e5eacde13a5@nixpkgs.nixlore.dev>
In-Reply-To: <475372@nixpkgs.nixlore.dev>
References: <475372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475372/commits/0e5eacde13a54bff29d312e1c9458bf02dd46652
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new function doesn't set a default value. This allows it to be used
with modular services which don't support a `pkgs` argument to the
module.

Could we mark this unstable? It might be nice to avoid instantly
stabilizing it as we experiment with modular services.
---
 lib/options.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 1cf93d5bdf92..0ec2683abe54 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -313,9 +313,8 @@ rec {
       example ? null,
       extraDescription ? "",
       pkgsText ? "pkgs",
-    }:
+    }@attrs:
     let
-      name' = if isList name then last name else name;
       default' = toList default;
       defaultText = showAttrPath default';
       defaultValue = attrByPath default' (throw "${defaultText} cannot be found in ${pkgsText}") pkgs;
@@ -330,8 +329,22 @@ rec {
             default = null;
           };
     in
+    mkModularPackageOption name ({ extra = defaults; } // lib.removeAttrs attrs [ "default" ]);
+
+  mkModularPackageOption =
+    name:
+    {
+      nullable ? false,
+      example ? null,
+      extraDescription ? "",
+      pkgsText ? "pkgs",
+      extra ? { },
+    }:
+    let
+      name' = if isList name then last name else name;
+    in
     mkOption (
-      defaults
+      extra
       // {
         description =
           "The ${name'} package to use." + (if extraDescription == "" then "" else " ") + extraDescription;
