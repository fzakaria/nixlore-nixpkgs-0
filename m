From: "robcohen" <robcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustledger: init at 0.25.0
Date: Mon, 07 Dec 2026 02:56:00 +0000
Message-ID: <598567.patch.1592532cc2a0@nixpkgs.nixlore.dev>
In-Reply-To: <598567@nixpkgs.nixlore.dev>
References: <598567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598567/commits/1592532cc2a0c85680968ee2c0988a67e0e7f12a
X-GitHub-Login: robcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ru/rustledger/package.nix | 83 ++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ru/rustledger/package.nix

diff --git a/pkgs/by-name/ru/rustledger/package.nix b/pkgs/by-name/ru/rustledger/package.nix
new file mode 100644
index 000000000000..dc154dc4fb0c
--- /dev/null
+++ b/pkgs/by-name/ru/rustledger/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  util-linux,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rustledger";
+  version = "0.25.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rustledger";
+    repo = "rustledger";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tZQr+S/bC5uwW2V6gx7OAkjysZuyMST2JzhcW6+05NI=";
+  };
+
+  cargoHash = "sha256-A1zHb/aoGzT3yx8qEi9/ajTi/q8jbCpk7SC0Mtf2KtU=";
+
+  # Same binaries as the upstream release archives: rledger, rledger-lsp and
+  # ag-rledger. Upstream builds rledger with --no-default-features, which
+  # leaves out the runtime-downloaded CPython-in-WASM plugin host.
+  cargoBuildFlags = [
+    "--package=rustledger"
+    "--package=rustledger-lsp"
+  ];
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "rustledger/ag-rledger" ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # The query REPL tests drive the shell through a pseudo-terminal with
+  # util-linux `script`; they are compiled for Linux only.
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ util-linux ];
+
+  # These tests plant a price cache under XDG_CACHE_HOME, which the `dirs`
+  # crate ignores on Darwin (~/Library/Caches), so they miss it and try the
+  # network instead.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "--skip=the_cached_path_deduplicates_on_the_declared_label_too"
+    "--skip=the_cached_path_labels_with_the_declared_quote_too"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  postInstall =
+    let
+      rledger =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/rledger"
+        else
+          lib.getExe buildPackages.rustledger;
+    in
+    ''
+      installShellCompletion --cmd rledger \
+        --bash <(${rledger} completions bash) \
+        --fish <(${rledger} completions fish) \
+        --zsh <(${rledger} completions zsh)
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pure Rust implementation of Beancount, the double-entry accounting language";
+    homepage = "https://github.com/rustledger/rustledger";
+    changelog = "https://github.com/rustledger/rustledger/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ robcohen ];
+    mainProgram = "rledger";
+  };
+})
