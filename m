From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dingtalk-workspace-cli: init at 1.0.64
Date: Fri, 28 Aug 2026 01:53:09 +0000
Message-ID: <557219.patch.c8cc44240e06@nixpkgs.nixlore.dev>
In-Reply-To: <557219@nixpkgs.nixlore.dev>
References: <557219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557219/commits/c8cc44240e0669f4261bd4959dc105a6c8e6d17f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../di/dingtalk-workspace-cli/package.nix     | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/di/dingtalk-workspace-cli/package.nix

diff --git a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
new file mode 100644
index 000000000000..7d56a75c2194
--- /dev/null
+++ b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dingtalk-workspace-cli";
+  version = "1.0.64";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DingTalk-Real-AI";
+    repo = "dingtalk-workspace-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5HcfLV8Msw8PvVUNtlnjLbXnnDIzOk52sGNg9hP7Elo=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-1zE2scTJ11veAaH/O8ZF0ETA2UE4lhegEkSt3p9ix+8=";
+
+  subPackages = [ "cmd" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-X github.com/DingTalk-Real-AI/dingtalk-workspace-cli/internal/app.version=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    mv "$out/bin/cmd" "$out/bin/dws"
+
+    installShellCompletion --cmd dws \
+      --bash <("$out/bin/dws" completion bash) \
+      --zsh <("$out/bin/dws" completion zsh) \
+      --fish <("$out/bin/dws" completion fish)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "DingTalk Workspace command-line client";
+    homepage = "https://github.com/DingTalk-Real-AI/dingtalk-workspace-cli";
+    # Although upstream declares Apache-2.0, the binary embeds a provider-licensed
+    # runtime payload and statically links the prebuilt libsafechat.a.
+    license = lib.licenses.unfreeRedistributable;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ aaronjheng ];
+    mainProgram = "dws";
+  };
+})
