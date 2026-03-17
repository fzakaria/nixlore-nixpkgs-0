From: "oenu" <51684443+oenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vitejs: 7.3.1 -> 8.0.0
Date: Tue, 17 Mar 2026 00:45:09 +0000
Message-ID: <500572.patch.4aaac3247a31@nixpkgs.nixlore.dev>
In-Reply-To: <500572@nixpkgs.nixlore.dev>
References: <500572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500572/commits/4aaac3247a31d4982520dc9f3994e82e0bc6d87d
X-GitHub-Login: oenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vitejs/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vitejs/package.nix b/pkgs/by-name/vi/vitejs/package.nix
index c1829197c7ad..a9f4ae0cf346 100644
--- a/pkgs/by-name/vi/vitejs/package.nix
+++ b/pkgs/by-name/vi/vitejs/package.nix
@@ -7,17 +7,18 @@
   makeWrapper,
   pnpmConfigHook,
   fetchPnpmDeps,
+  autoPatchelfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vitejs";
-  version = "7.3.1";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     owner = "vitejs";
     repo = "vite";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ewtFvWeNFb6LowvA83p53+ilsMDugLzXK1I63lhZUAU=";
+    hash = "sha256-jcDrGPxTTIQ1mv1wZj5fAqZcfzcXUPoNjeOGg3LHrM8=";
   };
 
   nativeBuildInputs = [
@@ -25,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs_24
     pnpmConfigHook
     pnpm_10
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
   ];
 
   pnpmWorkspaces = [ "vite" ];
@@ -36,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     fetcherVersion = 3;
-    hash = "sha256-02s37dcEvxFlaGO+RNxTMPuTV0/sx7hiX1Nzc3A/qro=";
+    hash = "sha256-b1JixDkowPI2cl1NSUD+rSyGH5oA7kU07Of1Yi/qPbM=";
   };
 
   buildPhase = ''
