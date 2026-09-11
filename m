From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] renovate: 43.214.1 -> 44.13.1
Date: Fri, 11 Sep 2026 10:38:41 +0000
Message-ID: <562236.patch.4e25826560c7@nixpkgs.nixlore.dev>
In-Reply-To: <562236@nixpkgs.nixlore.dev>
References: <562236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562236/commits/4e25826560c7ef8fe2c59595f667e31bf96f5648
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/renovatebot/renovate/compare/43.214.1...44.13.1

Changelog: https://github.com/renovatebot/renovate/releases/tag/44.13.1
(cherry picked from commit dfa5252629b13304a520f112b3f683a62c68b38d)
---
 pkgs/by-name/re/renovate/package.nix | 46 +++++++++++++---------------
 1 file changed, 22 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 9f41bfb92f9c..25f3261ab9b4 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   nodejs_24,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   python3,
@@ -15,18 +15,20 @@
   yq-go,
   cctools,
 }:
+
 let
   nodejs = nodejs_24;
+  pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "43.214.1";
+  version = "44.13.1";
 
   src = fetchFromGitHub {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-S5ixP4Dp/YDv23kE5lvmp/Px6GrF9B6/wwSiKUwVWhA=";
+    hash = "sha256-2N+dQnuQwQNt7SZlIYq0CT2dRMiOF947MJZZ8BhZpcI=";
   };
 
   postPatch = ''
@@ -38,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     nodejs
     pnpmConfigHook
-    pnpm_10
+    pnpm
     python3
     yq-go
   ]
@@ -49,37 +51,33 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-A8aL5ZF0tFKi0uCXxOQMzxByAIVyt76wnLvolFVYKuI=";
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-xm4H+PIpVcisw8wKz77+v6iCcwEpkpLZ6awtwXPNBc8=";
   };
 
-  env.COREPACK_ENABLE_STRICT = 0;
+  env = {
+    COREPACK_ENABLE_STRICT = 0;
+    # Required for node-gyp to find headers.
+    npm_config_nodedir = nodejs;
+  };
 
   buildPhase = ''
     runHook preBuild
 
     # relax nodejs version
     yq '.engines.node = "${nodejs.version}"' -i package.json
-
-    pnpm build
-    find -name 'node_modules' -type d -exec rm -rf {} \; || true
-    pnpm install --offline --prod --ignore-scripts
   ''
-  # The optional dependencies re2 and better-sqlite3 are not built by pnpm and need to be built manually.
-  # If re2 is not built, you will get an annoying warning when you run renovate.
-  # better-sqlite3 is required.
+  # pnpm install gets run with --ignore-scripts so we need to manually build native dependencies (e.g. re2)
+  # Keep https://github.com/renovatebot/renovate/blob/main/pnpm-workspace.yaml#L9 in mind when updating,
+  # new native dependencies could bloat up binary size.
   + ''
-    pushd node_modules/.pnpm/re2*/node_modules/re2
-
-    mkdir -p $HOME/.node-gyp/${nodejs.version}
-    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
-    export npm_config_nodedir=${nodejs}
-    npm run rebuild
-    rm -rf build/Release/{obj.target,.deps} vendor
+    pnpm rebuild
+    rm -rf node_modules/.pnpm/re2*/node_modules/re2/build/Release/{obj.target,.deps} \
+      node_modules/.pnpm/re2*/node_modules/re2/vendor
 
-    popd
+    pnpm build
+    pnpm prune --prod --ignore-scripts
 
     runHook postBuild
   '';
