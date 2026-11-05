From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] lib/types: destructure definitions when pushing down positions
Date: Thu, 05 Nov 2026 00:39:21 +0000
Message-ID: <583396.patch.1f14410544b3@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/1f14410544b3c43929b7e39c4dc0cd6ef2dee198
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wins vs. parent:

- 5k fewer envs
- 7k fewer thunks
- 3k fewer lookups
---
 lib/types.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 5b61df5277d4..790202adbfb8 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1369,11 +1369,11 @@ rec {
     let
       # Push down position info.
       pushPositions = map (
-        def:
+        { file, value, ... }:
         mapAttrs (n: v: {
-          inherit (def) file;
+          inherit file;
           value = v;
-        }) def.value
+        }) value
       );
       binOp =
         lhs: rhs:
