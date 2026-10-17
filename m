From: "Mani Arasteh" <mani.arasteh92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beagleeditor: init at 26.4.2
Date: Sat, 17 Oct 2026 13:35:42 +0000
Message-ID: <575263.patch.cc2f43296b38@nixpkgs.nixlore.dev>
In-Reply-To: <575263@nixpkgs.nixlore.dev>
References: <575263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575263/commits/cc2f43296b38c487e0c472e2eb860273b97b969e
X-GitHub-Login: ManiProjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beagleeditor/package.nix | 118 +++++++++++++++++++++++
 1 file changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/be/beagleeditor/package.nix

diff --git a/pkgs/by-name/be/beagleeditor/package.nix b/pkgs/by-name/be/beagleeditor/package.nix
new file mode 100644
index 000000000000..671ea542e565
--- /dev/null
+++ b/pkgs/by-name/be/beagleeditor/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  bun,
+  nodejs,
+  pkg-config,
+  jq,
+  wrapGAppsHook3,
+  cargo-tauri,
+  gtk3,
+  glib,
+  libsoup_3,
+  webkitgtk_4_1,
+  openssl,
+  zstd,
+  apple-sdk_15,
+}:
+
+let
+  version = "26.4.2";
+
+  src = fetchFromGitHub {
+    owner = "beagleeditor";
+    repo = "editor";
+    tag = "v${version}";
+    hash = "sha256-zNz409/PBe9rtCrQSSh1mhCCdhnZEwzPLnIF2jSYJsQ=";
+  };
+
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
+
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
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    pkg-config
+    jq
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook3
+  ];
+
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
+
+  postPatch = ''
+    chmod -R u+w "$NIX_BUILD_TOP/source"
+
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
+
+    mv tauri.conf.json.tmp tauri.conf.json
+  '';
+
+  meta = {
+    description = "A 'beagleful' editor";
+    homepage = "https://github.com/beagleeditor/editor";
+    license = lib.licenses.mit;
+    mainProgram = "beagleeditor";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
