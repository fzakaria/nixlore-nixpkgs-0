From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitejs: 7.3.1 -> 8.3.7
Date: Mon, 09 Nov 2026 13:54:07 +0000
Message-ID: <585481.patch.7d12fbdb38fb@nixpkgs.nixlore.dev>
In-Reply-To: <585481@nixpkgs.nixlore.dev>
References: <585481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585481/commits/7d12fbdb38fbc2d345c7bd0ac4abab11fcb7ca3a
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vitejs/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/vitejs/package.nix b/pkgs/by-name/vi/vitejs/package.nix
index c1829197c7ad..1f8626448e15 100644
--- a/pkgs/by-name/vi/vitejs/package.nix
+++ b/pkgs/by-name/vi/vitejs/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pnpm_10,
+  pnpm_12,
   nodejs_24,
   makeWrapper,
   pnpmConfigHook,
@@ -11,20 +11,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vitejs";
-  version = "7.3.1";
+  version = "8.3.7";
 
   src = fetchFromGitHub {
     owner = "vitejs";
     repo = "vite";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ewtFvWeNFb6LowvA83p53+ilsMDugLzXK1I63lhZUAU=";
+    hash = "sha256-B0vH2vzeWdeDD8KW3yfh7iAudw5zhIa0GpSnVUhYfPI=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     nodejs_24
     pnpmConfigHook
-    pnpm_10
+    pnpm_12
   ];
 
   pnpmWorkspaces = [ "vite" ];
@@ -35,14 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
       src
       pnpmWorkspaces
       ;
-    fetcherVersion = 3;
-    hash = "sha256-02s37dcEvxFlaGO+RNxTMPuTV0/sx7hiX1Nzc3A/qro=";
+    fetcherVersion = 5;
+    hash = "sha256-87uHGALbfIg4nyk6ZcnFzuDrnHqjGIoDOdJkVyI6LW4=";
   };
 
   buildPhase = ''
     runHook preBuild
 
-    pnpm --filter=vite build
+    rm -rf packages/vite/dist
+    pnpm --filter=vite build-bundle
+    pnpm --filter=vite build-types
 
     runHook postBuild
   '';
