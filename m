From: "Mani Arasteh" <mani.arasteh92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update package.nix
Date: Sat, 17 Oct 2026 13:00:55 +0000
Message-ID: <575246.patch.3f3423f364c1@nixpkgs.nixlore.dev>
In-Reply-To: <575246@nixpkgs.nixlore.dev>
References: <575246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575246/commits/3f3423f364c1f36748a1aabf40a583a70ccf662e
X-GitHub-Login: ManiProjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beagleeditor/package.nix | 118 ++++++++++++++---------
 1 file changed, 72 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/be/beagleeditor/package.nix b/pkgs/by-name/be/beagleeditor/package.nix
index 9f680c247477..7eef9312cc09 100644
--- a/pkgs/by-name/be/beagleeditor/package.nix
+++ b/pkgs/by-name/be/beagleeditor/package.nix
@@ -1,64 +1,90 @@
-{ lib, stdenv, fetchFromGitHub, python3, pyinstaller, pip, makeWrapper }:
 
-stdenv.mkDerivation rec {
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  bun,
+  nodejs,
+  pkg-config,
+  wrapGAppsHook3,
+  cargo-tauri,
+  gtk3,
+  glib,
+  libsoup_3,
+  webkitgtk_4_1,
+  openssl,
+  zstd,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "beagleeditor";
-  version = "2024.4.0.1";
+  version = "26.4.1";
 
   src = fetchFromGitHub {
-    owner = "beaglesoftware";
+    owner = "beagleeditor";
     repo = "editor";
-    rev = "refs/heads/main";
-    sha256 = "sha256-placeholder"; # Replace this with the actual hash from nix-prefetch-url
+    tag = "v${finalAttrs.version}";
+    hash = lib.fakeHash;
   };
 
+  sourceRoot = "${finalAttrs.src.name}/src-tauri";
+
+  cargoHash = lib.fakeHash;
+
   nativeBuildInputs = [
-    pyinstaller
-    makeWrapper
+    bun
+    nodejs
+    pkg-config
+    cargo-tauri
+  ] ++ lib.optionals stdenv.isLinux [
+    wrapGAppsHook3
   ];
 
-  buildInputs = [
-    python3
-  ];
+  buildInputs =
+    [
+      openssl
+      zstd
+    ]
+    ++ lib.optionals stdenv.isLinux [
+      gtk3
+      glib
+      libsoup_3
+      webkitgtk_4_1
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.AppKit
+      darwin.apple_sdk.frameworks.WebKit
+      darwin.apple_sdk.frameworks.Security
+      darwin.apple_sdk.frameworks.CoreServices
+    ];
 
-  buildPhase = ''
-    # Extract the tarball to a temporary directory
-    mkdir -p /tmp/beagleeditor-nix-setup
-    cp -r . /tmp/beagleeditor-nix-setup
-
-    # Download requirements.txt and install dependencies with pip
-    curl -o requirements.txt https://raw.githubusercontent.com/beaglesoftware/editor/refs/heads/main/requirements.txt
-    ${python3.executable} -m pip install --prefix=$out --upgrade pip
-    ${python3.executable} -m pip install --prefix=$out -r requirements.txt
+  preBuild = ''
+    cd ..
+    bun install --frozen-lockfile
+    bun run build
+    cd src-tauri
+  '';
 
-    # Run PyInstaller to build the binary
-    cd /tmp/beagleeditor-nix-setup
-    pyinstaller \
-      --add-data "syntax.py:." \
-      --add-data "autocomplete.py:." \
-      --add-data "splash.py:." \
-      --add-data "compile_c.sh:." \
-      --add-data "compile_cpp.sh:." \
-      --add-data "compile_c_cpp.bat:." \
-      --add-data "compile_cs.bat:." \
-      --add-data "splash.png:." \
-      -i ~/Downloads/Frame\\ 1-3.png \
-      --windowed \
-      --onefile BeagleEditor.py
+  buildPhase = ''
+    runHook preBuild
+    cargo build --release --locked
+    runHook postBuild
   '';
 
   installPhase = ''
-    # Move the generated binary to the output directory
-    mkdir -p $out/bin/beagleeditor
-    mv dist/BeagleEditor $out/bin/beagleeditor
-
-    # Create a wrapper for better usage
-    makeWrapper $out/bin/beagleeditor $out/bin/beagleeditor-wrapper
+    runHook preInstall
+    install -Dm755 target/release/beagleeditor \
+      "$out/bin/beagleeditor"
+    runHook postInstall
   '';
 
-  meta = with lib; {
-    description = "BeagleEditor: A Python-based editor with custom tools";
-    homepage = "https://github.com/beaglesoftware/editor";
-    license = licenses.mit;
-    maintainers = with maintainers; [ your-nixpkgs-handle ];
+  meta = {
+    description = "A 'beagleful' editor";
+    homepage = "https://github.com/beagleeditor/editor";
+    license = lib.licenses.mit;
+    mainProgram = "beagleeditor";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
