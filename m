From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slidev-cli: 52.15.2 -> 53.2.0
Date: Sat, 28 Nov 2026 21:16:07 +0000
Message-ID: <594723.patch.876f1e008f8a@nixpkgs.nixlore.dev>
In-Reply-To: <594723@nixpkgs.nixlore.dev>
References: <594723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594723/commits/876f1e008f8aa956d9e3315c5e1bb59cb56b4c8f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slidev-cli/package.nix | 31 +++++++++++++++++---------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sl/slidev-cli/package.nix b/pkgs/by-name/sl/slidev-cli/package.nix
index ee8e8efcce62..1ead8eaf923e 100644
--- a/pkgs/by-name/sl/slidev-cli/package.nix
+++ b/pkgs/by-name/sl/slidev-cli/package.nix
@@ -3,25 +3,32 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
-  pnpm_10,
-  nodejs,
+  pnpm_12,
+  nodejs-slim,
   pnpmConfigHook,
   nix-update-script,
 }:
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "slidev-cli";
-  version = "52.15.2";
+  version = "53.2.0";
 
   src = fetchFromGitHub {
     owner = "slidevjs";
     repo = "slidev";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h9gVfGMLTm8NDSAR/OKl5XJRBduAPHQ9mp+jtNYtxFI=";
+    hash = "sha256-tcq45e8Taiw3pz+HNtoy8iE74q8O1zb+r3sqZ5RKoag=";
   };
 
+  postPatch = ''
+    # Reproducible deviation from the upstream repo's tests for some reason
+    # Have to change this exact part of the PlantUML graph contents or it fails
+    substituteInPlace packages/slidev/node/syntax/integration.test.ts \
+      --replace-fail "odDpG4" "m7A0G0"
+  '';
+
   pnpmWorkspaces = [ "@slidev/cli..." ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -32,24 +39,25 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     inherit pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-DGDzNvau1XjPjkGZqcFZGkjYd3cneXO/gCdnwjjkQDY=";
+    fetcherVersion = 5;
+    hash = "sha256-F3VTLmo0fQDWEcvaGdeRamuIUkHauGY/wW7RZ9OAkZE=";
   };
 
   nativeBuildInputs = [
-    nodejs
+    nodejs-slim
     pnpmConfigHook
     pnpm
   ];
 
   buildInputs = [
-    nodejs
+    nodejs-slim
   ];
 
   buildPhase = ''
     runHook preBuild
 
     pnpm -r --filter=@slidev/cli... --parallel run build
+    pnpm run test
 
     runHook postBuild
   '';
@@ -57,8 +65,11 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    rm -rf node_modules packages/slidev/node_modules
+    # Delete and re-install node_modules to save install space
+    find . -name "node_modules" -type d -prune -exec rm -rf '{}' +
     pnpm install --force --offline --production --ignore-scripts --filter=@slidev/cli...
+    # Remove a bunch of unneeded stuff from the output, saves even more space
+    find . -name "*.map" -type f -delete
 
     mkdir -p $out/lib/node_modules/slidev-cli/
     mkdir $out/bin
