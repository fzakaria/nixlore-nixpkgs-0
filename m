From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: do not use the build drv's build inputs in the FOD
Date: Mon, 03 Aug 2026 21:22:29 +0000
Message-ID: <548940.patch.8430c52ef7ee@nixpkgs.nixlore.dev>
In-Reply-To: <548940@nixpkgs.nixlore.dev>
References: <548940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548940/commits/8430c52ef7ee2a8eedbd5185a0ed76856d0c1c03
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes supporting setupHooks much more painful.
---
 pkgs/build-support/go/module.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index b9722cc413a6..c71769710413 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -93,7 +93,7 @@ lib.extendMkDerivation {
               in
               "${prefix}go-modules${suffix}";
 
-            nativeBuildInputs = (finalAttrs.nativeBuildInputs or [ ]) ++ [
+            nativeBuildInputs = args.modNativeBuildInputs or [ ] ++ [
               go
               gitMinimal
               cacert
@@ -109,7 +109,7 @@ lib.extendMkDerivation {
             patches = finalAttrs.patches or [ ];
             patchFlags = finalAttrs.patchFlags or [ ];
             postPatch = finalAttrs.postPatch or "";
-            preBuild = finalAttrs.preBuild or "";
+            preBuild = finalAttrs.modPreBuild or "";
             postBuild = finalAttrs.modPostBuild or "";
             sourceRoot = finalAttrs.sourceRoot or "";
             setSourceRoot = finalAttrs.setSourceRoot or "";
