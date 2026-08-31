From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] open-design: pin to nodejs_22 to avoid better-sqlite3 crash on Node 24.19.0
Date: Mon, 31 Aug 2026 21:11:46 +0000
Message-ID: <558551.patch.341b0984670f@nixpkgs.nixlore.dev>
In-Reply-To: <558551@nixpkgs.nixlore.dev>
References: <558551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558551/commits/341b0984670f2656150acf1961710b751c6f21fd
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

open-design 0.21.1 depends on better-sqlite3 12.10.0 and currently runs via nodejs_24, which in nixpkgs resolves to Node 24.19.0.

On this combination, od aborts in native addon teardown with:

node::RemoveEnvironmentCleanupHook(...): Assertion failed: (env) != nullptr

The stack points at better_sqlite3.node (Statement::~Statement()), so this is a runtime compatibility regression in the Node 24.19.0 + better-sqlite3 12.x combination, not a prebuilt ABI mismatch. Rebuilding better-sqlite3 from source therefore does not fix the crash.

Pin the package to nodejs_22 as a minimal workaround until upstream updates better-sqlite3 / resolves Node 24 compatibility.

Signed-off-by: ReStranger <restranger@disroot.org>
---
 pkgs/by-name/op/open-design/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/open-design/package.nix b/pkgs/by-name/op/open-design/package.nix
index 8560aea5eabc..2a6398cd61b4 100644
--- a/pkgs/by-name/op/open-design/package.nix
+++ b/pkgs/by-name/op/open-design/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
-  nodejs_24,
+  nodejs_22,
   pnpm_10,
   pnpmConfigHook,
   makeWrapper,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    nodejs_24
+    nodejs_22
     pnpm_10
     pnpmConfigHook
     makeWrapper
@@ -90,9 +90,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    export npm_config_nodedir=${nodejs_24}
+    export npm_config_nodedir=${nodejs_22}
     export npm_config_build_from_source=true
-    export PATH="${nodejs_24}/lib/node_modules/npm/bin/node-gyp-bin:$PATH"
+    export PATH="${nodejs_22}/lib/node_modules/npm/bin/node-gyp-bin:$PATH"
 
     bsq_dir=$(find node_modules/.pnpm -mindepth 2 -maxdepth 4 \
       -type d -path '*/better-sqlite3@*/node_modules/better-sqlite3' \
@@ -201,7 +201,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf $out/lib/open-design/shells 2>/dev/null || true
 
     chmod +x $out/lib/open-design/apps/daemon/dist/cli.js
-    makeWrapper ${lib.getExe nodejs_24} $out/bin/od \
+    makeWrapper ${lib.getExe nodejs_22} $out/bin/od \
       --add-flags $out/lib/open-design/apps/daemon/dist/cli.js \
       --set NODE_ENV production \
       --run 'if [ -z "$OD_DATA_DIR" ]; then export OD_DATA_DIR="$HOME/.od"; fi'
