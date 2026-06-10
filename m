From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stylelint-lsp: use pnpmBuildHook
Date: Wed, 10 Jun 2026 23:56:09 +0000
Message-ID: <530550.patch.ec8950a3460a@nixpkgs.nixlore.dev>
In-Reply-To: <530550@nixpkgs.nixlore.dev>
References: <530550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530550/commits/ec8950a3460adca8b7738b231bcb01812ee7fe28
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylelint-lsp/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/st/stylelint-lsp/package.nix b/pkgs/by-name/st/stylelint-lsp/package.nix
index b78025195b8d..91f8f1144de2 100644
--- a/pkgs/by-name/st/stylelint-lsp/package.nix
+++ b/pkgs/by-name/st/stylelint-lsp/package.nix
@@ -5,6 +5,7 @@
   pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
+  pnpmBuildHook,
   stdenvNoCC,
   nix-update-script,
 }:
@@ -25,6 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pnpmConfigHook
+    pnpmBuildHook
     pnpm_9
   ];
 
@@ -35,14 +37,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-qzUvA00ujnIibQAONOPlp5BsXcwQb/gQvOPp83hMT5A=";
   };
 
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm build
-
-    runHook postBuild
-  '';
-
   preInstall = ''
     # remove unnecessary files
     CI=true pnpm --ignore-scripts prune --prod
