From: "Seth Speaks" <sspeaks610@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailspring: fix indefinite build hang during electron packaging
Date: Fri, 26 Jun 2026 22:42:08 +0000
Message-ID: <535845.patch.2462ba22c64f@nixpkgs.nixlore.dev>
In-Reply-To: <535845@nixpkgs.nixlore.dev>
References: <535845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535845/commits/2462ba22c64f28dae65999c867e6f0528d590ff4
X-GitHub-Login: sspeaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@electron/packager unpacks an Electron release zip with extract-zip, but
extract-zip (2.0.1) intermittently deadlocks mid-extraction on newer Node
due to a lost stream-completion event, hanging the build forever with no
progress. Being timing-dependent, it passed nixpkgs-review but hangs on
Hydra.

We already have an unpacked Electron dist, so hand it to @electron/packager
directly and replace its extract step with a recursive copy, avoiding
extract-zip entirely. Drop the now-unused zip nativeBuildInput.

Fixes #535781
---
 pkgs/by-name/ma/mailspring/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index d1e320d9d25b..82276f6019c4 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -7,7 +7,6 @@
   makeBinaryWrapper,
   pkg-config,
   wrapGAppsHook3,
-  zip,
 
   electron_41,
   html-tidy,
@@ -67,7 +66,6 @@ buildNpmPackage (finalAttrs: {
     makeBinaryWrapper
     pkg-config
     wrapGAppsHook3
-    zip
   ];
 
   npmFlags = [ "--ignore-scripts" ];
@@ -97,20 +95,26 @@ buildNpmPackage (finalAttrs: {
     export npm_config_target="${electron.version}"
     export npm_config_nodedir="${electron.headers}"
 
-    # Create the electron archive to be used by electron-packager
+    # Provide a pre-extracted electron dist for @electron/packager.
     cp -r ${electron.dist} electron-dist
     chmod -R u+w electron-dist
 
-    pushd electron-dist
-    zip -0Xqr ../electron.zip .
-    popd
-
-    rm -r electron-dist
-
-    # force @electron/packager to use our electron instead of downloading it
+    # Force @electron/packager to use our electron instead of downloading it.
+    #
+    # @electron/packager normally unzips an electron release archive, but its
+    # extract-zip dependency intermittently deadlocks mid-extraction on newer
+    # node (a lost stream-completion event leaves the build hung forever, see
+    # https://github.com/NixOS/nixpkgs/issues/535781). Since we already have an
+    # unpacked dist, hand it to @electron/packager directly and turn its
+    # extract step into a plain recursive copy, avoiding extract-zip entirely.
     substituteInPlace \
       node_modules/@electron/packager/dist/packager.js \
-      --replace-fail "await this.getElectronZipPath(downloadOpts)" "'$(pwd)/electron.zip'"
+      --replace-fail "await this.getElectronZipPath(downloadOpts)" "'$(pwd)/electron-dist'"
+
+    substituteInPlace \
+      node_modules/@electron/packager/dist/unzip.js \
+      --replace-fail "await (0, extract_zip_1.default)(zipPath, { dir: targetDir });" \
+      "require('fs').cpSync(zipPath, targetDir, { recursive: true, dereference: true });"
 
     pushd app
     npm rebuild
