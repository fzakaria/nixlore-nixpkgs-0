From: "Myzel394" <github.7a2op@simplelogin.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Sun, 07 Jun 2026 10:22:44 +0000
Message-ID: <529095.patch.1cc213c3cda4@nixpkgs.nixlore.dev>
In-Reply-To: <529095@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095/commits/1cc213c3cda4fb27cda7c5aa1c331a120edbbce9
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/navidrome/plugins/build-plugin.nix     | 69 ++++++++++++++-----
 1 file changed, 53 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
index ae91384401c5..e40212524471 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
@@ -3,6 +3,10 @@
   lib,
   navidrome,
   zip,
+  tinygo,
+  binaryen,
+  jq,
+  advancecomp,
 }:
 
 {
@@ -29,25 +33,58 @@ buildGoModule (
     }
     // (args.env or { });
 
-    postBuild = ''
-      GOOS=wasip1 \
-      GOARCH=wasm \
-      go build \
+    nativeBuildInputs = [
+      tinygo
+      zip
+      binaryen
+      jq
+      advancecomp
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      export HOME=$(mktemp -d)
+
+      tinygo build \
+        -target=wasip1 \
         -buildmode=c-shared \
-        -o $GOPATH/bin/plugin.wasm .
+        -opt=z \
+        -no-debug \
+        -panic=trap \
+        -gc=leaking \
+        -o plugin.wasm .
+
+      # Optimize the output
+      wasm-opt -Oz \
+        --strip-debug \
+        --strip-producers \
+        --strip-target-features \
+        --vacuum \
+        --dce \
+        --remove-unused-module-elements \
+        --converge \
+        plugin.wasm -o plugin.wasm
+
+      # JSON can be safely minified to save some bytes
+      jq -c . manifest.json > manifest.json
+
+      runHook postBuild
     '';
 
-    postInstall = ''
-      mkdir $out/share
-      pushd $(mktemp -d)
-      cp $GOPATH/bin/plugin.wasm .
-      cp ${finalAttrs.src}/manifest.json .
-      ${lib.getExe zip} \
-        $out/share/${finalAttrs.pname}.ndp \
-        plugin.wasm \
-        manifest.json
-      popd
-      rm -r $out/bin
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share
+      # timestamps not required
+      touch -t 202001010000.00 manifest.json plugin.wasm
+      TZ=UTC zip -X -D out.zip manifest.json plugin.wasm
+      # shrink to absolute smallest possible zip file
+      advzip -z -4 out.zip
+
+      cp out.zip $out/share/${finalAttrs.pname}.ndp
+
+      runHook postInstall
     '';
 
     passthru = {
