From: "Antonio Camargo" <antoniop.camargo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tytanic: init at 0.4.1
Date: Mon, 14 Sep 2026 04:29:57 +0000
Message-ID: <563088.patch.d421ceebb0ad@nixpkgs.nixlore.dev>
In-Reply-To: <563088@nixpkgs.nixlore.dev>
References: <563088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563088/commits/d421ceebb0ad7e860bb56a8acaf99c8bd82ec469
X-GitHub-Login: apcamargo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tytanic is a test runner for Typst projects. Packaging based on the
Homebrew formula and conda-forge recipe, using
rustPlatform.buildRustPackage.

Ships shell completions for bash/fish/zsh (via `tt util completion`)
and man pages (via `tt util manpage`).

https://typst-community.github.io/tytanic/
https://github.com/typst-community/tytanic
---
 pkgs/by-name/ty/tytanic/package.nix | 78 +++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ty/tytanic/package.nix

diff --git a/pkgs/by-name/ty/tytanic/package.nix b/pkgs/by-name/ty/tytanic/package.nix
new file mode 100644
index 000000000000..f85169fe081c
--- /dev/null
+++ b/pkgs/by-name/ty/tytanic/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tytanic";
+  version = "0.4.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "typst-community";
+    repo = "tytanic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NtJrsrMwMyKQBbwjq03OaIrhfqbM+qO9C5jVCAWGmCQ=";
+  };
+
+  cargoHash = "sha256-gqIsrQLwOcs+FTVhu8lgQfISiGQVVCnmMHJTCgD9fh0=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  env = {
+    OPENSSL_NO_VENDOR = true;
+  };
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # Man pages: `tt util manpage [DIR]` writes tytanic*.1 files (cf. Homebrew `system bin/"tt", "util", "manpage", man1`)
+    mkdir -p ./man
+    $out/bin/tt util manpage ./man
+    installManPage ./man/*.1
+
+    # Shell completions: `tt util completion <shell>` supports bash/fish/zsh (+ elvish/powershell,
+    # but installShellCompletion only supports --bash/--fish/--zsh, so only those are installed)
+    installShellCompletion --cmd tt \
+      --bash <($out/bin/tt util completion bash) \
+      --fish <($out/bin/tt util completion fish) \
+      --zsh <($out/bin/tt util completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Test runner for Typst projects";
+    longDescription = ''
+      Tytanic is a test runner for Typst projects. It helps you worry less about
+      regressions and speeds up your development.
+    '';
+    homepage = "https://typst-community.github.io/tytanic/";
+    changelog = "https://github.com/typst-community/tytanic/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/typst-community/tytanic/releases";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "tt";
+    maintainers = with lib.maintainers; [ apcamargo ];
+  };
+})
