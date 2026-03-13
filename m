From: "Renna Z." <is@renna.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscreen: 1.1.2 -> 1.2.0
Date: Fri, 13 Mar 2026 08:53:29 +0000
Message-ID: <499501.patch.e53897443ea9@nixpkgs.nixlore.dev>
In-Reply-To: <499501@nixpkgs.nixlore.dev>
References: <499501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499501/commits/e53897443ea9a9a0e68206ebde4f4943ae47183b
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openscreen/electron-avoid-phantomjs.patch | 10 ------
 pkgs/by-name/op/openscreen/package.nix        | 31 +++++++++----------
 2 files changed, 14 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch

diff --git a/pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch b/pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch
deleted file mode 100644
index bf93a7887a68..000000000000
--- a/pkgs/by-name/op/openscreen/electron-avoid-phantomjs.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/package.json
-+++ b/package.json
-@@ -63,7 +63,6 @@
-     "autoprefixer": "^10.4.21",
-     "electron": "^39.2.7",
-     "electron-builder": "^24.13.3",
--    "electron-icon-builder": "^2.0.1",
-     "electron-rebuild": "^3.2.9",
-     "eslint": "^8.57.0",
-     "eslint-plugin-react-hooks": "^4.6.0",
\ No newline at end of file
diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index 9f61647ad701..958c102d1365 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -17,16 +17,16 @@ buildNpmPackage (finalAttrs: {
   inherit nodejs;
 
   pname = "openscreen";
-  version = "1.1.2";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "siddharthvaddem";
     repo = "openscreen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NW6GrmWgdLgobYGAoxlSF/ne17A0IzAQBi4LJk2awpw=";
+    hash = "sha256-9vtX6rEwRADbi8bSXOi995UvO6wI3z8ai580nhsXJEM=";
   };
 
-  npmDepsHash = "sha256-IaYSejp4sXEN0KlK7+bmzufGs8D60ZjmFWjO2zMkFrM=";
+  npmDepsHash = "sha256-wYKw8fNuRVJOzR+KMa3DVN3bcT3R5GhKe/xWEH+nt0U=";
 
   npmRebuildFlags = [ "--ignore-scripts" ]; # Prevent running `node-gyp build`
 
@@ -37,12 +37,6 @@ buildNpmPackage (finalAttrs: {
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
 
-  patches = [
-    # Avoid downloading `phantomjs` within the build sandbox
-    # by completely removing `electron-icon-builder`
-    ./electron-avoid-phantomjs.patch
-  ];
-
   buildPhase = ''
     runHook preBuild
 
@@ -53,19 +47,22 @@ buildNpmPackage (finalAttrs: {
       # electronDist needs to be modifiable on Darwin
       cp -r ${electron.dist} electron-dist
       chmod -R u+w electron-dist
+
       # Disable code signing during build on macOS.
-      # https://github.com/electron-userland/electron-builder/blob/fa6fc16/docs/code-signing.md#how-to-disable-code-signing-during-the-build-process-on-macos
-      export CSC_IDENTITY_AUTO_DISCOVERY=false
+      # https://www.electron.build/code-signing-mac.html#how-to-disable-code-signing-during-the-build-process-on-macos
+      npm exec electron-builder -- \
+        --dir \
+        -c.electronDist=electron-dist \
+        -c.electronVersion=${electron.version} \
+        -c.mac.identity=null
     ''}
     ${lib.optionalString stdenv.hostPlatform.isLinux ''
-      ln -s ${electron.dist} electron-dist
+      npm exec electron-builder -- \
+        --dir \
+        -c.electronDist=${electron.dist} \
+        -c.electronVersion=${electron.version}
     ''}
 
-    npm exec electron-builder -- \
-      --dir \
-      -c.electronDist=electron-dist \
-      -c.electronVersion=${electron.version}
-
     runHook postBuild
   '';
 
