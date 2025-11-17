From: "Pau Kailfer" <pau@kaifler.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typespec: remove pnpm version requirement better
Date: Mon, 17 Nov 2025 12:37:43 +0000
Message-ID: <462567.patch.ae253fc75c21@nixpkgs.nixlore.dev>
In-Reply-To: <462567@nixpkgs.nixlore.dev>
References: <462567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462567/commits/ae253fc75c21d58ca28bcf995ca77a4c73d5e503
X-GitHub-Login: PauKaifler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typespec/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typespec/package.nix b/pkgs/by-name/ty/typespec/package.nix
index 2a06e30892ea..0135c752b1ca 100644
--- a/pkgs/by-name/ty/typespec/package.nix
+++ b/pkgs/by-name/ty/typespec/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  jq,
   makeWrapper,
+  moreutils,
   nix-update-script,
   nodejs,
   pnpm,
@@ -24,7 +26,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    jq
     makeWrapper
+    moreutils
     nodejs
     pnpm.configHook
   ];
@@ -45,8 +49,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   postPatch = ''
     # The `packageManager` attribute matches the version _exactly_, which makes
     # the build fail if it doesn't match exactly.
-    substituteInPlace package.json \
-      --replace-fail '"packageManager": "pnpm@10.11.0"' '"packageManager": "pnpm"'
+    jq 'del(.packageManager)' package.json | sponge package.json
     # `fetchFromGitHub` doesn't clone via git and thus installing would otherwise fail.
     substituteInPlace packages/compiler/scripts/generate-manifest.js \
       --replace-fail 'execSync("git rev-parse HEAD").toString().trim()' '"${finalAttrs.src.rev}"'
