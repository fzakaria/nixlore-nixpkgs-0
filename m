From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sable-next-unwrapped: init at 26.12.2
Date: Thu, 22 Oct 2026 11:12:11 +0000
Message-ID: <577286.patch.c543a661a0cf@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286/commits/c543a661a0cff139621d69b0fda562c025b2aea5
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bart Oostveen <bart@bartoostveen.nl>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../sa/sable-next-unwrapped/package.nix       | 97 +++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/sa/sable-next-unwrapped/package.nix

diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
new file mode 100644
index 000000000000..05d5cc72a4e6
--- /dev/null
+++ b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromForgejo,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpmBuildHook,
+  pnpm_12,
+  nodejs-slim,
+  rustPlatform,
+  cargo,
+  rustc,
+  binaryen,
+  lld,
+  wasm-bindgen-cli_0_2_130,
+  llvmPackages,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "sable-next-unwrapped";
+  version = "26.12.2";
+
+  src = fetchFromForgejo {
+    domain = "git.sable.moe";
+    owner = "SableClient";
+    repo = "sable-next";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0xf22GLsgU1ybTClqwzQmNgXhQvCNLRAn5927NObsBQ=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-OYIynqOsGq1ulkrYvJtwdhhFgViDgYPK5bAyJyMZLtQ=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-YCedJHkanHaOhQa0c9W0A36GO3UjVdeX1xivyX25cQU=";
+  };
+
+  nativeBuildInputs = [
+    binaryen
+    # links the wasm module
+    lld
+    nodejs-slim
+    pnpm_12
+    pnpmConfigHook
+    pnpmBuildHook
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    wasm-bindgen-cli_0_2_130
+  ];
+
+  env = {
+    # we need an unwrapped clang/llvm-ar to build for target wasm32
+    CC_wasm32_unknown_unknown = lib.getExe llvmPackages.clang-unwrapped;
+    AR_wasm32_unknown_unknown = lib.getExe' llvmPackages.bintools-unwrapped "llvm-ar";
+    VITE_APP_VERSION = finalAttrs.version;
+    SABLE_BUILD_FLAVOR = "stable";
+    # no sourcemaps, they're about a third of the output and only useful with sentry
+    SABLE_FOSS = "1";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Matrix web client with a Rust core and a Svelte interface";
+    homepage = "https://git.sable.moe/SableClient/sable-next";
+    changelog = "https://git.sable.moe/SableClient/sable-next/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
+    license =
+      with lib.licenses;
+      AND [
+        agpl3Plus
+        cc-by-40
+      ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      fugi
+      lashakamadadze
+    ];
+  };
+})
