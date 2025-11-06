From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2025-11-03 -> 0-unstable-2025-11-04
Date: Thu, 06 Nov 2025 09:11:13 +0000
Message-ID: <459086.patch.3cf884d2bd45@nixpkgs.nixlore.dev>
In-Reply-To: <459086@nixpkgs.nixlore.dev>
References: <459086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459086/commits/3cf884d2bd454f15c7c1e6ecdff8c615a7b9631f
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove `--linker=hoisted` and replace `installPhase` to copy workspace
specific `node_modules` folders
- add `--filter=.packages/web` filter which removes platform specific
packages and allows to only have one hash for all platforms
---
 pkgs/by-name/mo/models-dev/package.nix | 45 +++++++++-----------------
 1 file changed, 16 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 984e77fe6d98..f7baee7d47eb 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -8,12 +8,12 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-11-03";
+  version = "0-unstable-2025-11-04";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "0e56ea3ccab064118f42687772368bc66f03f85e";
-    hash = "sha256-D7W0HSiHk5LpZ+y1pZCrEsfYEQPVD9qrrbu+3MhjEYo=";
+    rev = "234ba091f2d37ea925e4e38fecd7b3ed661b52a9";
+    hash = "sha256-7djp/VoAWK29tcwD9mDPCTZiGeJKB8puOnlbEMgOqKQ=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -37,18 +37,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
 
-       # NOTE: Starting with Bun 1.3.0, isolated builds became the default
-       # behavior. In isolated builds, each package receives its own
-       # `.node_modules` subdirectory containing only the dependencies
-       # explicitly declared in that package's `package.json`. Since our build
-       # process copies only the root-level `.node_modules` directory, we must
-       # use `--linker=hoisted` to consolidate all dependencies there. Without
-       # this flag, we would need to copy every individual `.node_modules`
-       # subdirectory from each package.
        bun install \
+         --filter=./packages/web \
          --force \
          --frozen-lockfile \
-         --linker=hoisted \
+         --ignore-scripts \
          --no-progress \
          --production
 
@@ -58,23 +51,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     installPhase = ''
       runHook preInstall
 
-      mkdir -p $out/node_modules
-      cp -R ./node_modules $out
+      # Copy node_modules directories
+      while IFS= read -r dir; do
+        rel="''${dir#./}"
+        dest="$out/$rel"
+        mkdir -p "$(dirname "$dest")"
+        cp -R "$dir" "$dest"
+      done < <(find . -type d -name node_modules -prune)
 
       runHook postInstall
     '';
 
-    # Required else we get errors that our fixed-output derivation references store paths
+    # NOTE: Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash =
-      {
-        x86_64-linux = "sha256-Uajwvce9EO1UwmpkGrViOrxlm2R/VnnMK8WAiOiQOhY=";
-        aarch64-linux = "sha256-brjdEEYBJ1R5pIkIHyOOmVieTJ0yUJEgxs7MtbzcKXo=";
-        x86_64-darwin = "sha256-aGUWZwySmo0ojOBF/PioZ2wp4NRwYyoaJuytzeGYjck=";
-        aarch64-darwin = "sha256-IM88XPfttZouN2DEtnWJmbdRxBs8wN7AZ1T28INJlBY=";
-      }
-      .${stdenvNoCC.hostPlatform.system};
+    outputHash = "sha256-otke/XlxVafkgtM3wDMU+/GBBgrbD32+3E+Wyue8+U8=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
@@ -84,20 +75,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   configurePhase = ''
     runHook preConfigure
 
-    cp -R ${finalAttrs.node_modules}/node_modules .
+    cp -R ${finalAttrs.node_modules}/. .
 
     runHook postConfigure
   '';
 
-  preBuild = ''
-    patchShebangs packages/web/script/build.ts
-  '';
-
   buildPhase = ''
     runHook preBuild
 
     cd packages/web
-    bun run build
+    bun run ./script/build.ts
 
     runHook postBuild
   '';
