From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] lib/modules: destructure configs when collecting definitions
Date: Thu, 05 Nov 2026 00:39:18 +0000
Message-ID: <583396.patch.ec9ed03f3c2d@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/ec9ed03f3c2da571271a0df33837c68d985a8330
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wins vs. parent:

- 138k fewer thunks
- 96k fewer lookups
---
 lib/modules.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 081f325d4c29..4773db81ac13 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -845,18 +845,17 @@ let
       # extract the definitions for each loc
       rawDefinitionsByName = zipAttrs (
         map (
-          c:
-          if isAttrs c.value then
-            mapAttrs (n: value: {
-              file = c.file;
-              inherit value;
-            }) c.value
+          { file, value }:
+          if isAttrs value then
+            mapAttrs (n: v: {
+              inherit file;
+              value = v;
+            }) value
           else
             throw (
               messages.non_attrs_config {
-                inherit (c) file;
-                config = c.value;
-                inherit prefix;
+                inherit file prefix;
+                config = value;
               }
             )
         ) configs
