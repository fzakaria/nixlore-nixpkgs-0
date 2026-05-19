From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyt: init at 0.0.7
Date: Tue, 19 May 2026 09:58:38 +0000
Message-ID: <521890.patch.ba616b59f2d3@nixpkgs.nixlore.dev>
In-Reply-To: <521890@nixpkgs.nixlore.dev>
References: <521890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521890/commits/ba616b59f2d3cc8b81f143c7298b0a8f5b42c08a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyt/package.nix | 55 ++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/pr/proxyt/package.nix

diff --git a/pkgs/by-name/pr/proxyt/package.nix b/pkgs/by-name/pr/proxyt/package.nix
new file mode 100644
index 000000000000..37962bc86288
--- /dev/null
+++ b/pkgs/by-name/pr/proxyt/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "proxyt";
+  version = "0.0.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jaxxstorm";
+    repo = "proxyt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6+MgmhacH0oZY9ksZdBpv/tH4su8EBtHOiBIbR3ZXxo=";
+  };
+
+  vendorHash = "sha256-eAOU4DRnvfHdIc3cXMCAHbw7AZJWkEk/u3ae+K43CVc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/jaxxstorm/proxyt/cmd.Version=${finalAttrs.version}"
+  ];
+
+  env = {
+    CGO_ENABLED = "0";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd proxyt \
+      --bash <($out/bin/proxyt completion bash) \
+      --fish <($out/bin/proxyt completion fish) \
+      --zsh <($out/bin/proxyt completion zsh)
+  '';
+
+  meta = {
+    changelog = "https://github.com/jaxxstorm/proxyt/releases/${finalAttrs.version}";
+    description = "Simple proxy for the Tailscale control plane";
+    homepage = "https://github.com/jaxxstorm/proxyt";
+    license = lib.licenses.mit;
+    mainProgram = "proxyt";
+    maintainers = with lib.maintainers; [ marie ];
+  };
+})
