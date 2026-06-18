From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lore: init at 0.8.4
Date: Thu, 18 Jun 2026 01:25:02 +0000
Message-ID: <532842.patch.2234ccebe759@nixpkgs.nixlore.dev>
In-Reply-To: <532842@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842/commits/2234ccebe759785b5d2906db151cc1b6e8b40192
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lore/package.nix | 90 ++++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/lo/lore/package.nix

diff --git a/pkgs/by-name/lo/lore/package.nix b/pkgs/by-name/lo/lore/package.nix
new file mode 100644
index 000000000000..fad8f66a07f2
--- /dev/null
+++ b/pkgs/by-name/lo/lore/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "lore";
+  version = "0.8.4";
+
+  outputs = [
+    "out"
+    "lib"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "EpicGames";
+    repo = "lore";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RxeRjSfi0Waz7Sm4Ifu4eBhfnez/qAvgs+bP1BTYAS0=";
+  };
+
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-kPow7EzpNXTUgkZW0guXgVcTxE645uPc0U9EEsrsFM8=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    installShellFiles
+  ];
+
+  cargoBuildFlags = [
+    "--package=lore-client"
+    "--package=lore-server"
+    "--package=lore"
+  ];
+
+  env = {
+    # This is a workaround; otherwise, these two --cfg flags get lost due to
+    # cargoSetupHook's rustflags logic.
+    RUSTFLAGS = "--cfg tokio_unstable --cfg uuid_unstable -Cforce-frame-pointers=yes";
+    VERGEN_IDEMPOTENT = "true";
+  };
+
+  # TODO: The tests seem to require some external setup to work.
+  doCheck = false;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash zsh fish; do
+      "$out/bin/lore" completions "$shell" > "lore.$shell"
+    done
+
+    installShellCompletion --cmd lore \
+      --bash lore.bash \
+      --zsh lore.zsh \
+      --fish lore.fish
+
+    mkdir -p "$lib"
+    mv "$out/lib" "$lib/lib"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Next-generation open source version control system";
+    longDescription = ''
+      Lore is a centralized, content-addressed version control system created
+      by Epic Games, optimized for projects that combine code with large
+      binary assets, including games and entertainment.
+    '';
+    homepage = "https://lore.org/";
+    changelog = "https://github.com/EpicGames/lore/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    maintainers = [
+      lib.maintainers.jchw
+      lib.maintainers.griffi-gh
+    ];
+    mainProgram = "lore";
+    platforms = lib.platforms.unix;
+  };
+})
