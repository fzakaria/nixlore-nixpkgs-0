From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convertx: 0.19.0 -> 0.20.0
Date: Wed, 28 Oct 2026 23:18:32 +0000
Message-ID: <580289.patch.370e0d3fff79@nixpkgs.nixlore.dev>
In-Reply-To: <580289@nixpkgs.nixlore.dev>
References: <580289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580289/commits/370e0d3fff79b314249e8cebc221cab6acd8d737
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertx/package.nix | 31 +++++++++++-----------------
 pkgs/by-name/co/convertx/pin.json    |  8 +++----
 2 files changed, 16 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/co/convertx/package.nix b/pkgs/by-name/co/convertx/package.nix
index 4efbf1d22676..c53f8325971f 100644
--- a/pkgs/by-name/co/convertx/package.nix
+++ b/pkgs/by-name/co/convertx/package.nix
@@ -6,13 +6,13 @@
   # Build deps
   bun,
   tailwindcss_4,
-  typescript_7,
   makeBinaryWrapper,
 
   # Runtime deps
   assimp,
   calibre,
   dasel,
+  djvulibre,
   ffmpeg-headless,
   graphicsmagick,
   imagemagick,
@@ -78,17 +78,10 @@ in
 stdenvNoCC.mkDerivation {
   inherit pname version src;
 
-  # tsconfig.json:13:5 - error TS5102: Option 'downlevelIteration' has been removed. Please remove it from your configuration.
-  # https://github.com/C4illin/ConvertX/pull/615
-  postPatch = ''
-    substituteInPlace tsconfig.json \
-      --replace-fail '"downlevelIteration": true,' ""
-  '';
-
   nativeBuildInputs = [
     makeBinaryWrapper
     tailwindcss_4
-    typescript_7
+    bun
   ];
 
   dontConfigure = true;
@@ -98,29 +91,29 @@ stdenvNoCC.mkDerivation {
 
     ln -s ${node_modules}/lib/node_modules ./node_modules
     tailwindcss -i ./src/main.css -o ./public/generated.css
-    tsc
 
-    substituteInPlace ./dist/src/index.js \
-      --replace-fail "assets: \"public\"" "assets: \"$out/share/convertx/dist/public\""
+    substituteInPlace ./src/index.tsx \
+      --replace-fail "assets: \"public\"" "assets: \"$out/share/convertx/public\""
+
+    bun build --compile --minify --sourcemap --bytecode --format=esm \
+      --define 'process.env.NODE_ENV=\"production\"' \
+      src/index.tsx \
+      --outfile $out/bin/convertx
 
     runHook postBuild
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
     mkdir -p $out/share/convertx
-    cp -R ./dist $out/share/convertx
-    cp -R ./public $out/share/convertx/dist
-    ln -s ${node_modules}/lib/node_modules $out
+    cp -R ./public $out/share/convertx
 
-    makeBinaryWrapper ${bun}/bin/bun $out/bin/convertx \
-      --add-flags "run --prefer-offline --no-install $out/share/convertx/dist/src/index.js" \
-      --set NODE_ENV production \
+    wrapProgram $out/bin/convertx \
       --suffix PATH : ${
         lib.makeBinPath [
           assimp
           calibre
           dasel
+          djvulibre
           ffmpeg-headless
           graphicsmagick
           imagemagick
diff --git a/pkgs/by-name/co/convertx/pin.json b/pkgs/by-name/co/convertx/pin.json
index 3f5eccb581bf..3c8aaedf5d9a 100644
--- a/pkgs/by-name/co/convertx/pin.json
+++ b/pkgs/by-name/co/convertx/pin.json
@@ -1,6 +1,6 @@
 {
-  "version": "0.19.0",
-  "srcHash": "sha256-7BaQSLl/LeXYOxpCIp0p+ucOsFkiI2JtGq9cm6iDNpM=",
-  "x86_64-linux": "sha256-lNjkyMF9SV65V8QKBleuYLcidbbEqqNb0CnuY/Jb1ow=",
-  "aarch64-linux": "sha256-WQxMy6SMMtADDYeqhjzShx++nPtKKsVzGNt0fnUCJHY="
+  "version": "0.20.0",
+  "srcHash": "sha256-B1a5X8/pxT2bBR+RVFxPZ2BjZeHcU9PQD2brhgCtUVs=",
+  "x86_64-linux": "sha256-lfMtAArs0S+kgjdrjnqGteBN5ltAvAQPqGx3Qjknd6w=",
+  "aarch64-linux": "sha256-On1fm/2H5OENYB63/maATApKKfiCiPTuug3N+r1mKYg="
 }
