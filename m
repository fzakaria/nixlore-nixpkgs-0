From: "Janco" <git@sl.jpieters.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sharkfin: init at 0.12.1
Date: Wed, 11 Nov 2026 15:51:53 +0000
Message-ID: <586784.patch.ef2b884fd43f@nixpkgs.nixlore.dev>
In-Reply-To: <586784@nixpkgs.nixlore.dev>
References: <586784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586784/commits/ef2b884fd43f7b30f3f130ea4aee13f43c1fa533
X-GitHub-Login: JancoPieters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configurator for Attack Shark and other ROYUAN keyboards, built with Tauri.

https://getsharkfin.com/
---
 pkgs/by-name/sh/sharkfin/package.nix | 79 ++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/sh/sharkfin/package.nix

diff --git a/pkgs/by-name/sh/sharkfin/package.nix b/pkgs/by-name/sh/sharkfin/package.nix
new file mode 100644
index 000000000000..fa0f724ff126
--- /dev/null
+++ b/pkgs/by-name/sh/sharkfin/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  udev,
+  udevCheckHook,
+  webkitgtk_4_1,
+  wrapGAppsHook4,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sharkfin";
+  version = "0.12.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dniminenn";
+    repo = "sharkfin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b8A5SIZTVGHl9dnN6AZFLpf+FlofSadUU9YWgnvp1b0=";
+  };
+
+  cargoRoot = "app/src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-dE8sM1Yp+icq2sBayXrQ69q1q5byHMIhog+VQdCqG/Q=";
+
+  npmRoot = "app";
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/app";
+    hash = "sha256-RitzxFpewmJY0simfmvRqgmnVlQqrvkofuM40INtgIQ=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+    nodejs
+    npmHooks.npmConfigHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    udev
+    webkitgtk_4_1
+  ];
+
+  doInstallCheck = true;
+
+  # Upstream does not specify a bundle category.
+  postPatch = ''
+    substituteInPlace app/src-tauri/tauri.conf.json \
+      --replace-fail '"targets": "all",' '"targets": "all", "category": "Utility",'
+  '';
+
+  nativeInstallCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    udevCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Configurator for Attack Shark and other ROYUAN keyboards";
+    homepage = "https://getsharkfin.com/";
+    changelog = "https://github.com/dniminenn/sharkfin/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "sharkfin";
+    maintainers = [ lib.maintainers.jancopieters ];
+  };
+})
