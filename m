From: "Angelo Delefortrie" <angelo.delefortrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swagger-typescript-api: 13.9.1 -> 13.9.3
Date: Wed, 20 May 2026 18:44:20 +0000
Message-ID: <522333.patch.fc7393bf550e@nixpkgs.nixlore.dev>
In-Reply-To: <522333@nixpkgs.nixlore.dev>
References: <522333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522333/commits/fc7393bf550e1e31a2f5bea90a5c7debc56810d7
X-GitHub-Login: angelodlfrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swagger-typescript-api/package.nix       | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sw/swagger-typescript-api/package.nix b/pkgs/by-name/sw/swagger-typescript-api/package.nix
index 609e16f551d5..78329eb30fd1 100644
--- a/pkgs/by-name/sw/swagger-typescript-api/package.nix
+++ b/pkgs/by-name/sw/swagger-typescript-api/package.nix
@@ -9,10 +9,11 @@
 }:
 let
   pname = "swagger-typescript-api";
-  version = "13.9.1";
+  version = "13.9.3";
 
   node-modules-hash = {
-    "x86_64-linux" = "sha256-QxnqTaV5oN5WoYvLzTckWrYAZVAUxTSLYHVTmmqhmgM=";
+    "x86_64-linux" = "sha256-0jTq1Ds8CNDGOaXZlBgtl5IspoLTGzfXwOhR9MwhoYQ=";
+    "aarch64-linux" = "sha256-7hR5cS8fFN1Eb82eKF+B24FdznfQn5roRqGe9dHk5H4=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "acacode";
     repo = "swagger-typescript-api";
     rev = "v${version}";
-    hash = "sha256-PnQ2aTj8oVUqoqM9voupfBqPu7MZSVflUtuGrXznifo=";
+    hash = "sha256-Xy67aqkZAB54dz9yabJHvOLilb2C/oe8ZCprnqfBBj4=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -40,15 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
     dontConfigure = true;
-    # Prevent patchShebangs from rewriting node_modules/.bin shebangs to store
-    # paths, which would make this fixed-output derivation's output hash unstable.
-    dontPatchShebangs = true;
+    # Skip fixup, would embed store paths or modify binaries,
+    # making this fixed-output derivation's output hash unstable.
+    dontFixup = true;
 
     buildPhase = ''
       runHook preBuild
 
       export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
-      bun install --no-progress --frozen-lockfile --no-cache
+      bun install --no-progress --frozen-lockfile
 
       runHook postBuild
     '';
@@ -64,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     outputHash =
       node-modules-hash.${stdenv.hostPlatform.system}
-        or (throw "${finalAttrs.pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet. Supported platforms: x86_64-linux.");
+        or (throw "${finalAttrs.pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet. Supported platforms: x86_64-linux, aarch64-linux.");
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
