From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mcp-server-memory: prune deps before installing
Date: Wed, 21 Oct 2026 18:54:21 +0000
Message-ID: <576951.patch.6d87330ac82c@nixpkgs.nixlore.dev>
In-Reply-To: <576951@nixpkgs.nixlore.dev>
References: <576951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576951/commits/6d87330ac82c232d1b7d815d7ffd5bbbc821aa63
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~100mb of installation size
---
 pkgs/by-name/mc/mcp-server-memory/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-memory/package.nix b/pkgs/by-name/mc/mcp-server-memory/package.nix
index fde6591d9532..52688dfa02f8 100644
--- a/pkgs/by-name/mc/mcp-server-memory/package.nix
+++ b/pkgs/by-name/mc/mcp-server-memory/package.nix
@@ -18,7 +18,10 @@ buildNpmPackage (finalAttrs: {
   };
 
   postPatch = ''
-    yq -i '.compilerOptions.types = ["node"]' tsconfig.json
+        yq -i '.compilerOptions.types = ["node"]' tsconfig.json
+    # Remove this since it fails during `npmInstallHook` otherwise
+        substituteInPlace src/memory/package.json \
+          --replace-fail "prepare" "dont-prepare"
   '';
 
   nativeBuildInputs = [
@@ -26,7 +29,6 @@ buildNpmPackage (finalAttrs: {
     typescript_7
   ];
 
-  dontNpmPrune = true;
   npmWorkspace = "src/memory";
   npmDepsHash = "sha256-psy1XH4DuZu2+tkHpe/bQw3R7uNr8nF5u/AFKoxJeTg=";
 
