From: "halfwhey" <thehalfwhey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] obsidian-headless: delete build files
Date: Fri, 10 Apr 2026 01:15:08 +0000
Message-ID: <508487.patch.16995d8d8957@nixpkgs.nixlore.dev>
In-Reply-To: <508487@nixpkgs.nixlore.dev>
References: <508487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508487/commits/16995d8d8957396c23d841d5b47e552415c726f4
X-GitHub-Login: halfwhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian-headless/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
index f39ccbcaaf75..4de1289b051f 100644
--- a/pkgs/by-name/ob/obsidian-headless/package.nix
+++ b/pkgs/by-name/ob/obsidian-headless/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   nodejs,
   srcOnly,
-  removeReferencesTo,
   node-gyp,
   pnpm_9,
   fetchPnpmDeps,
@@ -50,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm_9
     makeWrapper
     python3
-    removeReferencesTo
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools.libtool
@@ -65,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     pushd node_modules/better-sqlite3
     npm run build-release --offline "--nodedir=${nodeSources}"
-    find build -type f -exec remove-references-to -t "${nodeSources}" {} \;
+    find build -type f -not -path 'build/Release/better_sqlite3.node' -delete
     popd
 
     runHook postBuild
