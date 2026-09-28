From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] systemd-lsp: 2026.08.03 -> 0.2.0-2026.08.03
Date: Mon, 28 Sep 2026 17:31:20 +0000
Message-ID: <567956.patch.d86ce5529b61@nixpkgs.nixlore.dev>
In-Reply-To: <567956@nixpkgs.nixlore.dev>
References: <567956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567956/commits/d86ce5529b61723055cd6b2bb4125ab79b8433fe
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sets different values for the crate and git tags.
This is probably because they need to update bundled documents
with the same crate version.

https://github.com/JFryy/systemd-lsp/blob/8f9a9a604004fab97a4af5cd1e9f7fe6db843729/README.md?plain=1#L143

Since 2025.07.14, we have used only the git tag.

0c1e41a982b465aeadb729371d01a4e773afbd34

However, having no crate version in the package is not ideal.
This change restores the crate version and keeps the tag-based update.
This change also adds versionCheckHook and meta.changelog.
---
 pkgs/by-name/sy/systemd-lsp/package.nix | 43 +++++++++++++++++++------
 pkgs/by-name/sy/systemd-lsp/update.bash | 11 +++++++
 2 files changed, 45 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/sy/systemd-lsp/update.bash

diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
index 1e5b9c268816..20c456230ae0 100644
--- a/pkgs/by-name/sy/systemd-lsp/package.nix
+++ b/pkgs/by-name/sy/systemd-lsp/package.nix
@@ -1,21 +1,31 @@
 {
   lib,
   fetchFromGitHub,
-  nix-update-script,
   rustPlatform,
   stdenv,
+  versionCheckHook,
+  writeShellApplication,
+  curl,
+  yq-go,
+  common-updater-scripts,
+  nix,
+  nix-update,
 }:
 
+let
+  crateVersion = "0.2.0";
+  releaseDate = "2026.08.03";
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "systemd-lsp";
-  version = "2026.08.03";
+  version = "${crateVersion}-${releaseDate}";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "JFryy";
     repo = "systemd-lsp";
-    tag = "v${finalAttrs.version}";
+    tag = "v${releaseDate}";
     hash = "sha256-yMUUtcSpXn02zbxcljbkzT02DUEJPQBwCopmDxbTmR4=";
   };
 
@@ -28,18 +38,33 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-2+JTKSzreTmdUiv++WaG8kVV2hXDn6qeY9Cp7n51MP4=";
 
   doInstallCheck = true;
-  # Avoid versionCheckHook because upstream names tags differently from the version.
-  installCheckPhase = ''
-    runHook preInstallCheck
-    "$out/bin/${finalAttrs.meta.mainProgram}" --help
-    runHook postInstallCheck
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  preVersionCheck = ''
+    version=${crateVersion}
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit crateVersion releaseDate;
+
+    updateScript = lib.getExe (writeShellApplication {
+      name = "${finalAttrs.pname}-update-script";
+      runtimeInputs = [
+        curl
+        yq-go
+        common-updater-scripts
+        nix
+        nix-update
+      ];
+      text = builtins.readFile ./update.bash;
+    });
+  };
 
   meta = {
     description = "Language server implementation for systemd unit files made in Rust";
     homepage = "https://github.com/JFryy/systemd-lsp";
+    changelog = "https://github.com/JFryy/systemd-lsp/releases/tag/v${releaseDate}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mahyarmirrashed ];
     mainProgram = "systemd-lsp";
diff --git a/pkgs/by-name/sy/systemd-lsp/update.bash b/pkgs/by-name/sy/systemd-lsp/update.bash
new file mode 100644
index 000000000000..71bb3bba58cf
--- /dev/null
+++ b/pkgs/by-name/sy/systemd-lsp/update.bash
@@ -0,0 +1,11 @@
+# Update releaseDate
+release_date="$(curl --fail --silent 'https://api.github.com/repos/JFryy/systemd-lsp/releases/latest' | yq '.tag_name | sub("^v", "")')"
+update-source-version "$UPDATE_NIX_PNAME" "$release_date" --version-key=releaseDate
+
+# Update crateVersion
+new_src="$(nix-build --attr "pkgs.$UPDATE_NIX_PNAME.src" --no-out-link)"
+new_crate_ver="$(yq '.package.version' "$new_src/Cargo.toml")"
+update-source-version "$UPDATE_NIX_PNAME" "$new_crate_ver" --version-key=crateVersion --ignore-same-version --ignore-same-hash
+
+# Update cargoHash
+nix-update --version=skip "$UPDATE_NIX_PNAME"
