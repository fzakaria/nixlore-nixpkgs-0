From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktf-cli: pin to nodejs 22
Date: Mon, 26 Jan 2026 12:41:08 +0000
Message-ID: <483989.patch.ff7b6337fdba@nixpkgs.nixlore.dev>
In-Reply-To: <483989@nixpkgs.nixlore.dev>
References: <483989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483989/commits/ff7b6337fdbac8d18f09fcb0fd1c768438a94f97
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdktf-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cd/cdktf-cli/package.nix b/pkgs/by-name/cd/cdktf-cli/package.nix
index 7d338e863da8..9df192c8d775 100644
--- a/pkgs/by-name/cd/cdktf-cli/package.nix
+++ b/pkgs/by-name/cd/cdktf-cli/package.nix
@@ -8,7 +8,7 @@
   fixup-yarn-lock,
   go,
   makeWrapper,
-  nodejs,
+  nodejs_22,
   nix-update-script,
   patchelf,
   removeReferencesTo,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     fixup-yarn-lock
     go
     makeWrapper
-    nodejs
+    nodejs_22
     patchelf
     removeReferencesTo
     yarn
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/lib/node_modules/cdktf-cli"
     cp -rL node_modules packages/cdktf-cli/bundle packages/cdktf-cli/package.json "$out/lib/node_modules/cdktf-cli/"
 
-    makeWrapper "${lib.getExe nodejs}" "$out/bin/cdktf" \
+    makeWrapper "${lib.getExe nodejs_22}" "$out/bin/cdktf" \
       --add-flags "$out/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js"
 
     runHook postInstall
