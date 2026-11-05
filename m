From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] lib/types: destructure definitions in listOf's merge
Date: Thu, 05 Nov 2026 00:39:22 +0000
Message-ID: <583396.patch.c1807765573b@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/c1807765573be5342f34af74fbbea6158e390d02
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wins vs. parent:

- 3k fewer envs
- 7k fewer thunks
- 5k fewer lookups
---
 lib/types.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 790202adbfb8..97f87d8da11a 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1039,16 +1039,17 @@ rec {
             evals = filter (x: x.optionalValue ? value) (
               concatLists (
                 imap1 (
-                  n: def:
+                  n:
+                  { file, value, ... }:
                   imap1 (
                     m: def':
                     (mergeDefinitions (loc ++ [ "[definition ${toString n}-entry ${toString m}]" ]) elemType [
                       {
-                        inherit (def) file;
+                        inherit file;
                         value = def';
                       }
                     ])
-                  ) def.value
+                  ) value
                 ) defs
               )
             );
