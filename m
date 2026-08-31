From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uppy-companion: save 40mb on installation
Date: Mon, 31 Aug 2026 15:58:41 +0000
Message-ID: <558456.patch.3816ba8561d9@nixpkgs.nixlore.dev>
In-Reply-To: <558456@nixpkgs.nixlore.dev>
References: <558456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558456/commits/3816ba8561d9fef5c234c6e28d3e5283a1ef4953
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of trimming deps after install, just prune before and then we
don't have to manually filter either. Problem solved! Saves ~40mb of
installation size with literally 0 downside.
---
 pkgs/by-name/up/uppy-companion/package.nix | 24 +++++++++++++---------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/up/uppy-companion/package.nix b/pkgs/by-name/up/uppy-companion/package.nix
index 30dea050c6e0..db022758e528 100644
--- a/pkgs/by-name/up/uppy-companion/package.nix
+++ b/pkgs/by-name/up/uppy-companion/package.nix
@@ -52,19 +52,23 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib/packages/@uppy
-    mkdir $out/bin
-    mv packages/@uppy/companion $out/lib/packages/@uppy/companion
-    # Remove extra files
-    rm -rf $out/lib/packages/@uppy/companion/{*.md,LICENSE,Makefile,.*ignore,infra/,output/,test/,__mocks__/,*/json}
-    # Remove dev dependencies
-    rm -rf $out/lib/packages/@uppy/companion/node_modules/{.bin,webpack*,update*,tyepscript,jest*,eslint*,{@,}esbuild,{@,}rollup,terser,@types,execa,http-proxy,nock,supertest,vite*}
+    export yarnTmpDir=$(mktemp -d)
+    export yarnPack=$yarnTmpDir/yarn-pack.tgz
 
-    # Link final binary
-    ln -s $out/lib/packages/@uppy/companion/bin/companion $out/bin/companion
+    mkdir -p $out/lib/node_modules/@uppy/companion $out/bin
 
-    patchShebangs $out/bin/companion
+    pushd packages/@uppy/companion
 
+    yarn pack -o $yarnPack
+    tar xvf $yarnPack -C $out/lib/node_modules/@uppy/companion --strip-components 1 package/
+
+    rm -rf node_modules
+    yarn workspaces focus --production
+    find node_modules -maxdepth 1 -type d -empty -delete
+    cp -r node_modules $out/lib/node_modules/@uppy/companion/node_modules
+    popd
+
+    ln -s $out/lib/node_modules/@uppy/companion/bin/companion $out/bin/companion
     runHook postInstall
   '';
 
