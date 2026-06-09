From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proton-pass-cli: build from source
Date: Tue, 09 Jun 2026 12:52:50 +0000
Message-ID: <529921.patch.6349e1e3831f@nixpkgs.nixlore.dev>
In-Reply-To: <529921@nixpkgs.nixlore.dev>
References: <529921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529921/commits/6349e1e3831f062152dbefd1acf72ecb27a119e1
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (GLM-5.3-Flash)
---
 pkgs/by-name/pr/proton-pass-cli/package.nix | 91 ++++++++-------------
 1 file changed, 32 insertions(+), 59 deletions(-)

diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
index 53e29412f5c8..442fef54fe2d 100644
--- a/pkgs/by-name/pr/proton-pass-cli/package.nix
+++ b/pkgs/by-name/pr/proton-pass-cli/package.nix
@@ -1,49 +1,53 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  curl,
-  common-updater-scripts,
-  jq,
+  rustPlatform,
+  fetchFromGitHub,
   keyutils,
   libgcc,
   makeBinaryWrapper,
+  openssl,
+  pkg-config,
+  sqlcipher,
   versionCheckHook,
-  writeShellScript,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proton-pass-cli";
   version = "2.7.0";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
-  src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};
+  src = fetchFromGitHub {
+    owner = "protonpass";
+    repo = "pass-cli";
+    tag = finalAttrs.version;
+    hash = "sha256-tiOPGgMXY14k9FsTDcF0uYVEQ8pcK2xijz9HSwiLGNo";
+  };
+
+  cargoHash = "sha256-LLzs6VIn6IxPNluzjXtK61FucxPtmi8vgPn09fNwb9k=";
+
+  # pass-uniffi-bindgen generates the Python bindings via maturin; its source
+  # directory is not published in the GitHub repo, so it can't be a member
+  postPatch = ''
+    sed -i '/uniffi-bindgen/d' Cargo.toml
+  '';
 
   nativeBuildInputs = [
     makeBinaryWrapper
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook
+    pkg-config
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    openssl
+    sqlcipher
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     keyutils
     libgcc
   ];
 
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 $src $out/bin/pass-cli
-
-    runHook postInstall
-  '';
-
   postFixup = ''
     wrapProgram $out/bin/pass-cli --set PROTON_PASS_NO_UPDATE_CHECK 1
   '';
@@ -53,40 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     versionCheckHook
   ];
 
-  passthru = {
-    sources = {
-      "aarch64-darwin" = fetchurl {
-        url = "https://proton.me/download/pass-cli/${finalAttrs.version}/pass-cli-macos-aarch64";
-        hash = "sha256-8XIiYZtMTEES7Mw3lu3qS8Dko0HciWD3u0AjeCrcxKE=";
-      };
-      "aarch64-linux" = fetchurl {
-        url = "https://proton.me/download/pass-cli/${finalAttrs.version}/pass-cli-linux-aarch64";
-        hash = "sha256-k5GNViFZPKyIlWhU0PUsvEOFHc2cAYQP/kioizvoTGs=";
-      };
-      "x86_64-linux" = fetchurl {
-        url = "https://proton.me/download/pass-cli/${finalAttrs.version}/pass-cli-linux-x86_64";
-        hash = "sha256-/ZM+dheaWjOylYU+nGaW5J5YT+IUGxqvxjo9eMB5HNs=";
-      };
-    };
-    updateScript = writeShellScript "update-proton-pass-cli" ''
-      set -o errexit
-      export PATH="${
-        lib.makeBinPath [
-          curl
-          jq
-          common-updater-scripts
-        ]
-      }"
-      NEW_VERSION=$(curl --silent https://proton.me/download/pass-cli/versions.json | jq '.passCliVersions.version' --raw-output)
-      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
-          echo "No update available."
-          exit 0
-      fi
-      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
-        update-source-version "proton-pass-cli" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
-      done
-    '';
-  };
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Command-line interface for managing your Proton Pass vaults, items, and secrets";
@@ -94,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     mainProgram = "pass-cli";
     maintainers = with lib.maintainers; [ delafthi ];
-    platforms = lib.attrNames finalAttrs.passthru.sources;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
 })
