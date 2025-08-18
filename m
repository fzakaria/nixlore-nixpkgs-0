From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-ego: init at 0.2.4
Date: Mon, 18 Aug 2025 03:00:33 +0000
Message-ID: <434623.patch.3378e2165e5f@nixpkgs.nixlore.dev>
In-Reply-To: <434623@nixpkgs.nixlore.dev>
References: <434623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434623/commits/3378e2165e5fb7b38a2aae6c393090e4e4516b6c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-ego/package.nix | 58 +++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-ego/package.nix

diff --git a/pkgs/by-name/gi/git-ego/package.nix b/pkgs/by-name/gi/git-ego/package.nix
new file mode 100644
index 000000000000..cdcb035d7f9a
--- /dev/null
+++ b/pkgs/by-name/gi/git-ego/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  gitMinimal,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "git-ego";
+  version = "0.2.4";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bgreenwell";
+    repo = "git-ego";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6TWDvil4VhP5/vHFNWBUMLYkJL/wAZEIJXKz2u884n0=";
+  };
+
+  vendorHash = "sha256-95hogC0JlrnUJBvoV4Ac4F5XmOqsQh2AQ0rZGcC/4oY=";
+
+  ldflags = [ "-s" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [ gitMinimal ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd git-ego \
+      --bash <($out/bin/git-ego completion bash) \
+      --fish <($out/bin/git-ego completion fish) \
+      --zsh <($out/bin/git-ego completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Git identity manager and automatic profile switcher";
+    longDescription = ''
+      Your Git identity manager and automatic profile switcher.
+      Seamlessly manage user profiles, SSH keys, and tokens across
+      different repositories.
+    '';
+    homepage = "https://github.com/bgreenwell/git-ego";
+    changelog = "https://github.com/bgreenwell/git-ego/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "git-ego";
+  };
+})
