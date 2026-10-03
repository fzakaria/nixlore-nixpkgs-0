From: "Aidan Denlinger" <47428697+aidandenlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghtkn: init at 0.4.1
Date: Sat, 03 Oct 2026 19:26:38 +0000
Message-ID: <569935.patch.7dce9aa13f1f@nixpkgs.nixlore.dev>
In-Reply-To: <569935@nixpkgs.nixlore.dev>
References: <569935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569935/commits/7dce9aa13f1f7fb4f9df5efb7ac8c0b4bd807ce2
X-GitHub-Login: aidandenlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghtkn/package.nix | 64 +++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghtkn/package.nix

diff --git a/pkgs/by-name/gh/ghtkn/package.nix b/pkgs/by-name/gh/ghtkn/package.nix
new file mode 100644
index 000000000000..afff767654a6
--- /dev/null
+++ b/pkgs/by-name/gh/ghtkn/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "ghtkn";
+  version = "0.4.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "suzuki-shunsuke";
+    repo = "ghtkn";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EtILxa6d6kmsd/6DykGqfokc3rrsXzf7ciettCkgo5E=";
+  };
+
+  vendorHash = "sha256-oA9US4CoGZrkhyVCiDooV5PkTV9akDUtcSqguc+4sEk=";
+
+  ldflags = [ "-X=main.version=${finalAttrs.version}" ];
+
+  subPackages = [ "cmd/ghtkn" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ghtkn \
+      --bash <($out/bin/ghtkn completion bash) \
+      --fish <($out/bin/ghtkn completion fish) \
+      --zsh <($out/bin/ghtkn completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script {
+    # Ignore pre-release versions ending in a "-<digit>" suffix, ex "v0.3.4-0"
+    extraArgs = [
+      "--version-regex"
+      "^v(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Create short-lived GitHub App User Access Tokens for secure local development";
+    longDescription = ''
+      ghtkn issues short-lived GitHub App User Access Tokens via the OAuth
+      device flow and caches them in a backend (OS keyring, the ghtkn agent,
+      or a plain text file). Use it to authenticate the gh CLI, Git, and other
+      tools without long-lived Personal Access Tokens.
+    '';
+    homepage = "https://github.com/suzuki-shunsuke/ghtkn";
+    changelog = "https://github.com/suzuki-shunsuke/ghtkn/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aidandenlinger ];
+    mainProgram = "ghtkn";
+  };
+})
