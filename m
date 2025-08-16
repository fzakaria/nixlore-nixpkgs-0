From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splash-cli: init at 0.9.5
Date: Sat, 16 Aug 2025 10:15:50 +0000
Message-ID: <434192.patch.45195d326c51@nixpkgs.nixlore.dev>
In-Reply-To: <434192@nixpkgs.nixlore.dev>
References: <434192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434192/commits/45195d326c51b8250c9e9ea5444a6c02f618e45c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/splash-cli/package.nix | 55 ++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/sp/splash-cli/package.nix

diff --git a/pkgs/by-name/sp/splash-cli/package.nix b/pkgs/by-name/sp/splash-cli/package.nix
new file mode 100644
index 000000000000..c626ce1d89fd
--- /dev/null
+++ b/pkgs/by-name/sp/splash-cli/package.nix
@@ -0,0 +1,55 @@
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
+  pname = "splash-cli";
+  version = "0.9.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "joshi4";
+    repo = "splash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hjtKZRDn1gZhqi1f7xgvcv9BD75dZ0ir1yyMuN6CyB0=";
+  };
+
+  vendorHash = "sha256-hLtRNl8H0GXK7IxvyWpFxiqdG03CY4BGUHsl+r9Y6R0=";
+
+  ldflags = [
+    "-s"
+    "-X=github.com/joshi4/splash/cmd.version=${finalAttrs.version}"
+    # Disable the built-in self-updater and its on-exit GitHub check
+    "-X=github.com/joshi4/splash/cmd.externalUpdate=nix"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd splash \
+      --bash <($out/bin/splash completion bash) \
+      --fish <($out/bin/splash completion fish) \
+      --zsh <($out/bin/splash completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Add color to your logs";
+    homepage = "https://github.com/joshi4/splash";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "splash";
+  };
+})
