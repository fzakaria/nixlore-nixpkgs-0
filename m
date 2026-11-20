From: "adamwett" <adamwettreich@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wtx: init at 1.0.1
Date: Fri, 20 Nov 2026 16:52:15 +0000
Message-ID: <590915.patch.03c426f7cdbb@nixpkgs.nixlore.dev>
In-Reply-To: <590915@nixpkgs.nixlore.dev>
References: <590915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590915/commits/03c426f7cdbbab63eb9f9b2b33ab3cd3ab7d724a
X-GitHub-Login: adamwett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (Claude Code) with anthropic/claude-opus-5-5
---
 pkgs/by-name/wt/wtx/package.nix | 61 +++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/wt/wtx/package.nix

diff --git a/pkgs/by-name/wt/wtx/package.nix b/pkgs/by-name/wt/wtx/package.nix
new file mode 100644
index 000000000000..2627eb648670
--- /dev/null
+++ b/pkgs/by-name/wt/wtx/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "wtx";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "bkildow";
+    repo = "wtx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/MwKxKptFbwp3Kjsj0r+NQn5+SpCaz7NMH79BW9yCg8=";
+  };
+
+  vendorHash = "sha256-ZlZmC2FwPv7RFUIUpyMA80iHNrOIbAMDpVObXJ2VSuY=";
+
+  __structuredAttrs = true;
+
+  # e2e runs generated `#!/usr/bin/env bash` scripts and needs bash's `complete` builtin;
+  # the sandbox has neither /usr/bin/env nor interactive bash
+  excludedPackages = [ "e2e" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/bkildow/wtx/cmd.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [ git ];
+
+  # Executes a generated `#!/usr/bin/env bash` script; the Linux sandbox has no /usr/bin/env
+  checkFlags = [ "-skip=^TestWriteStarterScripts$" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd wtx \
+      --bash <($out/bin/wtx completion bash) \
+      --fish <($out/bin/wtx completion fish) \
+      --zsh <($out/bin/wtx completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Git worktree manager CLI";
+    homepage = "https://github.com/bkildow/wtx";
+    changelog = "https://github.com/bkildow/wtx/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ adamwett ];
+    mainProgram = "wtx";
+  };
+})
