From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] navidromePlugins: overwrite installPhase completely
Date: Mon, 27 Jul 2026 20:04:03 +0000
Message-ID: <546416.patch.e81ab2b420a3@nixpkgs.nixlore.dev>
In-Reply-To: <546416@nixpkgs.nixlore.dev>
References: <546416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546416/commits/e81ab2b420a38f021a1eff3ee276983988b09d03
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../na/navidrome/plugins/build-plugin.nix      | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
index 37ca590936e1..e1dd4fa212ac 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
@@ -35,20 +35,26 @@ lib.extendMkDerivation {
         GOARCH=wasm \
         go build \
           -buildmode=c-shared \
-          -o $GOPATH/bin/plugin.wasm .
+          -o "$GOPATH/bin/plugin.wasm" .
       '';
 
-      postInstall = ''
-        mkdir $out/share
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p "$out/share"
+
         pushd $(mktemp -d)
-        cp $GOPATH/bin/plugin.wasm .
+        cp "$GOPATH/bin/plugin.wasm" .
         cp ${finalAttrs.src}/manifest.json .
+
         ${lib.getExe zip} \
-          $out/share/${finalAttrs.pname}.ndp \
+          "$out/share/${finalAttrs.pname}.ndp" \
           plugin.wasm \
           manifest.json
+
         popd
-        rm -r $out/bin
+
+        runHook postInstall
       '';
 
       passthru = {
