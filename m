From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] helix, steelix: fix Haskell grammar heap corruption with GCC 16
Date: Fri, 02 Oct 2026 21:22:39 +0000
Message-ID: <569589.patch.e90979165eb9@nixpkgs.nixlore.dev>
In-Reply-To: <569589@nixpkgs.nixlore.dev>
References: <569589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569589/commits/e90979165eb9378b701454533630a89a15a9772b
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (openai-codex/gpt-6-astra)
---
 pkgs/by-name/he/helix/package.nix | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/he/helix/package.nix b/pkgs/by-name/he/helix/package.nix
index 7e2956d42b7a..0929a4165142 100644
--- a/pkgs/by-name/he/helix/package.nix
+++ b/pkgs/by-name/he/helix/package.nix
@@ -66,6 +66,25 @@ let
         }
     ) prev;
 
+  grammarFixesOverlay = final: prev: {
+    tree-sitter-haskell = prev.tree-sitter-haskell.overrideAttrs (oldAttrs: {
+      # Avoid GCC 16 heap corruption in the pinned Haskell scanner.
+      # https://github.com/NixOS/nixpkgs/issues/569011
+      # Remove once both Helix and Steelix include the grammar update:
+      # https://github.com/helix-editor/helix/pull/16331
+      env = oldAttrs.env // {
+        NIX_CFLAGS_COMPILE = (oldAttrs.env.NIX_CFLAGS_COMPILE or "") + " -fno-strict-aliasing";
+      };
+    });
+    tree-sitter-perl = prev.tree-sitter-perl.overrideAttrs {
+      postPatch = ''
+        rm src/bsearch.c
+        substituteInPlace src/tsp_unicode.h \
+          --replace-fail '#include "bsearch.c"' ""
+      '';
+    };
+  };
+
   helixTreeSitterGrammars =
     lib.filterAttrs (drvName: _: lib.hasAttr (lib.removePrefix "tree-sitter-" drvName) lockedGrammars)
       (
@@ -73,15 +92,7 @@ let
           lib.composeManyExtensions [
             lockedVersionsOverlay
             grammarsOverlay
-            (self: super: {
-              tree-sitter-perl = super.tree-sitter-perl.overrideAttrs {
-                postPatch = ''
-                  rm src/bsearch.c
-                  substituteInPlace src/tsp_unicode.h \
-                    --replace-fail '#include "bsearch.c"' ""
-                '';
-              };
-            })
+            grammarFixesOverlay
           ]
         )
       );
