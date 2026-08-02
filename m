From: "tomaisthorpe" <tomaisthorpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaak: 2025.6.1 -> 2026.8.1
Date: Sun, 02 Aug 2026 13:48:36 +0000
Message-ID: <548416.patch.9d6bef0869b6@nixpkgs.nixlore.dev>
In-Reply-To: <548416@nixpkgs.nixlore.dev>
References: <548416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548416/commits/9d6bef0869b6604b9689ecb53367a44995d168b7
X-GitHub-Login: tomaisthorpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/package-lock.patch | 47 +++++++++++++
 pkgs/by-name/ya/yaak/package.nix        | 89 +++++++++++++++----------
 2 files changed, 99 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ya/yaak/package-lock.patch

diff --git a/pkgs/by-name/ya/yaak/package-lock.patch b/pkgs/by-name/ya/yaak/package-lock.patch
new file mode 100644
index 000000000000..5c6929303a26
--- /dev/null
+++ b/pkgs/by-name/ya/yaak/package-lock.patch
@@ -0,0 +1,47 @@
+--- a/package-lock.json
++++ b/package-lock.json
+@@ -200,6 +200,8 @@
+     },
+     "apps/yaak-client/node_modules/@types/node": {
+       "version": "24.12.0",
++      "resolved": "https://registry.npmjs.org/@types/node/-/node-24.12.0.tgz",
++      "integrity": "sha512-GYDxsZi3ChgmckRT9HPU0WEhKLP08ev/Yfcq2AstjrDASOYCSXeyjDsHg4v5t4jOj7cyDX3vmprafKlWIG9MXQ==",
+       "dev": true,
+       "license": "MIT",
+       "dependencies": {
+@@ -226,6 +228,8 @@
+     },
+     "apps/yaak-client/node_modules/undici-types": {
+       "version": "7.16.0",
++      "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.16.0.tgz",
++      "integrity": "sha512-Zz+aZWSj8LE6zoxD+xrjh4VfkIG8Ya6LvYkZqtUQGJPZjYl53ypCaUwWqo7eI0x66KBGeRo+mlBEkMSeSZ38Nw==",
+       "dev": true,
+       "license": "MIT"
+     },
+@@ -14944,6 +14948,8 @@
+     },
+     "packages/plugin-runtime/node_modules/@types/node": {
+       "version": "24.13.2",
++      "resolved": "https://registry.npmjs.org/@types/node/-/node-24.13.2.tgz",
++      "integrity": "sha512-fRa09kZTgu8o71KFcDjUFuc7F+dEbZYZmkI0mg5YBTRs0yMKjYHsq/c0urDKeDb+D5qVgXOdFcuu+DZPKOITwA==",
+       "dev": true,
+       "license": "MIT",
+       "dependencies": {
+@@ -14952,6 +14958,8 @@
+     },
+     "packages/plugin-runtime/node_modules/undici-types": {
+       "version": "7.18.2",
++      "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-7.18.2.tgz",
++      "integrity": "sha512-AsuCzffGHJybSaRrmr5eHr81mwJU3kjw6M+uprWvCXiNeN9SOGwQ3Jn8jb8m3Z6izVgknn1R0FTCEAP2QrLY/w==",
+       "dev": true,
+       "license": "MIT"
+     },
+@@ -14999,6 +15007,8 @@
+     },
+     "plugins-external/httpsnippet/node_modules/@types/node": {
+       "version": "22.19.15",
++      "resolved": "https://registry.npmjs.org/@types/node/-/node-22.19.15.tgz",
++      "integrity": "sha512-F0R/h2+dsy5wJAUe3tAU6oqa2qbWY5TpNfL/RGmo1y38hiyO1w3x2jPtt76wmuaJI4DQnOBu21cNXQ2STIUUWg==",
+       "dev": true,
+       "license": "MIT",
+       "dependencies": {
diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index f5bab9ed69dc..3906f5f7c2f2 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -20,34 +20,41 @@
   adwaita-icon-theme,
   protobuf,
   perl,
+  cacert,
   makeWrapper,
   nix-update-script,
   stdenv,
   lld,
+  llvmPackages,
   wasm-pack,
-  wasm-bindgen-cli_0_2_100,
+  wasm-bindgen-cli_0_2_121,
+  autoPatchelfHook,
   wrapGAppsHook3,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yaak";
-  version = "2025.6.1";
+  version = "2026.8.1";
 
   src = fetchFromGitHub {
     owner = "mountain-loop";
     repo = "yaak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3sEq7VpzaIMbkvHQTQLf3NRbAJjtpOJpirdcA7y2FIE=";
+    hash = "sha256-zVpgXGn3isKgma+H0bBkcKoShSCpYkp1mYiJxK32LC8=";
   };
 
   npmDeps = fetchNpmDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-zz9wlJ3yQ3oTyCFrAV7vD1xENLW+vmf2Pzly4yYas/g=";
+    inherit (finalAttrs) src patches;
+    hash = "sha256-90qikEM4spYEfRC2aE00rSH0roYb4O58862VtlN7gzY=";
+    fetcherVersion = 2;
   };
 
-  cargoHash = "sha256-CMx7vTSGeQMXpXeH4LIOKEb29CfKXQV+r8tSYdmW5U4=";
+  cargoHash = "sha256-IWoO1jjPN6rUIj2duGhcfPvzhnzso6NKKXZO+W5bN9s=";
 
-  cargoRoot = "src-tauri";
+  cargoRoot = ".";
+  buildAndTestSubdir = "crates-tauri/yaak-app-client";
+
+  patches = [ ./package-lock.patch ];
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -60,8 +67,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
     lld
     wasm-pack
-    wasm-bindgen-cli_0_2_100
+    wasm-bindgen-cli_0_2_121
     wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
   ];
 
   buildInputs = [
@@ -80,62 +90,67 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-  # This must be set so that `npm rebuild` doesn't download wasm-pack
-  env.NPM_CONFIG_IGNORE_SCRIPTS = "true";
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  env.YAAK_CLI_NO_UPDATE_CHECK = "1";
+  # sqlite-wasm-rs compiles sqlite3.c to wasm at build time and requires a
+  # Clang with WebAssembly support. Use the unwrapped compiler to avoid Nix's
+  # hardening flags, which are not supported by the wasm32 target
+  env.CC_wasm32_unknown_unknown = "${llvmPackages.clang.cc}/bin/clang";
+
+  # Only auto-patchelf the prebuilt CLI used during the build.
+  dontAutoPatchelf = true;
 
   postPatch = ''
     substituteInPlace package.json \
       --replace-fail '"version": "0.0.0"' '"version": "${finalAttrs.version}"'
 
-    substituteInPlace src-tauri/tauri.conf.json \
+    substituteInPlace crates-tauri/yaak-app-client/tauri.conf.json \
       --replace-fail '"0.0.0"' '"${finalAttrs.version}"'
 
-    substituteInPlace src-tauri/tauri.commercial.conf.json \
-      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false' \
+    substituteInPlace crates-tauri/yaak-app-client/tauri.release.conf.json \
+      --replace-fail '"createUpdaterArtifacts": true' '"createUpdaterArtifacts": false' \
       --replace-fail '"https://update.yaak.app/check/{{target}}/{{arch}}/{{current_version}}"' '"https://non.existent.domain"'
 
     substituteInPlace package.json \
-      --replace-fail '"bootstrap:vendor-node": "node scripts/vendor-node.cjs",' "" \
-      --replace-fail '"bootstrap:vendor-protoc": "node scripts/vendor-protoc.cjs",' ""
+      --replace-fail '"vendor:vendor-node": "node scripts/vendor-node.cjs",' "" \
+      --replace-fail '"vendor:vendor-protoc": "node scripts/vendor-protoc.cjs",' ""
   '';
 
   preBuild =
     let
-      archPlatforms =
+      npmCliPlatforms =
         {
-          "aarch64-darwin" = "aarch64-apple-darwin";
-          "aarch64-linux" = "aarch64-unknown-linux-gnu";
-          "x86_64-linux" = "x86_64-unknown-linux-gnu";
+          "aarch64-darwin" = "darwin-arm64";
+          "aarch64-linux" = "linux-arm64";
+          "x86_64-linux" = "linux-x64";
         }
         .${stdenv.hostPlatform.system};
     in
     ''
-      mkdir -p src-tauri/vendored/node
-      ln -s ${nodejs}/bin/node src-tauri/vendored/node/yaaknode-${archPlatforms}
-      mkdir -p src-tauri/vendored/protoc
-      ln -s ${protobuf}/bin/protoc src-tauri/vendored/protoc/yaakprotoc-${archPlatforms}
-      ln -s ${protobuf}/include src-tauri/vendored/protoc/include
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        autoPatchelf node_modules/@yaakapp/cli-${npmCliPlatforms}/bin/yaak
+      ''}
+
+      mkdir -p crates-tauri/yaak-app-client/vendored/node
+      ln -s ${nodejs}/bin/node crates-tauri/yaak-app-client/vendored/node/yaaknode
+      mkdir -p crates-tauri/yaak-app-client/vendored/protoc
+      ln -s ${protobuf}/bin/protoc crates-tauri/yaak-app-client/vendored/protoc/yaakprotoc
+      ln -s ${protobuf}/include crates-tauri/yaak-app-client/vendored/protoc/include
     '';
 
   tauriBuildFlags = [
     "--config"
-    "./src-tauri/tauri.commercial.conf.json"
+    "./tauri.release.conf.json"
   ];
 
   # Permission denied (os error 13)
-  # write to src-tauri/vendored/protoc/include
+  # write to crates-tauri/yaak-app-client/vendored/protoc/include
   doCheck = false;
 
-  preInstall = "pushd src-tauri";
-
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir $out/bin
-      makeWrapper $out/Applications/Yaak.app/Contents/MacOS/yaak-app $out/bin/yaak-app
-    ''
-    + ''
-      popd
-    '';
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/bin
+    makeWrapper $out/Applications/Yaak.app/Contents/MacOS/yaak-app-client $out/bin/yaak-app-client
+  '';
 
   passthru.updateScript = nix-update-script { };
 
@@ -145,7 +160,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/mountain-loop/yaak/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ redyf ];
-    mainProgram = "yaak-app";
+    mainProgram = "yaak-app-client";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
