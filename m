From: "Marien Zwart" <marienz@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-sitter.allGrammars: exclude broken grammars
Date: Sat, 20 Dec 2025 12:59:20 +0000
Message-ID: <472705.patch.1108c539ae1e@nixpkgs.nixlore.dev>
In-Reply-To: <472705@nixpkgs.nixlore.dev>
References: <472705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472705/commits/1108c539ae1e94fbe5d23c06df58de43b7e9d0fd
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 9bfc2e203bf0b72c5c52f70c1261c36b86d73eb1 marked the
tree-sitter-razor grammar as broken. That breaks building packages using
tree-sitter.allGrammars (like diffsitter) as that now includes a broken
package.

Excluding broken grammars from allGrammars seems more useful than
forcing its users to work around this.
---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 4a41328452a5..06d66898f801 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -73,7 +73,7 @@ let
   # pkgs.tree-sitter.withPlugins (p: [ p.tree-sitter-c p.tree-sitter-java ... ])
   #
   # or for all grammars:
-  # pkgs.tree-sitter.withPlugins (_: allGrammars)
+  # pkgs.tree-sitter.withPlugins (_: pkgs.tree-sitter.allGrammars)
   # which is equivalent to
   # pkgs.tree-sitter.withPlugins (p: builtins.attrValues p)
   withPlugins =
@@ -98,7 +98,7 @@ let
       ) grammars
     );
 
-  allGrammars = builtins.attrValues builtGrammars;
+  allGrammars = lib.filter (p: !(p.meta.broken or false)) (lib.attrValues builtGrammars);
 
 in
 rustPlatform.buildRustPackage (final: {
