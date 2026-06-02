From: "wduo87391" <wduo87391@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] project-graph: 3.0.7 -> 3.0.8
Date: Tue, 02 Jun 2026 11:11:14 +0000
Message-ID: <527094.patch.79d37421dc62@nixpkgs.nixlore.dev>
In-Reply-To: <527094@nixpkgs.nixlore.dev>
References: <527094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527094/commits/79d37421dc62fb90ebaf87a53f551e21ad475542
X-GitHub-Login: wduo87391
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/project-graph/package.nix | 30 ++++++++++++++++++-----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
index 46a74d44b707..b478e223bec3 100644
--- a/pkgs/by-name/pr/project-graph/package.nix
+++ b/pkgs/by-name/pr/project-graph/package.nix
@@ -16,11 +16,14 @@
   jq,
   versionCheckHook,
   nix-update-script,
+  libGL,
+  gst_all_1,
+  qt6,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "project-graph";
-  version = "3.0.7";
+  version = "3.0.8";
 
   __structuredAttrs = true;
 
@@ -28,18 +31,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "graphif";
     repo = "project-graph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QC1YTcyH7q+TJiGLF7zjKTe1OcfFd74fSFr+23iYMyQ=";
+    hash = "sha256-VI2elNYYDPJVLE0LIaUJHLeemUHokqHob5oB7jgQOL4=";
   };
 
-  cargoHash = "sha256-bsRX+iVo2jInWZvrX1fVE2oAqM8L/5zNzjRwtoviQN0=";
+  cargoHash = "sha256-RFYDFZ3NKr/7OxwgApexGnxR8ZQn09DFYNzhnqVYEzE=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-sTThym++UWKpKFZqhQJCewRKtdYe1tKNcESrxyxpLmY=";
+    hash = "sha256-6s5mv6hcpZUz/N5QNqUC8NamGT/B5Wv7DfY4Jte9jiQ=";
   };
 
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}"
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
+    )
+  '';
+
   postPatch = ''
     TAURI_CONFIG="app/src-tauri/tauri.conf.json"
     if [ -f "$TAURI_CONFIG" ]; then
@@ -53,6 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config --cflags Qt6WebEngineWidgets)"
     pnpm run build
   '';
 
@@ -66,18 +77,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapGAppsHook4
   ];
 
+  dontWrapQtApps = true;
+
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
     openssl
     webkitgtk_4_1
+    libGL
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    qt6.qtbase
+    qt6.qtwebengine
   ];
 
   cargoRoot = "app/src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  docheck = true;
+  doInstallCheck = true;
 
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script { };
 
