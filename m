From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bevy_cli: init at 0.1.0-alpha.2
Date: Sun, 28 Dec 2025 13:48:02 +0000
Message-ID: <474806.patch.6f4e057af38f@nixpkgs.nixlore.dev>
In-Reply-To: <474806@nixpkgs.nixlore.dev>
References: <474806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474806/commits/6f4e057af38f61c391866ad4ca3c7dd8e71a9327
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bevy_cli/package.nix | 80 ++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/be/bevy_cli/package.nix

diff --git a/pkgs/by-name/be/bevy_cli/package.nix b/pkgs/by-name/be/bevy_cli/package.nix
new file mode 100644
index 000000000000..bba2b0ea8969
--- /dev/null
+++ b/pkgs/by-name/be/bevy_cli/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+  pkg-config,
+  openssl,
+  cargo-generate,
+  binaryen,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bevy_cli";
+  version = "0.1.0-alpha.2";
+
+  src = fetchFromGitHub {
+    owner = "TheBevyFlock";
+    repo = "bevy_cli";
+    tag = "cli-v${finalAttrs.version}";
+    hash = "sha256-FGUmUPWgrAKTijKBiFqh6AfFPHONWCd80SzF/t1g4go=";
+  };
+
+  cargoHash = "sha256-rOaJzU48/C4hqygQFYKPiYXKzxBa+SrGNpOZVYCEGOE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    installShellFiles
+  ];
+
+  buildInputs = [ openssl ];
+
+  checkFlags = [
+    # This unit tests rely on specific environment
+    "--skip=config::tests::merge_rustflags::merge_empty_native_cli_config"
+    "--skip=config::tests::merge_rustflags::merge_native_cli_config"
+
+    # Integration tests require access to dependencies
+    "--skip=should_build_native_dev"
+    "--skip=should_build_native_release"
+    "--skip=should_build_web_dev"
+    "--skip=should_build_web_release"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/bevy --suffix PATH : ${
+      lib.makeBinPath [
+        cargo-generate
+        binaryen
+      ]
+    }
+  ''
+  + (lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd bevy \
+      --bash <($out/bin/bevy completions bash) \
+      --fish <($out/bin/bevy completions fish) \
+      --zsh <($out/bin/bevy completions zsh)
+  '');
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Bevy CLI tool and linter";
+    mainProgram = "bevy";
+    homepage = "https://thebevyflock.github.io/bevy_cli/";
+    changelog = "https://github.com/TheBevyFlock/bevy_cli/releases/tag/cli-v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
+  };
+})
