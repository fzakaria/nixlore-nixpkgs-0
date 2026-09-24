From: "the-furry-hubofeverything" <hubblethewolverine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] markpad: init at 2.7.6
Date: Thu, 24 Sep 2026 03:21:41 +0000
Message-ID: <566384.patch.b45efdd4b17a@nixpkgs.nixlore.dev>
In-Reply-To: <566384@nixpkgs.nixlore.dev>
References: <566384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566384/commits/b45efdd4b17ae343c287f47f8561b8efa3aa44cc
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markpad/package.nix | 70 +++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ma/markpad/package.nix

diff --git a/pkgs/by-name/ma/markpad/package.nix b/pkgs/by-name/ma/markpad/package.nix
new file mode 100644
index 000000000000..5f931fd8a997
--- /dev/null
+++ b/pkgs/by-name/ma/markpad/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  stdenv,
+  wrapGAppsHook4,
+  glib-networking,
+  openssl,
+  webkitgtk_4_1,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "markpad";
+  version = "2.7.6";
+
+  cargoHash = "sha256-OUC6BxiyXb/Uhjam9MvV4GkABv122M4J+/OrNLP8D30=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-pyU3Jb5Qy0xx3OHp+jeZEGeOIyKF77W0DSSIRsb7f1M=";
+  };
+
+  src = fetchFromGitHub {
+    owner = "sftwrdotdev";
+    repo = "Markpad";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-baxW7kkBw3IfHD1oCPq5Ny88l0rNXGjHIetH3TT+xWc=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+
+    nodejs
+    npmHooks.npmConfigHook
+
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    openssl
+    webkitgtk_4_1
+  ];
+
+  cargoRoot = "src-tauri";
+  tauriBuildFlags = "--no-sign";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A lightweight, minimalist Markdown viewer and text editor built for productivity across Windows, macOS, and Linux.";
+    homepage = "https://github.com/sftwrdotdev/Markpad";
+    changelog = "https://github.com/sftwrdotdev/Markpad/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hubble ];
+    mainProgram = "markpad";
+    platforms = [ "x86_64-linux" ];
+  };
+})
