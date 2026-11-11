From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-cli: init at 2.0.0
Date: Wed, 11 Nov 2026 23:17:41 +0000
Message-ID: <586962.patch.87ac0e7e4d98@nixpkgs.nixlore.dev>
In-Reply-To: <586962@nixpkgs.nixlore.dev>
References: <586962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586962/commits/87ac0e7e4d9828b7e786283fffcb27797850cf2c
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/gitea-cli/package.nix | 79 +++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/gi/gitea-cli/package.nix

diff --git a/pkgs/by-name/gi/gitea-cli/package.nix b/pkgs/by-name/gi/gitea-cli/package.nix
new file mode 100644
index 000000000000..13f0af5e7c14
--- /dev/null
+++ b/pkgs/by-name/gi/gitea-cli/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  gitMinimal,
+  installShellFiles,
+  nix-update-script,
+  stdenv,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gitea-cli";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitea {
+    domain = "gitea.com";
+    owner = "gitea";
+    repo = "cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-htPrx0siz8G6Gt0wkoa9ACDSs+lQVWV731uzZtU43sw=";
+  };
+
+  vendorHash = "sha256-FqgHOt/gLPxE+A31sIqJKwNsiXpfmi/IPP+JHFG0/HY=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-X gitea.dev/cli/internal/version.Version=${finalAttrs.version}"
+    "-X gitea.dev/cli/internal/version.Tags=nixpkgs"
+  ];
+
+  excludedPackages = [
+    # skip internal docs generation tool
+    "tools/cli-docs"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
+
+  checkFlags = [
+    # doesn't like custom version ldflag
+    "-skip=^TestDetectInstallation$"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd gt \
+      --bash <($out/bin/gt completion bash) \
+      --fish <($out/bin/gt completion fish) \
+      --powershell <($out/bin/gt completion powershell) \
+      --zsh <($out/bin/gt completion zsh)
+
+    installManPage --name gt.1 <($out/bin/gt man)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Gitea official CLI client";
+    homepage = "https://gitea.com/gitea/cli";
+    changelog = "https://gitea.com/gitea/cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      josh
+      techknowlogick
+    ];
+    mainProgram = "gt";
+  };
+})
