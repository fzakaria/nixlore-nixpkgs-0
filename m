From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] plane: compute pnpmDeps hash, fix frontend build and install
Date: Sat, 04 Jul 2026 13:21:20 +0000
Message-ID: <538373.patch.3ca47d11494b@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373/commits/3ca47d11494ba18d9e4e55455718a3f91300a5e7
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- pnpmDeps.hash was still lib.fakeHash; computed the real one.
- buildPhase filtered --filter=web --filter=admin --filter=space
  --filter=live without the "..." suffix, so internal workspace
  packages (@plane/utils, @plane/types, etc.) never had their own build
  script run, and the apps failed to resolve them ("incorrect
  main/module/exports"). Adding "..." pulls in each app's workspace
  dependencies.
- installPhase copied apps/space and apps/live's node_modules with a
  plain cp -r, but pnpm's node_modules is a symlink farm into the
  workspace-root .pnpm store, which wasn't copied into $out, leaving
  67 dangling symlinks past the noBrokenSymlinks check. -L/--dereference
  resolves them into real files so $out is self-contained.

Verified: plane.passthru.frontend and plane both build cleanly on
x86_64-linux; the services.plane NixOS module evaluates.
---
 pkgs/by-name/pl/plane/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pl/plane/package.nix b/pkgs/by-name/pl/plane/package.nix
index 01c206dab633..6215893cc15a 100644
--- a/pkgs/by-name/pl/plane/package.nix
+++ b/pkgs/by-name/pl/plane/package.nix
@@ -108,7 +108,7 @@ let
         pnpmWorkspaces
         ;
       fetcherVersion = 3;
-      hash = lib.fakeHash;
+      hash = "sha256-BQNxYWnHlYwwS+JemJPFLLWAgSiEMZIBZ2LIrZjMy88=";
     };
 
     nativeBuildInputs = [
@@ -119,7 +119,11 @@ let
 
     buildPhase = ''
       runHook preBuild
-      pnpm --filter=web --filter=admin --filter=space --filter=live build
+      # The "..." suffix pulls in each app's workspace dependencies (e.g.
+      # @plane/utils, @plane/types) so their own build scripts run first —
+      # without it those internal packages' package.json exports point at
+      # dist files that were never generated.
+      pnpm --reporter=append-only --filter=web... --filter=admin... --filter=space... --filter=live... build
       runHook postBuild
     '';
 
@@ -136,14 +140,18 @@ let
       cp -r apps/web/build/client/. $out/share/plane/web/
       cp -r apps/admin/build/client/. $out/share/plane/admin/
 
-      # space: SSR — keep full build + node_modules for react-router-serve
+      # space: SSR — keep full build + node_modules for react-router-serve.
+      # pnpm's node_modules is a symlink farm into the workspace-root
+      # .pnpm store; -L/--dereference resolves those into real files so
+      # $out is self-contained (a plain cp -r left dangling symlinks
+      # pointing outside $out at the un-copied central store).
       cp -r apps/space/build/. $out/share/plane/space/build/
-      cp -r apps/space/node_modules $out/share/plane/space/
+      cp -rL apps/space/node_modules $out/share/plane/space/
 
       # live: Node.js collaboration server
       cp -r apps/live/dist/. $out/share/plane/live/
       cp apps/live/package.json $out/share/plane/live/
-      cp -r apps/live/node_modules $out/share/plane/live/
+      cp -rL apps/live/node_modules $out/share/plane/live/
 
       runHook postInstall
     '';
