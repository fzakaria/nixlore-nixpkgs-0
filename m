From: "Igor de Beijer" <hi@idebeijer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kubert: init at 0.8.2
Date: Sun, 29 Nov 2026 14:45:12 +0000
Message-ID: <595063.patch.547a8e59b07b@nixpkgs.nixlore.dev>
In-Reply-To: <595063@nixpkgs.nixlore.dev>
References: <595063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595063/commits/547a8e59b07bdfb6451e8d2321ee7e3ce611f5d1
X-GitHub-Login: idebeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Igor de Beijer <hi@idebeijer.com>
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ku/kubert/package.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubert/package.nix

diff --git a/pkgs/by-name/ku/kubert/package.nix b/pkgs/by-name/ku/kubert/package.nix
new file mode 100644
index 000000000000..072b7580b380
--- /dev/null
+++ b/pkgs/by-name/ku/kubert/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kubert";
+  version = "0.8.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "idebeijer";
+    repo = "kubert";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3FrHpAU5qRZWsnyHm4yD9p64MntQ6YfCQ1UfOnCiUlc=";
+  };
+
+  vendorHash = "sha256-SJneLIyrsxkgoCAwuX4LhfB73HUx/fy166TV8k8WTPE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/idebeijer/kubert/pkg/versions.Version=${finalAttrs.version}"
+    "-X github.com/idebeijer/kubert/pkg/versions.BuiltBy=nixpkgs"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd kubert \
+      --bash <($out/bin/kubert completion bash) \
+      --zsh <($out/bin/kubert completion zsh) \
+      --fish <($out/bin/kubert completion fish)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  meta = {
+    description = "Alternative to kubectx and kubens with context isolation, multi-cluster execution and more";
+    homepage = "https://github.com/idebeijer/kubert";
+    changelog = "https://github.com/idebeijer/kubert/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ idebeijer ];
+    mainProgram = "kubert";
+  };
+})
