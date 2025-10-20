From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/45] fetchDenoDeps: improve override strategy for derivation args
Date: Mon, 20 Oct 2025 16:53:38 +0000
Message-ID: <453904.patch.cebb28c676ee@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/cebb28c676ee1b17af87544331e2f7aafb3c6867
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/fetch-deno-deps/default.nix          | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index 267dc9b544bb..dcfc9f3be1b2 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -28,25 +28,29 @@ let
         name = args.name or "denoDeps-transformedDenoLock-${finalAttrs.pname}-${finalAttrs.version}";
         src = denoLock;
         unpackCmd = ''
-          mkdir -p ./source
-          cat $curSrc > ./source/deno.lock
+          mkdir -p ./source;
+          cat $curSrc > ./source/deno.lock;
         '';
         buildPhase =
-          args.buildPhase or ''
+          ''
+            runHook preBuild
+
             mkdir -p $out
             lockfile-transformer \
               --deno-lock-path ./deno.lock \
               --common-lock-jsr-path $out/jsr.json \
               --common-lock-npm-path $out/npm.json \
               --common-lock-https-path $out/https.json;
+
+            runHook postBuild
           '';
         nativeBuildInputs =
-          args.nativeBuildInputs or [
+          (args.nativeBuildInputs or []) ++ [
             fetch-deno-deps-scripts
           ];
 
         meta =
-          args.meta or {
+          (args.meta or {}) // {
             maintainers = [ lib.maintainers.aMOPel ];
           };
       };
@@ -90,7 +94,9 @@ let
             args.name or defaultName;
         src = transformedDenoLock;
         buildPhase =
-          args.buildPhase or ''
+          ''
+            runHook preBuild
+
             ls -lsa .
             ls -lsa ..
             single-fod-fetcher \
@@ -99,9 +105,11 @@ let
               --common-lock-https-path ./https.json \
               --out-path-prefix $out;
             cp ${denoLock} $out/deno.lock
+
+            runHook postBuild
           '';
         nativeBuildInputs =
-          args.nativeBuildInputs or [
+          (args.nativeBuildInputs or []) ++ [
             fetch-deno-deps-scripts
           ];
         SSL_CERT_FILE = args.SSL_CERT_FILE or "${cacert}/etc/ssl/certs/ca-bundle.crt";
@@ -111,7 +119,7 @@ let
         outputHashAlgo = args.outputHashAlgo or "sha256";
 
         meta =
-          args.meta or {
+          (args.meta or {}) // {
             maintainers = [ lib.maintainers.aMOPel ];
           };
       };
@@ -142,12 +150,14 @@ let
         name = args.name or "denoDeps-final-${finalAttrs.pname}-${finalAttrs.version}";
         src = fetched;
         nativeBuildInputs =
-          args.nativeBuildInputs or [
+          (args.nativeBuildInputs or []) ++ [
             fetch-deno-deps-scripts
             file-structure-transformer-vendor
           ];
         buildPhase =
-          args.buildPhase or ''
+          ''
+            runHook preBuild;
+
             export vendorDir="$out/${vendorDir}";
             export DENO_DIR="$out/${denoDir}";
             mkdir -p $DENO_DIR;
@@ -160,9 +170,11 @@ let
               --vendor-dir-path $vendorDir \
               --common-lock-jsr-path "./jsr.json" \
               --common-lock-https-path "./https.json";
+
+            runHook postBuild;
           '';
         meta =
-          args.meta or {
+          (args.meta or {}) // {
             maintainers = [ lib.maintainers.aMOPel ];
           };
       };
