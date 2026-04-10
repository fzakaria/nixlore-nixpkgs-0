From: "halfwhey" <thehalfwhey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] obsidian-headless: ensure better-sqlite is built
Date: Fri, 10 Apr 2026 01:15:07 +0000
Message-ID: <508487.patch.5b69078aef24@nixpkgs.nixlore.dev>
In-Reply-To: <508487@nixpkgs.nixlore.dev>
References: <508487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508487/commits/5b69078aef24381d199067ea447630269c334f8a
X-GitHub-Login: halfwhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obsidian-headless/package.nix | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
index 997c72b6cb23..f39ccbcaaf75 100644
--- a/pkgs/by-name/ob/obsidian-headless/package.nix
+++ b/pkgs/by-name/ob/obsidian-headless/package.nix
@@ -3,12 +3,20 @@
   stdenv,
   fetchFromGitHub,
   nodejs,
+  srcOnly,
+  removeReferencesTo,
+  node-gyp,
   pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeWrapper,
+  python3,
+  cctools,
 }:
 
+let
+  nodeSources = srcOnly nodejs;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "obsidian-headless";
   version = "0.0.9";
@@ -37,16 +45,31 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     nodejs
+    node-gyp
     pnpmConfigHook
     pnpm_9
     makeWrapper
+    python3
+    removeReferencesTo
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools.libtool
   ];
 
   postPatch = ''
     cp ${./pnpm-lock.yaml} ./pnpm-lock.yaml
   '';
 
-  dontBuild = true;
+  buildPhase = ''
+    runHook preBuild
+
+    pushd node_modules/better-sqlite3
+    npm run build-release --offline "--nodedir=${nodeSources}"
+    find build -type f -exec remove-references-to -t "${nodeSources}" {} \;
+    popd
+
+    runHook postBuild
+  '';
 
   installPhase = ''
     runHook preInstall
