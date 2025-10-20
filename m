From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/45] fetchDenoDeps: formatting
Date: Mon, 20 Oct 2025 16:53:39 +0000
Message-ID: <453904.patch.e21f9a91c69d@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/e21f9a91c69d206be12aec2f8384fcfadcb4dbd7
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/fetch-deno-deps/default.nix          | 121 ++++++++----------
 1 file changed, 55 insertions(+), 66 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index dcfc9f3be1b2..dfcf47f95a7d 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -31,28 +31,25 @@ let
           mkdir -p ./source;
           cat $curSrc > ./source/deno.lock;
         '';
-        buildPhase =
-          ''
-            runHook preBuild
+        buildPhase = ''
+          runHook preBuild
 
-            mkdir -p $out
-            lockfile-transformer \
-              --deno-lock-path ./deno.lock \
-              --common-lock-jsr-path $out/jsr.json \
-              --common-lock-npm-path $out/npm.json \
-              --common-lock-https-path $out/https.json;
+          mkdir -p $out
+          lockfile-transformer \
+            --deno-lock-path ./deno.lock \
+            --common-lock-jsr-path $out/jsr.json \
+            --common-lock-npm-path $out/npm.json \
+            --common-lock-https-path $out/https.json;
 
-            runHook postBuild
-          '';
-        nativeBuildInputs =
-          (args.nativeBuildInputs or []) ++ [
-            fetch-deno-deps-scripts
-          ];
+          runHook postBuild
+        '';
+        nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
+          fetch-deno-deps-scripts
+        ];
 
-        meta =
-          (args.meta or {}) // {
-            maintainers = [ lib.maintainers.aMOPel ];
-          };
+        meta = (args.meta or { }) // {
+          maintainers = [ lib.maintainers.aMOPel ];
+        };
       };
   };
 
@@ -93,35 +90,30 @@ let
           else
             args.name or defaultName;
         src = transformedDenoLock;
-        buildPhase =
-          ''
-            runHook preBuild
+        buildPhase = ''
+          runHook preBuild
 
-            ls -lsa .
-            ls -lsa ..
-            single-fod-fetcher \
-              --common-lock-jsr-path ./jsr.json \
-              --common-lock-npm-path ./npm.json \
-              --common-lock-https-path ./https.json \
-              --out-path-prefix $out;
-            cp ${denoLock} $out/deno.lock
+          single-fod-fetcher \
+            --common-lock-jsr-path ./jsr.json \
+            --common-lock-npm-path ./npm.json \
+            --common-lock-https-path ./https.json \
+            --out-path-prefix $out;
+          cp ${denoLock} $out/deno.lock
 
-            runHook postBuild
-          '';
-        nativeBuildInputs =
-          (args.nativeBuildInputs or []) ++ [
-            fetch-deno-deps-scripts
-          ];
+          runHook postBuild
+        '';
+        nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
+          fetch-deno-deps-scripts
+        ];
         SSL_CERT_FILE = args.SSL_CERT_FILE or "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
         outputHashMode = args.outputHashMode or "recursive";
         outputHash = args.outputHash or hash;
         outputHashAlgo = args.outputHashAlgo or "sha256";
 
-        meta =
-          (args.meta or {}) // {
-            maintainers = [ lib.maintainers.aMOPel ];
-          };
+        meta = (args.meta or { }) // {
+          maintainers = [ lib.maintainers.aMOPel ];
+        };
       };
   };
 
@@ -149,34 +141,31 @@ let
       {
         name = args.name or "denoDeps-final-${finalAttrs.pname}-${finalAttrs.version}";
         src = fetched;
-        nativeBuildInputs =
-          (args.nativeBuildInputs or []) ++ [
-            fetch-deno-deps-scripts
-            file-structure-transformer-vendor
-          ];
-        buildPhase =
-          ''
-            runHook preBuild;
+        nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
+          fetch-deno-deps-scripts
+          file-structure-transformer-vendor
+        ];
+        buildPhase = ''
+          runHook preBuild;
 
-            export vendorDir="$out/${vendorDir}";
-            export DENO_DIR="$out/${denoDir}";
-            mkdir -p $DENO_DIR;
-            mkdir -p $vendorDir;
-            file-structure-transformer-npm \
-              --deno-dir-path $DENO_DIR \
-              --common-lock-npm-path "./npm.json";
-            file-structure-transformer-vendor \
-              --deno-dir-path $DENO_DIR \
-              --vendor-dir-path $vendorDir \
-              --common-lock-jsr-path "./jsr.json" \
-              --common-lock-https-path "./https.json";
+          export vendorDir="$out/${vendorDir}";
+          export DENO_DIR="$out/${denoDir}";
+          mkdir -p $DENO_DIR;
+          mkdir -p $vendorDir;
+          file-structure-transformer-npm \
+            --deno-dir-path $DENO_DIR \
+            --common-lock-npm-path "./npm.json";
+          file-structure-transformer-vendor \
+            --deno-dir-path $DENO_DIR \
+            --vendor-dir-path $vendorDir \
+            --common-lock-jsr-path "./jsr.json" \
+            --common-lock-https-path "./https.json";
 
-            runHook postBuild;
-          '';
-        meta =
-          (args.meta or {}) // {
-            maintainers = [ lib.maintainers.aMOPel ];
-          };
+          runHook postBuild;
+        '';
+        meta = (args.meta or { }) // {
+          maintainers = [ lib.maintainers.aMOPel ];
+        };
       };
   };
 
