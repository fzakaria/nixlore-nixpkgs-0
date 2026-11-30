From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] verus: init at 0.2026.12.06.d8ac11a
Date: Mon, 30 Nov 2026 18:24:43 +0000
Message-ID: <595697.patch.912d760f191b@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/912d760f191b389b98412e87551a3c0d33680076
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ve/verus/package.nix    | 140 +++++++++++++++++++++++++++
 pkgs/by-name/ve/verus/update-pins.sh |  19 ++++
 2 files changed, 159 insertions(+)
 create mode 100644 pkgs/by-name/ve/verus/package.nix
 create mode 100755 pkgs/by-name/ve/verus/update-pins.sh

diff --git a/pkgs/by-name/ve/verus/package.nix b/pkgs/by-name/ve/verus/package.nix
new file mode 100644
index 000000000000..a22aa5c533e8
--- /dev/null
+++ b/pkgs/by-name/ve/verus/package.nix
@@ -0,0 +1,140 @@
+{
+  lib,
+  stdenv,
+  rustPackages_1_100,
+  _experimental-update-script-combinators,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  pkg-config,
+  nix-update-script,
+  singular,
+  verusfmt,
+  z3,
+  zstd,
+  withSingular ? false,
+}:
+
+let
+  inherit (rustPackages_1_100) cargo rustPlatform rustc;
+
+  z3' = z3.overrideAttrs (prevAttrs: {
+    version = "4.16.0";
+    src = prevAttrs.src.override { hash = "sha256-DnhX3kxggnFmyYwXEPBsBA1rh4oor1oIJR5TMJk/jvc="; };
+  });
+
+  wrapperArgs = [
+    "--set-default"
+    "VERUS_USE_RUSTUP"
+    "0"
+    "--set-default"
+    "VERUSFMT"
+    (lib.getExe verusfmt)
+  ]
+  ++ lib.optionals withSingular [
+    "--set-default"
+    "VERUS_SINGULAR_PATH"
+    (lib.getExe singular)
+  ];
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "verus";
+  version = "0.2026.12.06.d8ac11a";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "verus-lang";
+    repo = "verus";
+    tag = "release/${finalAttrs.version}";
+    hash = "sha256-KvSqjuHyJM7yp8w4RBsT+ipRZw7Si0hQ+Hm9/T4Tv6g=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/source";
+
+  cargoHash = "sha256-KFVsdrD7stx+m49XUmfY8Plfd0Tc+lll+LxyIzZJ5oI=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    rustc.llvm
+    zstd
+  ];
+
+  env = {
+    VARGO_BUILD_VERSION = finalAttrs.version;
+    VARGO_BUILD_SHA = lib.last (lib.splitString "." finalAttrs.version);
+    VARGO_TOOLCHAIN = "${rustc.version}-${stdenv.hostPlatform.rust.rustcTarget}";
+    VERUS_USE_RUSTUP = "0";
+  };
+
+  buildFeatures = lib.optional withSingular "rust_verify/singular";
+
+  cargoBuildFlags = [
+    "--package=rust_verify"
+    "--package=verus"
+    "--package=cargo-verus"
+    "--package=cargo-verus-toolchains"
+  ];
+
+  postBuild = ''
+    mkdir -p target-verus/release
+    cp target-verus/${stdenv.hostPlatform.rust.cargoShortTarget}/release/{rust_verify,verus,cargo-verus,create-release} \
+      target-verus/release/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -add_rpath "${rustc.unwrapped}/lib" target-verus/release/rust_verify
+  ''
+  + ''
+    ln -s ${lib.getExe z3'} z3
+    CARGO=${lib.getExe cargo} target-verus/release/cargo-verus build --release --offline \
+      --manifest-path vstd/Cargo.toml
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    target-verus/release/create-release --output-dir $out/lib/verus
+
+    for program in verus cargo-verus; do
+      makeWrapper $out/lib/verus/$program $out/bin/$program ${lib.escapeShellArgs wrapperArgs}
+    done
+
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/verus ../examples/guide/getting_started.rs
+    ${lib.optionalString withSingular "$out/bin/verus ../examples/integer_ring/integer_ring.rs"}
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    z3 = z3';
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [ "--version-regex=^release/([0-9a-f.]+)$" ];
+      })
+      ./update-pins.sh
+    ];
+  };
+
+  meta = {
+    description = "Verified Rust for low-level systems code";
+    homepage = "https://github.com/verus-lang/verus";
+    changelog = "https://github.com/verus-lang/verus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anish ];
+    platforms = lib.intersectLists (lib.platforms.linux ++ lib.platforms.darwin) rustc.meta.platforms;
+    mainProgram = "verus";
+  };
+})
diff --git a/pkgs/by-name/ve/verus/update-pins.sh b/pkgs/by-name/ve/verus/update-pins.sh
new file mode 100755
index 000000000000..bb94a31ba184
--- /dev/null
+++ b/pkgs/by-name/ve/verus/update-pins.sh
@@ -0,0 +1,19 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p gnused nix nix-update
+
+set -euo pipefail
+
+package=$(dirname "$0")/package.nix
+src=$(nix-build --no-out-link -A verus.src)
+
+rust=$(sed -n 's/^channel = "\([0-9]*\)\.\([0-9]*\)\..*"$/\1_\2/p' "$src/rust-toolchain.toml")
+z3=$(sed -n 's/^pub const Z3_VERSION: &str = "\(.*\)";$/\1/p' \
+  "$src/source/cargo-verus-toolchains/src/external_deps.rs")
+
+if ! nix-instantiate --eval -A "rustPackages_$rust.rustc.version" >/dev/null; then
+  echo "verus needs rustPackages_$rust, which nixpkgs does not have" >&2
+  exit 1
+fi
+sed -i "s/rustPackages_[0-9]*_[0-9]*/rustPackages_$rust/g" "$package"
+
+nix-update verus.z3 --version "$z3" --override-filename "$package"
