From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ocis: Migrate to pnpmBuildHook
Date: Wed, 04 Feb 2026 21:13:58 +0000
Message-ID: <487046.patch.e78c0f2e4d58@nixpkgs.nixlore.dev>
In-Reply-To: <487046@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046/commits/e78c0f2e4d588646bc4915ee5772ad1f5dfcc0e5
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocis/web.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/oc/ocis/web.nix b/pkgs/by-name/oc/ocis/web.nix
index 8aa78a3d340c..c4b1b3df0315 100644
--- a/pkgs/by-name/oc/ocis/web.nix
+++ b/pkgs/by-name/oc/ocis/web.nix
@@ -5,6 +5,7 @@
   pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
+  pnpmBuildHook,
   fetchFromGitHub,
 }:
 stdenvNoCC.mkDerivation rec {
@@ -21,15 +22,10 @@ stdenvNoCC.mkDerivation rec {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
+    pnpmBuildHook
     pnpm_9
   ];
 
-  buildPhase = ''
-    runHook preBuild
-    pnpm build
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share
