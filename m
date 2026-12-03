From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mihomosh: init at 2.3.2
Date: Thu, 03 Dec 2026 04:31:06 +0000
Message-ID: <596909.patch.a12661b42edd@nixpkgs.nixlore.dev>
In-Reply-To: <596909@nixpkgs.nixlore.dev>
References: <596909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596909/commits/a12661b42edd7c06bf567e0ba4aff324a3d082ab
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/mi/mihomosh/package.nix | 56 ++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/mi/mihomosh/package.nix

diff --git a/pkgs/by-name/mi/mihomosh/package.nix b/pkgs/by-name/mi/mihomosh/package.nix
new file mode 100644
index 000000000000..15106ff728ad
--- /dev/null
+++ b/pkgs/by-name/mi/mihomosh/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  aws-lc,
+  installShellFiles,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mihomosh";
+  version = "2.3.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SamuNatsu";
+    repo = "mihomosh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wjZILa3wGM/pmIS9wGNSdxOvZrOh0rEhRNJcg4oVpTw=";
+  };
+
+  cargoHash = "sha256-HxF7dpvYwNmsWO1UQDQ9kHnMAbCa09Zh2qC4BujOiBQ=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ aws-lc ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd mihomosh \
+      --bash <($out/bin/mihomosh shell-completion bash) \
+      --fish <($out/bin/mihomosh shell-completion fish) \
+      --zsh <($out/bin/mihomosh shell-completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI toolkit for Mihomo";
+    homepage = "https://github.com/SamuNatsu/mihomosh";
+    changelog = "https://github.com/SamuNatsu/mihomosh/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ NikoPit ];
+    mainProgram = "mihomosh";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
