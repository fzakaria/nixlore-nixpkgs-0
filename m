From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] emmet-language-server: use pnpmBuildHook
Date: Tue, 14 Jul 2026 17:08:18 +0000
Message-ID: <541878.patch.9bca71489c8e@nixpkgs.nixlore.dev>
In-Reply-To: <541878@nixpkgs.nixlore.dev>
References: <541878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541878/commits/9bca71489c8e771af94f33c1c24b0799a166f6e0
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1895e86a06399b28b134ef3e6705e7801077fe8d)
---
 pkgs/by-name/em/emmet-language-server/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index 98573d93e361..e0355d68f2e4 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -5,6 +5,7 @@
   pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
+  pnpmBuildHook,
   fetchFromGitHub,
   nix-update-script,
 }:
@@ -29,18 +30,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
+    pnpmBuildHook
     pnpm_9
   ];
 
-  buildPhase = ''
-    runHook preBuild
-
-    # TODO: use deploy after resolved https://github.com/pnpm/pnpm/issues/5315
-    pnpm build
-
-    runHook postBuild
-  '';
-
   # remove unnecessary and non-deterministic files
   preInstall = ''
     CI=true pnpm --ignore-scripts --prod prune
