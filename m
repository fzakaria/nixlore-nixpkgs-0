From: "ayush5harma" <47772616+ayush5harma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claude-code-rust: init at 0.16.1
Date: Thu, 22 Oct 2026 19:20:28 +0000
Message-ID: <577499.patch.4fc23cae52c6@nixpkgs.nixlore.dev>
In-Reply-To: <577499@nixpkgs.nixlore.dev>
References: <577499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577499/commits/4fc23cae52c6785ac76ecff9c5441a3728607751
X-GitHub-Login: ayush5harma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

claude-rs is a native Rust terminal interface for Claude Code. It talks
to Claude Code through a TypeScript bridge built on the Claude Agent SDK
and run on Bun; the wrapper points the SDK at nixpkgs' claude-code.

https://github.com/srothgan/claude-code-rust/releases/tag/v0.16.1

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/cl/claude-code-rust/package.nix | 121 +++++++++++++++++++
 1 file changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-code-rust/package.nix

diff --git a/pkgs/by-name/cl/claude-code-rust/package.nix b/pkgs/by-name/cl/claude-code-rust/package.nix
new file mode 100644
index 000000000000..64d1fba9c937
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code-rust/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  nodejs,
+  git,
+  bun,
+  claude-code,
+  installShellFiles,
+  makeBinaryWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "claude-code-rust";
+  version = "0.16.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "srothgan";
+    repo = "claude-code-rust";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/wTxbCGz+QXNsP4dJwZyMip2BQ2Y4EAyMWtRumx4Gas=";
+  };
+
+  cargoHash = "sha256-ktfjg9Ff0v4ymSkS0LlX8iJcJAOdmA0hCsIqpMPERFA=";
+
+  # The TUI talks to Claude Code through a TypeScript bridge (agent-sdk/)
+  # that runs on Bun and imports @anthropic-ai/claude-agent-sdk at runtime.
+  npmRoot = "agent-sdk";
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/agent-sdk";
+    hash = "sha256-Y/JrkMdtdZMc6aAFwVDz58U3sp35kGkyJN1FXIuPzmo=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  preBuild = ''
+    npm run build --prefix agent-sdk
+  '';
+
+  # tests/terminal_resize.rs points the binary at a fake bridge through
+  # CLAUDE_RS_AGENT_BRIDGE_RUNTIME, which only debug builds read; upstream CI
+  # runs `cargo test` in the debug profile as well. The fake bridge runs on
+  # the nodejs from nativeBuildInputs.
+  checkType = "debug";
+  nativeCheckInputs = [ git ];
+
+  # A release build finds its bridge script (agent-sdk/dist/bridge.js) and its
+  # JavaScript runtime (a file named claude-rs-bridge-bun) only by walking the
+  # ancestors of its canonicalised executable; the runtime override variable is
+  # honoured in debug builds only. So the real binary lives in libexec next to
+  # both, and $out/bin holds a wrapper.
+  postInstall = ''
+    app=$out/libexec/claude-code-rust
+    mkdir -p $app/agent-sdk
+    mv $out/bin/claude-rs $app/claude-rs
+
+    pushd agent-sdk
+    # The optional @anthropic-ai/claude-agent-sdk-<platform> packages carry a
+    # bundled native Claude Code; the wrapper points the SDK at nixpkgs'
+    # claude-code instead, so they are pruned along with the dev toolchain.
+    npm prune --omit=dev --omit=optional --no-save
+    # The bridge runs on Bun; these Node CLIs are never used, and their
+    # patched shebangs would pull nodejs into the closure.
+    rm -r node_modules/.bin node_modules/@anthropic-ai/sdk/bin node_modules/which/bin
+    cp -r dist node_modules package.json $app/agent-sdk/
+    popd
+    ln -s ${lib.getExe bun} $app/claude-rs-bridge-bun
+
+    # Update checks are disabled because the package is updated through Nix.
+    # claude-code is appended to PATH for the slash commands and usage view
+    # that call `claude` directly; a claude earlier on PATH still wins there.
+    makeBinaryWrapper $app/claude-rs $out/bin/claude-rs \
+      --set-default CLAUDE_CODE_EXECUTABLE ${lib.getExe claude-code} \
+      --set-default CLAUDE_RUST_NO_UPDATE_CHECK 1 \
+      --suffix PATH : ${lib.makeBinPath [ claude-code ]}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $app/claude-rs man man
+    installManPage man/*
+    installShellCompletion --cmd claude-rs \
+      --bash <($app/claude-rs completions bash) \
+      --fish <($app/claude-rs completions fish) \
+      --zsh <($app/claude-rs completions zsh)
+  '';
+
+  disallowedReferences = [ nodejs ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native Rust terminal interface for Claude Code";
+    homepage = "https://github.com/srothgan/claude-code-rust";
+    changelog = "https://github.com/srothgan/claude-code-rust/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ayush5harma ];
+    mainProgram = "claude-rs";
+    # Limited to the platforms claude-code is packaged for.
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+  };
+})
