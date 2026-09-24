From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grut: init at 0.10.0
Date: Thu, 24 Sep 2026 11:42:53 +0000
Message-ID: <566488.patch.1cb32f6416e0@nixpkgs.nixlore.dev>
In-Reply-To: <566488@nixpkgs.nixlore.dev>
References: <566488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566488/commits/1cb32f6416e0e411c31bbcbff85862b0ee6ac0e1
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jongio/grut

Assisted-by: nix-init
---
 pkgs/by-name/gr/grut/package.nix | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/gr/grut/package.nix

diff --git a/pkgs/by-name/gr/grut/package.nix b/pkgs/by-name/gr/grut/package.nix
new file mode 100644
index 000000000000..4c596363bb2b
--- /dev/null
+++ b/pkgs/by-name/gr/grut/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+  git,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "grut";
+  version = "0.10.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jongio";
+    repo = "grut";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-se8O+XPEgVDiYAiTVIXvAcqA5nGrkfLQ/ngsr0ks9/Q=";
+  };
+
+  vendorHash = "sha256-XeqjaNSDm8uo33eA+KC9EyI+uICKRnzIbRM7xT/XxAM=";
+
+  excludedPackages = [
+    "cmd/contrib-notes"
+    "internal/keybindings/cmd/genmd"
+  ];
+
+  ldflags = [
+    "-s"
+    "-X=github.com/jongio/grut/internal/config.AppVersion=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    git
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd grut \
+      --bash <($out/bin/grut completion bash) \
+      --fish <($out/bin/grut completion fish) \
+      --zsh <($out/bin/grut completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal file explorer with full Git and GitHub integration, AI chat, and reactive panels that stay in sync as you navigate";
+    homepage = "https://jongio.github.io/grut/";
+    downloadPage = "https://github.com/jongio/grut";
+    changelog = "https://github.com/jongio/grut/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "grut";
+  };
+})
