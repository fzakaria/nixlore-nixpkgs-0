From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sable-next-unwrapped: init at 2.3.8
Date: Mon, 12 Oct 2026 07:29:57 +0000
Message-ID: <573087.patch.0ac20a1ecc36@nixpkgs.nixlore.dev>
In-Reply-To: <573087@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087/commits/0ac20a1ecc364f6cf58910f82b1f21440256e790
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frontend of sable-next, the rewrite of Sable in Rust and Svelte that
is Sable's stable release since 2.0. Its Rust core is compiled to
WebAssembly. Releases are published on git.sable.moe.

Noise suppression in calls uses RNNoise, which comes with the pnpm
dependencies. SABLE_FOSS turns off the sourcemaps, which are only
useful with Sentry and were about a third of the output.

It is a separate package from sable-unwrapped, so that existing Sable 1
installs are not migrated without opting in.

Co-authored-by: Bart Oostveen <bart@bartoostveen.nl>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../sa/sable-next-unwrapped/package.nix       | 91 +++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/sa/sable-next-unwrapped/package.nix

diff --git a/pkgs/by-name/sa/sable-next-unwrapped/package.nix b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
new file mode 100644
index 000000000000..438f1f1fc993
--- /dev/null
+++ b/pkgs/by-name/sa/sable-next-unwrapped/package.nix
@@ -0,0 +1,91 @@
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
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "sable-next-unwrapped";
+  version = "2.3.8";
+
+  src = fetchFromForgejo {
+    domain = "git.sable.moe";
+    owner = "SableClient";
+    repo = "sable-next";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bCb1vN9LkwkuAjshp6Gq6cibMSUXl6ltzpVThlcrE+s=";
+  };
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    pnpm = pnpm_12;
+    fetcherVersion = 5;
+    hash = "sha256-1tgo7mxHHz2J5BT3NCSKONZIhwg5ouyZbtv5vBkhRn8=";
+  };
+
+  # the rust crates are compiled to wasm for the frontend,
+  # sable-desktop reuses them for its native build
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-BAg6nljjuDaIAXhplI0vFBX1h4eJCR72vo0CIUlTeY8=";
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
+    VITE_APP_VERSION = finalAttrs.version;
+    # the stable login redirect schemes, which sable-desktop registers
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
+    description = "Rewrite of the Sable Matrix client in Rust and Svelte";
+    homepage = "https://git.sable.moe/SableClient/sable-next";
+    changelog = "https://git.sable.moe/SableClient/sable-next/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      fugi
+      lashakamadadze
+    ];
+  };
+})
