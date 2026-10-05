From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] navidromePlugins: guarentee that the plugins are in the plugin path
Date: Mon, 05 Oct 2026 23:21:27 +0000
Message-ID: <570661.patch.efcf3c9c25be@nixpkgs.nixlore.dev>
In-Reply-To: <570661@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661/commits/efcf3c9c25be58745cfa98d4032048a9387c821c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adapt the wrapped Navidrome to knowing where they are.
---
 pkgs/by-name/na/navidrome/package.nix         | 25 +++----------------
 .../na/navidrome/plugins/build-go-plugin.nix  |  3 +++
 .../navidrome/plugins/build-rust-plugin.nix   |  1 +
 .../install-phase.sh                          |  9 ++++---
 4 files changed, 13 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index 68a781b11489..3738f134271b 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -18,35 +18,16 @@ symlinkJoin (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  # Create a bash associated array between
-  # the bundle names and the path to the derivation output.
-  wasm_plugins = lib.listToAttrs (
-    lib.map (p: {
-      name = p.bundleName or p.pname;
-      value = p.outPath;
-    }) wasmPlugins
-  );
-
   paths = [
     navidrome-unwrapped
-  ];
+  ]
+  ++ wasmPlugins;
 
   nativeBuildInputs = [
     makeBinaryWrapper
   ];
 
-  postBuild = ''
-
-    for name in "''${!wasm_plugins[@]}"; do
-      # Only create the plugins dir if there is a plugin
-      mkdir -p "$out/share/plugins"
-
-      find "''${wasm_plugins["$name"]}" \
-        -type f \
-        -name "*.ndp" \
-        -exec ln -s {} "$out/share/plugins/$name.ndp" \;
-    done
-
+  postBuild = lib.optionalString ffmpegSupport ''
     makeWrapper ${lib.getExe navidrome-unwrapped} "$out/bin/navidrome" \
       --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
   '';
diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
index 641c54d23bdc..6f99fff58fcc 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
@@ -21,6 +21,7 @@ lib.extendMkDerivation {
       version,
       src,
       vendorHash,
+      bundleName ? finalAttrs.pname,
       meta,
       passthru ? { },
       ...
@@ -48,6 +49,8 @@ lib.extendMkDerivation {
         find "$GOPATH"/bin/ -type f -exec cp {} "./plugin.wasm" \;
       '';
 
+      inherit bundleName;
+
       passthru = {
         isNavidromePlugin = true;
       }
diff --git a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
index b7eea3022d00..444551a56fa4 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
@@ -21,6 +21,7 @@ lib.extendMkDerivation {
       version,
       src,
       cargoHash,
+      bundleName ? finalAttrs.pname,
       meta,
       env ? { },
       passthru ? { },
diff --git a/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh b/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
index 91cb9f2eb354..0339374c2bc3 100644
--- a/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
+++ b/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
@@ -5,17 +5,20 @@ naviPluginInstall() {
 
   runHook preInstall
 
-  mkdir -p "$out"/share
+  mkdir -p "$out/share/plugins"
   buildDir="$(mktemp -d)"
 
   find . -type f -name "*.wasm" -exec cp {} "$buildDir/plugin.wasm" \;
 
-  cp manifest.json "$buildDir"
+  cp manifest.json "$buildDir" || {
+    echo "manifest.json for the plugin must be in the root of the build directory"
+    exit 1
+  }
 
   pushd "$buildDir"
 
   zip --must-match \
-    "$out/share/$pname.ndp" \
+    "$out/share/plugins/$bundleName.ndp" \
     plugin.wasm \
     manifest.json
 
