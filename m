From: "Jakuzure" <shin@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sofka: init at 0.41.0
Date: Thu, 10 Sep 2026 11:18:12 +0000
Message-ID: <561890.patch.c7872fec8e30@nixpkgs.nixlore.dev>
In-Reply-To: <561890@nixpkgs.nixlore.dev>
References: <561890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561890/commits/c7872fec8e30a18d1bcd1e59d030a84186b26ee2
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sofka/package.nix | 63 +++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/so/sofka/package.nix

diff --git a/pkgs/by-name/so/sofka/package.nix b/pkgs/by-name/so/sofka/package.nix
new file mode 100644
index 000000000000..a3acb6fb8164
--- /dev/null
+++ b/pkgs/by-name/so/sofka/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  bashInteractive,
+  cacert,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sofka";
+  version = "0.41.0";
+
+  src = fetchFromGitHub {
+    owner = "nklmilojevic";
+    repo = "sofka";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8Ah9kFS+skdcZBrT7AM9vx5+KAXgWzwUG9j1gWervfM=";
+  };
+
+  cargoHash = "sha256-PH3IxlScOpSn/0lkY2RhGUONKV8YqzQO0avv0C1nVqk=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # The test suite builds rustls-backed HTTP clients, which need native root
+  # CA certificates, and exercises the generated bash completion script, which
+  # needs a bash with programmable completion.
+  nativeCheckInputs = [
+    bashInteractive
+    cacert
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
+      --bash <($out/bin/${finalAttrs.meta.mainProgram} completion bash) \
+      --fish <($out/bin/${finalAttrs.meta.mainProgram} completion fish) \
+      --zsh <($out/bin/${finalAttrs.meta.mainProgram} completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Kubernetes TUI, reimagined in Rust";
+    homepage = "https://github.com/nklmilojevic/sofka";
+    changelog = "https://github.com/nklmilojevic/sofka/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "sofka";
+    maintainers = with lib.maintainers; [ jakuzure ];
+    platforms = lib.platforms.unix;
+  };
+})
