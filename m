From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/llama-cpp: fix treefmt formatting in verify script
Date: Sat, 07 Feb 2026 23:25:18 +0000
Message-ID: <488117.patch.1c86cd1a4a31@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117/commits/1c86cd1a4a3129b7371765bdeb3b5e243fad5f85
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Break concatStringsSep/mapAttrsToList arguments onto separate lines
per nixpkgs treefmt style.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 nixos/modules/services/misc/llama-cpp.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index b85206a3739f..4eba221b2bcb 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -373,12 +373,15 @@ let
     text = ''
       # Instance data baked in at eval time (name:host:port:metrics:slots)
       INSTANCES=(
-        ${lib.concatStringsSep "\n        " (lib.mapAttrsToList (name: inst:
-          let
-            connectHost = if inst.host == "0.0.0.0" then "127.0.0.1" else inst.host;
-          in
-          ''"${name}:${connectHost}:${toString inst.port}:${lib.boolToString inst.enableMetrics}:${lib.boolToString inst.slots}"''
-        ) enabledInstances)}
+        ${lib.concatStringsSep "\n        " (
+          lib.mapAttrsToList (
+            name: inst:
+            let
+              connectHost = if inst.host == "0.0.0.0" then "127.0.0.1" else inst.host;
+            in
+            ''"${name}:${connectHost}:${toString inst.port}:${lib.boolToString inst.enableMetrics}:${lib.boolToString inst.slots}"''
+          ) enabledInstances
+        )}
       )
 
       RED='\033[0;31m'
