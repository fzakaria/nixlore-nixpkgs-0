From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] lib/modules: destructure definitions in mergeDefinitions
Date: Thu, 05 Nov 2026 00:39:20 +0000
Message-ID: <583396.patch.e9b9dd80ec09@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/e9b9dd80ec0907a2e8837809cc8ff23702748821
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wins vs. parent:

- 71k fewer thunks
- 41k fewer lookups

I think this is safe. It's slightly less lazy. I couldn't come up with a
case that it breaks, though.
---
 lib/modules.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 911ca6e116dc..7c54de9d0167 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1319,17 +1319,17 @@ let
         let
           # Process mkMerge and mkIf properties.
           defsNormalized = concatMap (
-            m:
+            { file, value, ... }:
             map (
-              value:
-              if value._type or null == "definition" then
-                value
+              v:
+              if v._type or null == "definition" then
+                v
               else
                 {
-                  file = m.file;
-                  inherit value;
+                  inherit file;
+                  value = v;
                 }
-            ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
+            ) (addErrorContext "while evaluating definitions from `${file}':" (dischargeProperties value))
           ) defs;
 
           # Process mkOverride properties.
