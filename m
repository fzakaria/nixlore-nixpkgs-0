From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] helix.tree-sitter-grammars.tree-sitter-perl: fix build w/ glibc-2.44
Date: Wed, 23 Sep 2026 07:02:15 +0000
Message-ID: <566094.patch.743f1ebcddaa@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/743f1ebcddaac34f54040de298caa47637baf78c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bsearch` being a macro causes a syntax error on compilation. I'm
letting the maintainers do an upgrade, for now we remove the custom
bsearch implementation and let it use the glibc-provided one.

Failing Hydra build: https://hydra.nixos.org/build/344158900/step/91/log
---
 pkgs/by-name/he/helix/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index e301693489f6..dd0f7662cab0 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -68,7 +68,23 @@ let
 
   helixTreeSitterGrammars =
     lib.filterAttrs (drvName: _: lib.hasAttr (lib.removePrefix "tree-sitter-" drvName) lockedGrammars)
-      (tree-sitter-grammars.overrideScope (lib.composeExtensions lockedVersionsOverlay grammarsOverlay));
+      (
+        tree-sitter-grammars.overrideScope (
+          lib.composeManyExtensions [
+            lockedVersionsOverlay
+            grammarsOverlay
+            (self: super: {
+              tree-sitter-perl = super.tree-sitter-perl.overrideAttrs {
+                postPatch = ''
+                  rm src/bsearch.c
+                  substituteInPlace src/tsp_unicode.h \
+                    --replace-fail '#include "bsearch.c"' ""
+                '';
+              };
+            })
+          ]
+        )
+      );
 
   # Dynamic libraries for the grammars always use the `.so` extension, also on Darwin (should use `.dylib`)
   # See here: https://github.com/helix-editor/helix/pull/14982
