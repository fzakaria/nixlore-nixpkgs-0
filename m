From: "Mani Arasteh" <mani.arasteh92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] beagleeditor: init at 26.4.2
Date: Sat, 17 Oct 2026 13:00:56 +0000
Message-ID: <575246.patch.eaa3e122a94b@nixpkgs.nixlore.dev>
In-Reply-To: <575246@nixpkgs.nixlore.dev>
References: <575246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575246/commits/eaa3e122a94bfdb585e11c9b0af36de41f6ee2c0
X-GitHub-Login: ManiProjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beagleeditor/package.nix | 122 ++++++++++++++---------
 1 file changed, 75 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/be/beagleeditor/package.nix b/pkgs/by-name/be/beagleeditor/package.nix
index 7eef9312cc09..671ea542e565 100644
--- a/pkgs/by-name/be/beagleeditor/package.nix
+++ b/pkgs/by-name/be/beagleeditor/package.nix
@@ -1,4 +1,3 @@
-
 {
   lib,
   stdenv,
@@ -7,6 +6,7 @@
   bun,
   nodejs,
   pkg-config,
+  jq,
   wrapGAppsHook3,
   cargo-tauri,
   gtk3,
@@ -15,69 +15,97 @@
   webkitgtk_4_1,
   openssl,
   zstd,
-  darwin,
+  apple-sdk_15,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "beagleeditor";
-  version = "26.4.1";
+let
+  version = "26.4.2";
 
   src = fetchFromGitHub {
     owner = "beagleeditor";
     repo = "editor";
-    tag = "v${finalAttrs.version}";
-    hash = lib.fakeHash;
+    tag = "v${version}";
+    hash = "sha256-zNz409/PBe9rtCrQSSh1mhCCdhnZEwzPLnIF2jSYJsQ=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/src-tauri";
+  frontend = stdenv.mkDerivation {
+    pname = "beagleeditor-frontend";
+    inherit version;
+    inherit src;
+
+    nativeBuildInputs = [
+      bun
+      nodejs
+    ];
+
+    buildPhase = ''
+      runHook preBuild
 
-  cargoHash = lib.fakeHash;
+      export HOME="$TMPDIR"
+      export BUN_INSTALL_CACHE_DIR="$TMPDIR/bun-cache"
+
+      bun install
+      bun run build
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"
+      cp -r dist "$out/dist"
+
+      runHook postInstall
+    '';
+  };
+in
+rustPlatform.buildRustPackage {
+  pname = "beagleeditor";
+  inherit version src;
+
+  sourceRoot = "source/src-tauri";
+
+  cargoHash = "sha256-0LztXUG8puMxiYsHPHSpNIZKMvAejsldUAJN1+sT9I4=";
 
   nativeBuildInputs = [
-    bun
-    nodejs
+    cargo-tauri.hook
     pkg-config
-    cargo-tauri
-  ] ++ lib.optionals stdenv.isLinux [
+    jq
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
   ];
 
-  buildInputs =
-    [
-      openssl
-      zstd
-    ]
-    ++ lib.optionals stdenv.isLinux [
-      gtk3
-      glib
-      libsoup_3
-      webkitgtk_4_1
-    ]
-    ++ lib.optionals stdenv.isDarwin [
-      darwin.apple_sdk.frameworks.AppKit
-      darwin.apple_sdk.frameworks.WebKit
-      darwin.apple_sdk.frameworks.Security
-      darwin.apple_sdk.frameworks.CoreServices
-    ];
+  buildInputs = [
+    openssl
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gtk3
+    glib
+    libsoup_3
+    webkitgtk_4_1
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+  ];
 
-  preBuild = ''
-    cd ..
-    bun install --frozen-lockfile
-    bun run build
-    cd src-tauri
-  '';
+  postPatch = ''
+    chmod -R u+w "$NIX_BUILD_TOP/source"
 
-  buildPhase = ''
-    runHook preBuild
-    cargo build --release --locked
-    runHook postBuild
-  '';
+    cp -r ${frontend}/dist ../dist
+
+    jq '
+      del(.build.beforeBuildCommand) |
+      .bundle.createUpdaterArtifacts = false |
+      .bundle.macOS += {
+        signingIdentity: null,
+        hardenedRuntime: false
+      }
+    ' tauri.conf.json > tauri.conf.json.tmp
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 target/release/beagleeditor \
-      "$out/bin/beagleeditor"
-    runHook postInstall
+    mv tauri.conf.json.tmp tauri.conf.json
   '';
 
   meta = {
@@ -87,4 +115,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "beagleeditor";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-})
+}
