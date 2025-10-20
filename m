From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/45] fetchDenoDeps: hash all fod arguments and interpolate into name
Date: Mon, 20 Oct 2025 16:53:27 +0000
Message-ID: <453904.patch.41026ccd6bb7@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/41026ccd6bb7f49c5b9e0ec86a0979dfb0011a6d
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deno/fetch-deno-deps/default.nix          | 54 ++++++++++---------
 1 file changed, 30 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index 04861c8339a9..eefe2deedbbe 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -42,32 +42,38 @@ let
       hash,
       name,
     }:
-    stdenvNoCC.mkDerivation {
-      inherit name;
-      src = null;
-      unpackPhase = "true";
-      buildPhase = ''
-        single-fod-fetcher \
-          --common-lock-jsr-path ${transformedDenoLock}/jsr.json \
-          --common-lock-npm-path ${transformedDenoLock}/npm.json \
-          --common-lock-https-path ${transformedDenoLock}/https.json \
-          --out-path-prefix $out;
-        cp ${denoLock} $out/deno.lock
-      '';
-      nativeBuildInputs = [
-        fetch-deno-deps-scripts
-      ];
-
-      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+    let
+      args = {
+        src = null;
+        unpackPhase = "true";
+        buildPhase = ''
+          single-fod-fetcher \
+            --common-lock-jsr-path ${transformedDenoLock}/jsr.json \
+            --common-lock-npm-path ${transformedDenoLock}/npm.json \
+            --common-lock-https-path ${transformedDenoLock}/https.json \
+            --out-path-prefix $out;
+          cp ${denoLock} $out/deno.lock
+        '';
+        nativeBuildInputs = [
+          fetch-deno-deps-scripts
+        ];
+      };
+    in
+    stdenvNoCC.mkDerivation (
+      args
+      // {
+        name = "${builtins.hashString "sha1" (builtins.toJSON args)}-${name}";
+        SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
-      outputHashMode = "recursive";
-      outputHash = hash;
-      outputHashAlgo = "sha256";
+        outputHashMode = "recursive";
+        outputHash = hash;
+        outputHashAlgo = "sha256";
 
-      meta = {
-        maintainers = [ lib.maintainers.aMOPel ];
-      };
-    };
+        meta = {
+          maintainers = [ lib.maintainers.aMOPel ];
+        };
+      }
+    );
 
   # this derivation only meant to be used, if the dependency dir is needed outside of buildDenoPackage
   transformedFiles =
