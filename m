From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protolens: init at 0.3.4
Date: Sun, 11 Oct 2026 18:16:18 +0000
Message-ID: <572911.patch.39eafac82ed4@nixpkgs.nixlore.dev>
In-Reply-To: <572911@nixpkgs.nixlore.dev>
References: <572911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572911/commits/39eafac82ed45d849267e34abf4d0922f2e43a19
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pr/protolens/package.nix | 74 +++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/pr/protolens/package.nix

diff --git a/pkgs/by-name/pr/protolens/package.nix b/pkgs/by-name/pr/protolens/package.nix
new file mode 100644
index 000000000000..28dc204e0dfd
--- /dev/null
+++ b/pkgs/by-name/pr/protolens/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+
+  # passthru
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "protolens";
+  version = "0.3.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "douzebis";
+    repo = "prototools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kM86xUE4yVaDTROjwwXAWh9J4lPVBTAbUfv1lHy+e+k=";
+  };
+
+  cargoHash = "sha256-XVwjHZGEEm5uCuXX9MPGuKmUg2zf5AdubQR0hz5fxwM=";
+
+  # The crate is prototext-lens on crates.io; its program, protolens.
+  cargoBuildFlags = [
+    "-p"
+    "prototext-lens"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "prototext-lens"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd protolens \
+      --bash <(PROTOLENS_COMPLETE=bash $out/bin/protolens) \
+      --zsh <(PROTOLENS_COMPLETE=zsh $out/bin/protolens) \
+      --fish <(PROTOLENS_COMPLETE=fish $out/bin/protolens)
+    PROTOLENS_GEN_MAN=$out/share/man/man1 $out/bin/protolens
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # Only v-prefixed release tags
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Terminal viewer to decode, navigate and extract binary protobuf messages";
+    longDescription = ''
+      protolens shows a binary protobuf message as a tree, decoded with or
+      without its schema, and lets you navigate it, inspect each field's
+      bytes, and extract them. Given a set of schemas, it infers the
+      message's type: it ranks every candidate type by how well it fits the
+      bytes, and decodes with the best.
+    '';
+    homepage = "https://github.com/douzebis/prototools";
+    changelog = "https://github.com/douzebis/prototools/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+    mainProgram = "protolens";
+    platforms = lib.platforms.unix;
+  };
+})
