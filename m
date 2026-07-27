From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] navidromePlugins: make installPhase use the patched source
Date: Mon, 27 Jul 2026 20:04:04 +0000
Message-ID: <546416.patch.2bd437890c5b@nixpkgs.nixlore.dev>
In-Reply-To: <546416@nixpkgs.nixlore.dev>
References: <546416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546416/commits/2bd437890c5bb7d847d403e75ac7e96c48e96ea6
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unconditionally enable structuredAttrs
Add zip to nativeBuildInputs so interpolation isn't needed
Don't build to GOPATH as there's no reason to do so
---
 .../na/navidrome/plugins/build-plugin.nix     | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
index e1dd4fa212ac..57f06918938b 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-plugin.nix
@@ -25,6 +25,12 @@ lib.extendMkDerivation {
       ...
     }@args:
     {
+      __structuredAttrs = true;
+
+      nativeBuildInputs = [
+        zip
+      ];
+
       env = {
         CGO_ENABLED = "0";
       }
@@ -35,20 +41,21 @@ lib.extendMkDerivation {
         GOARCH=wasm \
         go build \
           -buildmode=c-shared \
-          -o "$GOPATH/bin/plugin.wasm" .
+          -o "./plugin.wasm" .
       '';
 
       installPhase = ''
         runHook preInstall
 
         mkdir -p "$out/share"
+        buildDir="$(mktemp -d)"
+
+        cp "./plugin.wasm" "$buildDir"
+        cp manifest.json "$buildDir"
 
-        pushd $(mktemp -d)
-        cp "$GOPATH/bin/plugin.wasm" .
-        cp ${finalAttrs.src}/manifest.json .
+        pushd "$buildDir"
 
-        ${lib.getExe zip} \
-          "$out/share/${finalAttrs.pname}.ndp" \
+        zip "$out/share/${finalAttrs.pname}.ndp" \
           plugin.wasm \
           manifest.json
 
