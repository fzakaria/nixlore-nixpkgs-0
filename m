From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/87] mo-viewer: 1.6.9 -> 1.7.0
Date: Tue, 01 Dec 2026 15:28:14 +0000
Message-ID: <596149.patch.7800f1ee5060@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/7800f1ee5060454f162d1f33de80aeb1757adb98
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/k1LoW/mo/releases/tag/v1.7.0

Drop the obsolete pnpm.executionEnv workaround. Remove pnpm’s pinned Node runtime from both the frontend manifest and lockfile so the dependency store is platform-independent and the build uses nixpkgs Node.

Assisted-by: Pi-Bolt (DeepSeek V4.1 Flash, OpenAI)
---
 pkgs/by-name/mo/mo-viewer/package.nix | 35 ++++++++++++++++++---------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mo/mo-viewer/package.nix b/pkgs/by-name/mo/mo-viewer/package.nix
index 4f3333831399..89c02e5e3b50 100644
--- a/pkgs/by-name/mo/mo-viewer/package.nix
+++ b/pkgs/by-name/mo/mo-viewer/package.nix
@@ -4,9 +4,10 @@
   buildGoModule,
   fetchFromGitHub,
   fetchPnpmDeps,
+  applyPatches,
+  yq,
   nodejs,
   pnpm_10,
-  jq,
   pnpmConfigHook,
   installShellFiles,
   versionCheckHook,
@@ -15,18 +16,34 @@
 
 buildGoModule (finalAttrs: {
   pname = "mo-viewer";
-  version = "1.6.9";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "k1LoW";
     repo = "mo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BXGMjybhKZzw+yae478EP2j3cKw/ZbJMrW342W8ZCmY=";
+    hash = "sha256-EaL0dU4rR3Kg5tuOHgu3374EACqr4X9zrrJ+tn0LEbw=";
   };
 
   frontend = stdenvNoCC.mkDerivation (finalFrontendAttrs: {
     pname = "${finalAttrs.pname}-frontend";
-    inherit (finalAttrs) version src;
+    inherit (finalAttrs) version;
+
+    src = applyPatches {
+      inherit (finalAttrs) src;
+      nativeBuildInputs = [ yq ];
+      postPatch = ''
+        pushd internal/frontend
+        yq 'del(.devEngines.runtime)' package.json > package.json.tmp
+        mv package.json.tmp package.json
+        yq -yi '
+          del(.importers["."].devDependencies.node)
+          | del(.packages | .[keys[] | select(startswith("node@runtime:"))])
+          | del(.snapshots | .[keys[] | select(startswith("node@runtime:"))])
+        ' pnpm-lock.yaml
+        popd
+      '';
+    };
 
     pnpmRoot = "internal/frontend";
 
@@ -35,21 +52,15 @@ buildGoModule (finalAttrs: {
       sourceRoot = "${finalFrontendAttrs.src.name}/internal/frontend";
       pnpm = pnpm_10;
       fetcherVersion = 4;
-      hash = "sha256-jnajsNerQ6VCOvgP5PQSG/SL+98SD+AXQXg2s0fC9xE=";
+      hash = "sha256-onQyMpGWs+FQbKoPQQrm62ZcenKc7O6Pqiu2LqvZgpI=";
     };
 
     nativeBuildInputs = [
       nodejs
       pnpm_10
       pnpmConfigHook
-      jq
     ];
 
-    postPatch = ''
-      jq 'del(.pnpm.executionEnv)' internal/frontend/package.json > internal/frontend/package.json.tmp
-      mv internal/frontend/package.json.tmp internal/frontend/package.json
-    '';
-
     buildPhase = ''
       runHook preBuild
       pnpm -C internal/frontend run build
@@ -63,7 +74,7 @@ buildGoModule (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-v1EfsHryyLfv9/ZzVazSMFySio62upqsB33eLV6LZZU=";
+  vendorHash = "sha256-b9jVZg4PByGyF/dLn9w2PT5lHsQMLdnx4jGloRj8EJo=";
 
   preBuild = ''
     cp -r ${finalAttrs.frontend} internal/static/dist
