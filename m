From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-interpreter: init at 0.40.0
Date: Thu, 03 Sep 2026 11:01:22 +0000
Message-ID: <559493.patch.450879e96452@nixpkgs.nixlore.dev>
In-Reply-To: <559493@nixpkgs.nixlore.dev>
References: <559493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559493/commits/450879e96452269dd48c26b1b5d6b074cd6f683d
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-interpreter/fetchers.nix |  32 ++++
 .../op/open-interpreter/librusty_v8.nix       |  12 ++
 .../librusty_v8_src_binding.nix               |  12 ++
 pkgs/by-name/op/open-interpreter/package.nix  | 164 ++++++++++++++++++
 .../op/open-interpreter/update-librusty.sh    |  65 +++++++
 5 files changed, 285 insertions(+)
 create mode 100644 pkgs/by-name/op/open-interpreter/fetchers.nix
 create mode 100644 pkgs/by-name/op/open-interpreter/librusty_v8.nix
 create mode 100644 pkgs/by-name/op/open-interpreter/librusty_v8_src_binding.nix
 create mode 100644 pkgs/by-name/op/open-interpreter/package.nix
 create mode 100755 pkgs/by-name/op/open-interpreter/update-librusty.sh

diff --git a/pkgs/by-name/op/open-interpreter/fetchers.nix b/pkgs/by-name/op/open-interpreter/fetchers.nix
new file mode 100644
index 000000000000..1b7738ba10f9
--- /dev/null
+++ b/pkgs/by-name/op/open-interpreter/fetchers.nix
@@ -0,0 +1,32 @@
+# not a stable interface, do not reference outside the open-interpreter package but make a copy if you need
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+{
+  fetchLibrustyV8 =
+    args:
+    fetchurl {
+      name = "librusty_v8-${args.version}";
+      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+      sha256 = args.shas.${stdenv.hostPlatform.system};
+      meta = {
+        inherit (args) version;
+        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      };
+    };
+
+  fetchLibrustyV8SrcBinding =
+    args:
+    fetchurl {
+      name = "src_binding-${args.version}";
+      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/src_binding_release_${stdenv.hostPlatform.rust.rustcTarget}.rs";
+      sha256 = args.shas.${stdenv.hostPlatform.system};
+      meta = {
+        inherit (args) version;
+        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      };
+    };
+}
diff --git a/pkgs/by-name/op/open-interpreter/librusty_v8.nix b/pkgs/by-name/op/open-interpreter/librusty_v8.nix
new file mode 100644
index 000000000000..88b95d60b50d
--- /dev/null
+++ b/pkgs/by-name/op/open-interpreter/librusty_v8.nix
@@ -0,0 +1,12 @@
+# auto-generated file -- DO NOT EDIT!
+{ fetchLibrustyV8 }:
+
+fetchLibrustyV8 {
+  version = "150.4.0";
+  shas = {
+    x86_64-linux = "0v5hi3s56b6yk7nh5n0wygh7fn0j41yyjz5903r227qv0yvzssaq";
+    aarch64-linux = "1lvx9xjzv7ibqvg5jnaxqaaim0lw4dwfgf6kw0pjfdrkmm97s5xp";
+    riscv64-linux = "1lmx74mwavvx6rbwa7aq0pkjc58mxqy9hysbhpkhc3573360jdjh";
+    aarch64-darwin = "043bgs3hcvrn1yzknrxchqnki8r9p7ggk9zbiaqwa8mqhlagin6c";
+  };
+}
diff --git a/pkgs/by-name/op/open-interpreter/librusty_v8_src_binding.nix b/pkgs/by-name/op/open-interpreter/librusty_v8_src_binding.nix
new file mode 100644
index 000000000000..26e2b94a1212
--- /dev/null
+++ b/pkgs/by-name/op/open-interpreter/librusty_v8_src_binding.nix
@@ -0,0 +1,12 @@
+# auto-generated file -- DO NOT EDIT!
+{ fetchLibrustyV8SrcBinding }:
+
+fetchLibrustyV8SrcBinding {
+  version = "150.4.0";
+  shas = {
+    x86_64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
+    aarch64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
+    riscv64-linux = "01l53l6nk4p5brpz2v3svqijx3hz5nqry8q7x12vdgbrwim849vp";
+    aarch64-darwin = "0krrb2vh4skvfmzwpcqkl55bg2gyn943drqa8snp16lwz06dynna";
+  };
+}
diff --git a/pkgs/by-name/op/open-interpreter/package.nix b/pkgs/by-name/op/open-interpreter/package.nix
new file mode 100644
index 000000000000..2a8d8cb6133c
--- /dev/null
+++ b/pkgs/by-name/op/open-interpreter/package.nix
@@ -0,0 +1,164 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  bubblewrap,
+  clang,
+  cmake,
+  gitMinimal,
+  libcap,
+  libclang,
+  librusty_v8 ? callPackage ./librusty_v8.nix {
+    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
+  },
+  librusty_v8_src_binding ? callPackage ./librusty_v8_src_binding.nix {
+    inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8SrcBinding;
+  },
+  lld,
+  makeBinaryWrapper,
+  nix-update-script,
+  pkg-config,
+  openssl,
+  ripgrep,
+  versionCheckHook,
+  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  _experimental-update-script-combinators,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "open-interpreter";
+  version = "0.0.40";
+
+  src = fetchFromGitHub {
+    owner = "openinterpreter";
+    repo = "openinterpreter";
+    tag = "rust-v${finalAttrs.version}";
+    hash = "sha256-sdYloCCBNPut67p6HYjUHLCdt0JGnHBMD/UDpplevus=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/codex-rs";
+
+  cargoHash = "sha256-LbXflYvKPNvV7Uxk/aUxjcd8Ik8W8BfOxwrH3tYSuM4=";
+
+  __structuredAttrs = true;
+
+  # Match upstream's release build for the interpreter binary, plus its
+  # codex-code-mode-host runtime companion for out-of-process V8 execution.
+  cargoBuildFlags = [
+    "--package"
+    "codex-cli"
+    "--package"
+    "codex-code-mode-host"
+  ];
+  cargoCheckFlags = [
+    "--package"
+    "codex-cli"
+    "--package"
+    "codex-code-mode-host"
+  ];
+
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'lto = "thin"' "" \
+      --replace-fail 'codegen-units = 4' ""
+
+    # Completions are emitted under the hardcoded upstream Codex name; every
+    # other user-facing string already derives it from the active product.
+    substituteInPlace cli/src/main.rs \
+      --replace-fail 'let name = "codex";' 'let name = product_command_name();'
+  '';
+
+  nativeBuildInputs = [
+    clang
+    cmake
+    gitMinimal
+    installShellFiles
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    libclang
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap
+  ];
+
+  # NOTE: set LIBCLANG_PATH so bindgen can locate libclang, and adjust
+  # warning-as-error flags to avoid known false positives (GCC's
+  # stringop-overflow in BoringSSL's a_bitstr.cc) while keeping Clang's
+  # character-conversion warning-as-error disabled.
+  env = {
+    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
+    NIX_CFLAGS_COMPILE = toString (
+      lib.optionals stdenv.cc.isGNU [
+        "-Wno-error=stringop-overflow"
+      ]
+      ++ lib.optionals stdenv.cc.isClang [
+        "-Wno-error=character-conversion"
+      ]
+    );
+    RUSTY_V8_ARCHIVE = librusty_v8;
+    RUSTY_V8_SRC_BINDING_PATH = librusty_v8_src_binding;
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # Link with lld on Darwin. nixpkgs' classic open-source ld64 fails to insert
+    # ARM64 branch thunks for this binary, producing `b(l) ARM64 branch out of range`.
+    NIX_CFLAGS_LINK = "-fuse-ld=${lib.getExe' lld "ld64.lld"}";
+  };
+
+  # NOTE: part of the test suite requires access to networking, local shells and
+  # apple system configuration. This is inherited from Codex upstream, which is
+  # packaged with checks disabled for the same reason.
+  doCheck = false;
+
+  postInstall = ''
+    # The fork keeps Codex's crate and binary names internally; `interpreter`
+    # (aliased `i`) is the product command, and argv0 is what selects the
+    # Open Interpreter branding at runtime.
+    mv $out/bin/codex $out/bin/interpreter
+    ln -s interpreter $out/bin/i
+
+    # Internal log-tailing helper, too generic a name to put on PATH.
+    rm $out/bin/logs_client
+  ''
+  + lib.optionalString installShellCompletions ''
+    installShellCompletion --cmd interpreter \
+      --bash <($out/bin/interpreter completion bash) \
+      --fish <($out/bin/interpreter completion fish) \
+      --zsh <($out/bin/interpreter completion zsh)
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/interpreter --prefix PATH : ${
+      lib.makeBinPath ([ ripgrep ] ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ])
+    }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script {
+      extraArgs = [
+        "--use-github-releases"
+        "--version-regex"
+        "^rust-v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    })
+    ./update-librusty.sh
+  ];
+
+  meta = {
+    description = "Coding agent for open models, running in your terminal";
+    homepage = "https://github.com/openinterpreter/openinterpreter";
+    changelog = "https://github.com/openinterpreter/openinterpreter/blob/rust-v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "interpreter";
+    maintainers = with lib.maintainers; [ happysalada ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/op/open-interpreter/update-librusty.sh b/pkgs/by-name/op/open-interpreter/update-librusty.sh
new file mode 100755
index 000000000000..7a105cb849f9
--- /dev/null
+++ b/pkgs/by-name/op/open-interpreter/update-librusty.sh
@@ -0,0 +1,65 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p gnugrep gnused nix jq
+# shellcheck shell=bash
+
+set -eu -o pipefail
+
+echo "librusty_v8: UPDATING"
+
+# ASSUMES; The Cargo.lock file is located at <REPO>/codex-rs/Cargo.toml
+
+LATEST_VERSION=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://api.github.com/repos/openinterpreter/openinterpreter/releases/latest" | jq --raw-output .tag_name)
+CARGO_LOCK=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://github.com/openinterpreter/openinterpreter/raw/$LATEST_VERSION/codex-rs/Cargo.lock")
+
+PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
+OUTPUT_FILE="$PACKAGE_DIR/librusty_v8.nix"
+NEW_VERSION=$(echo "$CARGO_LOCK" | grep --after-context 5 'name = "v8"' | grep 'version =' | sed -E 's/version = "//;s/"//')
+
+CURRENT_VERSION=""
+if [ -f "$OUTPUT_FILE" ]; then
+  CURRENT_VERSION="$(grep 'version =' "$OUTPUT_FILE" | sed -E 's/version = "//;s/"//')"
+fi
+
+if [ "$CURRENT_VERSION" == "$NEW_VERSION" ]; then
+  echo "No update needed, $CURRENT_VERSION is already latest"
+  exit 0
+fi
+
+TEMP_FILE="$OUTPUT_FILE.tmp"
+cat >"$TEMP_FILE" <<EOF
+# auto-generated file -- DO NOT EDIT!
+{ fetchLibrustyV8 }:
+
+fetchLibrustyV8 {
+  version = "$NEW_VERSION";
+  shas = {
+    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz)";
+    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz)";
+    riscv64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_riscv64gc-unknown-linux-gnu.a.gz)";
+    aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-apple-darwin.a.gz)";
+  };
+}
+EOF
+
+mv "$TEMP_FILE" "$OUTPUT_FILE"
+
+OUTPUT_FILE="$PACKAGE_DIR/librusty_v8_src_binding.nix"
+TEMP_FILE="$OUTPUT_FILE.tmp"
+cat >"$TEMP_FILE" <<EOF
+# auto-generated file -- DO NOT EDIT!
+{ fetchLibrustyV8SrcBinding }:
+
+fetchLibrustyV8SrcBinding {
+  version = "$NEW_VERSION";
+  shas = {
+    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_x86_64-unknown-linux-gnu.rs)";
+    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_aarch64-unknown-linux-gnu.rs)";
+    riscv64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_riscv64gc-unknown-linux-gnu.rs)";
+    aarch64-darwin = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/src_binding_release_aarch64-apple-darwin.rs)";
+  };
+}
+EOF
+
+mv "$TEMP_FILE" "$OUTPUT_FILE"
+
+echo "librusty_v8: UPDATE DONE"
