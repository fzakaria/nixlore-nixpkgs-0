From: "jasonxue" <jason@xuechunxi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish-lsp: 1.0.10 -> 1.1.0
Date: Thu, 23 Oct 2025 13:44:46 +0000
Message-ID: <454909.patch.f433ce8df078@nixpkgs.nixlore.dev>
In-Reply-To: <454909@nixpkgs.nixlore.dev>
References: <454909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454909/commits/f433ce8df078c49800c367ce42b7597bc98418e9
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish-lsp/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index db890e335e36..8d32d7cc62ef 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -15,18 +15,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fish-lsp";
-  version = "1.0.10";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "ndonfris";
     repo = "fish-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OZiqEef4jE1H47mweVCzhaRCSsFdpgUdCSuhWRz2n2M=";
+    hash = "sha256-4Cbqx2H4K1ZA6SNFOREj9njrz2ljiQ6FecM2SsGwR80=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-N9P2mmqAfbg/Kpqx+vZbb+fhaD1I/3UjiJaEqFPJyO0=";
+    hash = "sha256-dh2XlD6MW67donzLHSbdZPMNL5JhVH7Sb71IbbO+54c=";
   };
 
   nativeBuildInputs = [
@@ -39,15 +39,17 @@ stdenv.mkDerivation (finalAttrs: {
     fish
   ];
 
-  yarnBuildScript = "setup";
+  yarnBuildScript = "build:npm";
 
   postBuild = ''
-    yarn --offline compile
+    yarn --offline build:types
   '';
 
   # We do it in postPatch, since it needs to be fixed before buildPhase
   postPatch = ''
-    patchShebangs bin/fish-lsp
+    if [ -e bin/fish-lsp ]; then
+      patchShebangs bin/fish-lsp
+    fi
   '';
 
   installPhase = ''
@@ -57,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r . $out/share/fish-lsp
 
     makeWrapper ${lib.getExe nodejs} "$out/bin/fish-lsp" \
-      --add-flags "$out/share/fish-lsp/out/cli.js" \
+      --add-flags "$out/share/fish-lsp/dist/fish-lsp" \
       --prefix PATH : "${
         lib.makeBinPath [
           fish
