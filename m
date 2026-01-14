From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] models-dev: 0-unstable-2026-01-11 -> 0-unstable-2026-01-14
Date: Wed, 14 Jan 2026 12:45:57 +0000
Message-ID: <480029.patch.08f66a5dc4b0@nixpkgs.nixlore.dev>
In-Reply-To: <480029@nixpkgs.nixlore.dev>
References: <480029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480029/commits/08f66a5dc4b0d91187017d93799db2321fa94a58
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 4e9cdd387af0..1be5aeaa95d2 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-01-11";
+  version = "0-unstable-2026-01-14";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "5771ec68d0d780820d7bdf94671db72bb78a29e2";
-    hash = "sha256-+S7TqNGSS4cZ3b8NEt+2o34cw8sCTXcHlL3d5vsuOWU=";
+    rev = "db79e08e389c7d10994b5d5b99165c3e124da958";
+    hash = "sha256-Z1EcHBDZSz6xUN4S9TSzRTbRLXoRQPuWx+a6myxxDMA=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -113,5 +113,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ delafthi ];
+    badPlatforms = [
+      # error: Invalid DNS result order
+      "x86_64-darwin"
+    ];
   };
 })
