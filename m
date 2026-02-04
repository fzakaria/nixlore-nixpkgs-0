From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] siyuan: Migrate to pnpmBuildHook
Date: Wed, 04 Feb 2026 21:14:00 +0000
Message-ID: <487046.patch.d4f73d9f235f@nixpkgs.nixlore.dev>
In-Reply-To: <487046@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046/commits/d4f73d9f235fea1d446163c016801a889067c2a8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siyuan/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
index 88c6090f1809..66e82b19253e 100644
--- a/pkgs/by-name/si/siyuan/package.nix
+++ b/pkgs/by-name/si/siyuan/package.nix
@@ -9,6 +9,7 @@
   pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
+  pnpmBuildHook,
   electron,
   makeWrapper,
   makeDesktopItem,
@@ -84,6 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm
   ]
   ++ lib.optionals isLinux [
+    pnpmBuildHook
     makeWrapper
     copyDesktopItems
   ]
@@ -120,11 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     chmod -R u+w electron-dist
   '';
 
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm build
-
+  postBuild = ''
     electronBuilderArgs=(
       --dir
       --config electron-builder-${platformId}.yml
@@ -134,8 +132,6 @@ stdenv.mkDerivation (finalAttrs: {
     )
 
     npm exec electron-builder -- "''${electronBuilderArgs[@]}"
-
-    runHook postBuild
   '';
 
   installPhase = ''
