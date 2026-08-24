From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes-tui: init at 0.6.0
Date: Mon, 24 Aug 2026 17:53:01 +0000
Message-ID: <556139.patch.37eb2fe1279d@nixpkgs.nixlore.dev>
In-Reply-To: <556139@nixpkgs.nixlore.dev>
References: <556139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556139/commits/37eb2fe1279da8b508d7c97be6ab0158b7a2324a
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Patrizio Bekerle <patrizio@bekerle.com>
---
 pkgs/by-name/qo/qownnotes-tui/package.nix | 51 +++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/qo/qownnotes-tui/package.nix

diff --git a/pkgs/by-name/qo/qownnotes-tui/package.nix b/pkgs/by-name/qo/qownnotes-tui/package.nix
new file mode 100644
index 000000000000..e976ec041131
--- /dev/null
+++ b/pkgs/by-name/qo/qownnotes-tui/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "qownnotes-tui";
+  version = "0.6.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "qownnotes";
+    repo = "qownnotes-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TqqqXpUYWIkcQVMHxapCveASmMHYjCHchmYUEDZg7qY=";
+  };
+
+  cargoHash = "sha256-fjSHZ2Xg1uv5Nl1oBBTE+5YsD749ITHUZG8grqrnNDU=";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd qownnotes-tui \
+      --bash <($out/bin/qownnotes-tui --generate-completion bash) \
+      --fish <($out/bin/qownnotes-tui --generate-completion fish) \
+      --zsh <($out/bin/qownnotes-tui --generate-completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keyboard-first terminal browser for QOwnNotes-compatible note folders";
+    homepage = "https://github.com/qownnotes/qownnotes-tui";
+    changelog = "https://github.com/qownnotes/qownnotes-tui/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ pbek ];
+    mainProgram = "qownnotes-tui";
+    platforms = lib.platforms.unix;
+  };
+})
