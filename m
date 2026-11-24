From: "thde" <thde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nctl: init at 1.23.0
Date: Tue, 24 Nov 2026 23:50:47 +0000
Message-ID: <592743.patch.c1e7c467ae58@nixpkgs.nixlore.dev>
In-Reply-To: <592743@nixpkgs.nixlore.dev>
References: <592743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592743/commits/c1e7c467ae5856bd2a9de3ef2b4379f0e43ba972
X-GitHub-Login: thde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nctl/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/nc/nctl/package.nix

diff --git a/pkgs/by-name/nc/nctl/package.nix b/pkgs/by-name/nc/nctl/package.nix
new file mode 100644
index 000000000000..1badfbd8a1fb
--- /dev/null
+++ b/pkgs/by-name/nc/nctl/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nctl";
+  version = "1.23.0";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "ninech";
+    repo = "nctl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-THpS7EkNrU1kkWegAFWqMglaPDUJuPrstYQBWvu42kI=";
+  };
+
+  vendorHash = "sha256-UkgcsdvddBxer3rDaT3x0wjD7L5hF9ZkyhLI9quhjEs=";
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd nctl \
+      --bash completions/nctl.bash \
+      --zsh completions/nctl.zsh \
+      --fish completions/nctl.fish
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI to interact with Nine API resources";
+    homepage = "https://github.com/ninech/nctl";
+    changelog = "https://github.com/ninech/nctl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "nctl";
+    maintainers = with lib.maintainers; [ thde ];
+  };
+})
