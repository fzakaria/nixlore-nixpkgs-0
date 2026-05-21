From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nuclear: fix Darwin build support
Date: Thu, 21 May 2026 17:57:39 +0000
Message-ID: <522744.patch.c60abe670510@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744/commits/c60abe670510d0dd703c704a8af5d8443324a978
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add `darwin` input and `darwin.autoSignDarwinBinariesHook` to `nativeBuildInputs` on Darwin
- add `preBuild` on Darwin to stub out `xattr` with a no-op shim, preventing Tauri from failing on missing extended attribute tooling
- extend `postPatch` on Darwin to set `bundle.macOS.signingIdentity = null` in `tauri.conf.json`, disabling built-in codesigning
- add `tauriBuildFlags = [ "--verbose" ]`
- reorganise function arguments into annotated sections (Common, Linux Dependents, Darwin Dependents)
- use explicit `lib.platforms.linux ++ lib.platforms.darwin` instead of `with lib.platforms`

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
Assisted-by: Gemini 3.1 Pro Preview
---
 pkgs/by-name/nu/nuclear/package.nix | 33 +++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nu/nuclear/package.nix b/pkgs/by-name/nu/nuclear/package.nix
index 8d18fcc9bff5..47ecd1f66bfa 100644
--- a/pkgs/by-name/nu/nuclear/package.nix
+++ b/pkgs/by-name/nu/nuclear/package.nix
@@ -3,19 +3,23 @@
   fetchPnpmDeps,
   lib,
   rustPlatform,
+  # Common
   cargo-tauri,
-  glib-networking,
   jq,
   moreutils,
   nix-update-script,
   nodejs_22,
-  openssl,
   pkg-config,
   pnpmConfigHook,
   pnpm_10,
   stdenv,
+  # Linux Dependents
+  glib-networking,
+  openssl,
   webkitgtk_4_1,
   wrapGAppsHook4,
+  # Darwin Dependents
+  darwin,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nuclear";
@@ -42,18 +46,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "packages/player/src-tauri";
 
+  preBuild = lib.optionals stdenv.hostPlatform.isDarwin ''
+    mkdir -p $TMPDIR/mock_bin
+
+    # Create a fake `xattr` that simply exits with 0 (success)
+    cat << 'EOF' > $TMPDIR/mock_bin/xattr
+    #!/usr/bin/env bash
+    exit 0
+    EOF
+
+    chmod +x $TMPDIR/mock_bin/xattr
+
+    export PATH="$TMPDIR/mock_bin:$PATH"
+  '';
+
   postPatch =
     let
       tauriConfJson = "${finalAttrs.cargoRoot}/tauri.conf.json";
     in
     ''
       jq '.bundle.createUpdaterArtifacts = false' ${tauriConfJson} | sponge ${tauriConfJson}
+    ''
+    # disable Tauri's built-in codesigning
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      jq '.bundle.macOS.signingIdentity = null' ${tauriConfJson} | sponge ${tauriConfJson}
     '';
 
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
   cargoHash = "sha256-bVioujpKUo3q3pNqFwgPRP+kFRZsNXxALDxXbpV0CjY=";
 
+  tauriBuildFlags = [ "--verbose" ];
+
   nativeBuildInputs = [
     cargo-tauri.hook
     jq
@@ -63,7 +87,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pnpmConfigHook
     pnpm_10
     wrapGAppsHook4
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.autoSignDarwinBinariesHook ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
@@ -77,7 +102,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://nuclear.js.org/";
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.NotAShelf ];
-    platforms = with lib.platforms; linux ++ darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "nuclear-music-player";
   };
 })
