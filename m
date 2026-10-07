From: "Andreas Grub" <agrub@meshcloud.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshstack-cli: init at 0.10.0
Date: Wed, 07 Oct 2026 14:07:56 +0000
Message-ID: <571333.patch.54dad6a4a789@nixpkgs.nixlore.dev>
In-Reply-To: <571333@nixpkgs.nixlore.dev>
References: <571333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571333/commits/54dad6a4a78978436c3aca2243b659d69a9e9a27
X-GitHub-Login: grubmeshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Assisted-by: Claude Code (Claude Fable 5.2, claude-fable-5-2)
---
 pkgs/by-name/me/meshstack-cli/package.nix | 59 +++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/me/meshstack-cli/package.nix

diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
new file mode 100644
index 000000000000..5b129b8483c6
--- /dev/null
+++ b/pkgs/by-name/me/meshstack-cli/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "meshstack-cli";
+  version = "0.10.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "meshcloud";
+    repo = "meshstack-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KB1cpph68gf+KbhmOCQgkF0E7vxCBZMbYUCbpru5vms=";
+  };
+
+  vendorHash = "sha256-BWGrfEfxYXvXbwiKBWGuvOkuNn+dSxvPGKKAQtw89JM=";
+
+  # docs/demo is a fake meshStack for the demo recording, not part of the CLI.
+  excludedPackages = [ "docs/demo" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/meshcloud/meshstack-cli/cmd/internal.Version=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd meshstack \
+      --bash <($out/bin/meshstack completion bash) \
+      --fish <($out/bin/meshstack completion fish) \
+      --zsh <($out/bin/meshstack completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line interface for meshStack";
+    homepage = "https://github.com/meshcloud/meshstack-cli";
+    changelog = "https://github.com/meshcloud/meshstack-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      grubmeshi
+    ];
+    mainProgram = "meshstack";
+  };
+})
