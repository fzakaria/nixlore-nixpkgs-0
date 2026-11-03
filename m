From: "Linus Emmerich" <emmerichlinus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-drive-cli: fix build errors with new bun 1.4.4
Date: Tue, 03 Nov 2026 19:32:33 +0000
Message-ID: <582801.patch.30d0b522cf56@nixpkgs.nixlore.dev>
In-Reply-To: <582801@nixpkgs.nixlore.dev>
References: <582801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582801/commits/30d0b522cf56dc23a0e20b39bed0e69367f0f6e0
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-drive-cli/package.nix | 44 +++++++++++---------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
index 11f1da221f22..f122d621f205 100644
--- a/pkgs/by-name/pr/proton-drive-cli/package.nix
+++ b/pkgs/by-name/pr/proton-drive-cli/package.nix
@@ -36,10 +36,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     CLI_VERSION = finalAttrs.version;
   };
 
-  # cli/tsconfig.json compiles the SDK packages from client/js and
-  # incubating/account/js, which cannot see their dependencies in the isolated
-  # node_modules. Use the copies in node_modules instead, like for crypto.
   postPatch = ''
+    # Upstream does not allow newer bun versions, remove when they fix it.
+    substituteInPlace package.json --replace-fail '"bun": "1.' '"bun": "^1.'
+    # cli/tsconfig.json compiles the SDK packages from client/js and
+    # incubating/account/js, which cannot see their dependencies in the isolated
+    # node_modules. Use the copies in node_modules instead.
     substituteInPlace tsconfig.json \
       --replace-fail '"../client/js/src' '"./node_modules/@protontech/drive-sdk/src' \
       --replace-fail '"../incubating/account/js/src' '"./node_modules/proton-drive-sdk-account/src'
@@ -47,16 +49,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   configurePhase = ''
     runHook preConfigure
-    cp -R ${finalAttrs.passthru.nodeModules}/node_modules node_modules
-    runHook postConfigure
-  '';
-
-  # Upstream takes the bundled js SDK version from the latest js/v* git tag,
-  # which is not available here. Read it from the SDK changelog instead.
-  preBuild = ''
+    # Upstream takes the bundled js SDK version from the latest js/v* git tag,
+    # which is not available here. Read it from the SDK changelog instead.
     JS_VERSION=$(sed -n 's|^## js/v\([0-9.]*\) .*|\1|p' ../client/js/CHANGELOG.md | head -n1)
     [[ -n $JS_VERSION ]] || { echo "Could not determine JS_VERSION" >&2; exit 1; }
     export JS_VERSION
+    cp -R ${finalAttrs.passthru.nodeModules}/node_modules node_modules
+    runHook postConfigure
   '';
 
   buildPhase = ''
@@ -83,20 +82,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru = {
     nodeModules = stdenvNoCC.mkDerivation {
       pname = "${finalAttrs.pname}-node-modules";
-      inherit (finalAttrs) version src;
-      sourceRoot = "${finalAttrs.src.name}/cli";
-      strictDeps = true;
-      __structuredAttrs = true;
+      inherit (finalAttrs)
+        version
+        src
+        sourceRoot
+        strictDeps
+        __structuredAttrs
+        ;
       nativeBuildInputs = [
         bun
         writableTmpDirAsHomeHook
       ];
-      dontConfigure = true;
       dontFixup = true; # keeps the outputHash stable
+      postPatch = ''
+        # Prevent hoisted fallback for undeclared deps; unused here and its layout changed between bun versions.
+        printf '[install]\nhoist = false\n' >> bunfig.toml
+      '';
       buildPhase = ''
         runHook preBuild
-        # The isolated linker copies the file: dependencies (client/js,
-        # incubating/account/js) instead of symlinking them by absolute path,
+        # The isolated linker copies the "file:" dependencies instead of symlinking them by absolute path,
         # so the output does not depend on the build directory.
         bun install --force --no-progress --production \
                     --frozen-lockfile --ignore-scripts \
@@ -106,11 +110,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       installPhase = ''
         runHook preInstall
         mkdir -p $out
-        cp -R node_modules $out/
+        mv node_modules $out/
         runHook postInstall
       '';
       outputHashMode = "recursive";
-      outputHash = "sha256-0Rxuf8+gG1KzrWrmhH669p/OnG15WjGV//QWLcCE7V8=";
+      outputHash = "sha256-eRNZUYqqqy/LCQ3u4GNL6jvUjAxdnz4nwz8c1eTX6g4=";
     };
     updateScript = nix-update-script {
       extraArgs = [
@@ -129,7 +133,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       lib.maintainers.linusemr618
       lib.maintainers.utopiatopia
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    inherit (bun.meta) platforms;
     mainProgram = "proton-drive";
   };
 })
