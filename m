From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/45] fetchDenoDeps: make better use of src attr
Date: Mon, 20 Oct 2025 16:53:37 +0000
Message-ID: <453904.patch.7b854248edc1@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/7b854248edc1db4f24a7716033ef1a75e3c08b8e
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/fetch-deno-deps/default.nix          | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index aba689aba027..267dc9b544bb 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -26,13 +26,16 @@ let
       }@args:
       {
         name = args.name or "denoDeps-transformedDenoLock-${finalAttrs.pname}-${finalAttrs.version}";
-        src = args.src or null;
-        dontUnpack = args.dontUnpack or true;
+        src = denoLock;
+        unpackCmd = ''
+          mkdir -p ./source
+          cat $curSrc > ./source/deno.lock
+        '';
         buildPhase =
           args.buildPhase or ''
             mkdir -p $out
             lockfile-transformer \
-              --deno-lock-path ${denoLock} \
+              --deno-lock-path ./deno.lock \
               --common-lock-jsr-path $out/jsr.json \
               --common-lock-npm-path $out/npm.json \
               --common-lock-https-path $out/https.json;
@@ -85,14 +88,15 @@ let
             fodNameGenerator argsForFodInvalidation finalAttrs.pname finalAttrs.version
           else
             args.name or defaultName;
-        src = args.src or null;
-        dontUnpack = args.dontUnpack or true;
+        src = transformedDenoLock;
         buildPhase =
           args.buildPhase or ''
+            ls -lsa .
+            ls -lsa ..
             single-fod-fetcher \
-              --common-lock-jsr-path ${transformedDenoLock}/jsr.json \
-              --common-lock-npm-path ${transformedDenoLock}/npm.json \
-              --common-lock-https-path ${transformedDenoLock}/https.json \
+              --common-lock-jsr-path ./jsr.json \
+              --common-lock-npm-path ./npm.json \
+              --common-lock-https-path ./https.json \
               --out-path-prefix $out;
             cp ${denoLock} $out/deno.lock
           '';
@@ -136,8 +140,7 @@ let
       }@args:
       {
         name = args.name or "denoDeps-final-${finalAttrs.pname}-${finalAttrs.version}";
-        src = args.src or null;
-        dontUnpack = args.dontUnpack or true;
+        src = fetched;
         nativeBuildInputs =
           args.nativeBuildInputs or [
             fetch-deno-deps-scripts
@@ -151,14 +154,13 @@ let
             mkdir -p $vendorDir;
             file-structure-transformer-npm \
               --deno-dir-path $DENO_DIR \
-              --common-lock-npm-path "${fetched}/npm.json";
+              --common-lock-npm-path "./npm.json";
             file-structure-transformer-vendor \
               --deno-dir-path $DENO_DIR \
               --vendor-dir-path $vendorDir \
-              --common-lock-jsr-path "${fetched}/jsr.json" \
-              --common-lock-https-path "${fetched}/https.json";
+              --common-lock-jsr-path "./jsr.json" \
+              --common-lock-https-path "./https.json";
           '';
-
         meta =
           args.meta or {
             maintainers = [ lib.maintainers.aMOPel ];
