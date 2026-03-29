From: "Yus314" <shizhaoyoujie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kasane: init at 0.3.0
Date: Sun, 29 Mar 2026 00:14:58 +0000
Message-ID: <504545.patch.296bd7a5dddb@nixpkgs.nixlore.dev>
In-Reply-To: <504545@nixpkgs.nixlore.dev>
References: <504545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504545/commits/296bd7a5dddb378a86c7376c6c4f46592fff912c
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative frontend for the Kakoune text editor. Communicates with
Kakoune via JSON-RPC (kak -ui json) and provides a TUI backend
(crossterm) with an optional GPU backend (wgpu, feature-gated).

Includes WASM plugin runtime (wasmtime) for sandboxed, composable
editor plugins.
---
 pkgs/by-name/ka/kasane/package.nix | 108 +++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/ka/kasane/package.nix

diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
new file mode 100644
index 000000000000..27e3f23f6f9e
--- /dev/null
+++ b/pkgs/by-name/ka/kasane/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  kakoune,
+  makeWrapper,
+  testers,
+  nix-update-script,
+  withGui ? false,
+  vulkan-loader,
+  wayland,
+  wayland-protocols,
+  libxkbcommon,
+  libX11,
+  libXcursor,
+  libXrandr,
+  libXi,
+  fontconfig,
+  freetype,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kasane";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Yus314";
+    repo = "kasane";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Vc7gG9xHaKujv7jb2Gn+NDpRaQPDpNLa4e7dr79LbFI=";
+  };
+
+  cargoHash = "sha256-GLl/7PHmsN3cqqTbkN/wFgccQsuV8vqg4iSxh3ihXw4=";
+
+  cargoBuildFlags = [
+    "-p"
+    "kasane"
+  ];
+  buildFeatures = lib.optionals withGui [ "gui" ];
+
+  # kasane crate tests require a running kakoune process
+  cargoTestFlags = [
+    "-p"
+    "kasane-core"
+    "-p"
+    "kasane-tui"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+    vulkan-loader
+    wayland
+    wayland-protocols
+    libxkbcommon
+    libX11
+    libXcursor
+    libXrandr
+    libXi
+    fontconfig
+    freetype
+  ];
+
+  postInstall =
+    let
+      wrapArgs = lib.concatStringsSep " " (
+        [
+          "--prefix PATH : ${lib.makeBinPath [ kakoune ]}"
+        ]
+        ++ lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+          "--prefix LD_LIBRARY_PATH : ${
+            lib.makeLibraryPath [
+              vulkan-loader
+              wayland
+              libxkbcommon
+            ]
+          }"
+        ]
+      );
+    in
+    ''
+      wrapProgram $out/bin/kasane ${wrapArgs}
+    '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Alternative frontend for the Kakoune text editor";
+    homepage = "https://github.com/Yus314/kasane";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ yus314 ];
+    mainProgram = "kasane";
+  };
+})
