From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uplift: init at 2.26.0
Date: Tue, 05 Aug 2025 07:01:02 +0000
Message-ID: <431097.patch.7161def4d57d@nixpkgs.nixlore.dev>
In-Reply-To: <431097@nixpkgs.nixlore.dev>
References: <431097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431097/commits/7161def4d57d819f47c5728782437ef26fa7cb56
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uplift/package.nix | 96 ++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/up/uplift/package.nix

diff --git a/pkgs/by-name/up/uplift/package.nix b/pkgs/by-name/up/uplift/package.nix
new file mode 100644
index 000000000000..32ce238a048b
--- /dev/null
+++ b/pkgs/by-name/up/uplift/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  gnupg,
+  installShellFiles,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "uplift";
+  version = "2.26.0";
+
+  src = fetchFromGitHub {
+    owner = "gembaadvantage";
+    repo = "uplift";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cXZAxsQWjzYgoRAEKflJFcVN0OabdPHuJonJ0KMEaXs=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-mjhNgy/QGHVdujmy94NQaoyvfrVmsIKZS3uWYK1XQr0=";
+
+  # Test scripts use a /bin/bash shebang, which is unavailable in the sandbox
+  postPatch = ''
+    substituteInPlace internal/task/hook/hook_{linux,darwin}_test.go \
+      --replace-fail "#!/bin/bash" "#!${stdenv.shell}"
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/gembaadvantage/uplift/internal/version.version=v${finalAttrs.version}"
+    "-X=github.com/gembaadvantage/uplift/internal/version.gitCommit=v${finalAttrs.version}"
+    "-X=github.com/gembaadvantage/uplift/internal/version.gitBranch=main"
+    "-X=github.com/gembaadvantage/uplift/internal/version.buildDate=1970-01-01T00:00:00Z"
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    gnupg
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    git config --global user.name nixbld
+    git config --global user.email nixbld@localhost
+  '';
+
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Darwin test uses BSD sed syntax, but the build environment provides GNU sed
+    "-skip=^TestExec_ShellCommands$"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd uplift \
+      --bash <($out/bin/uplift completion bash) \
+      --fish <($out/bin/uplift completion fish) \
+      --zsh <($out/bin/uplift completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Semantic versioning the easy way";
+    longDescription = ''
+      By harnessing the power of Conventional Commits, Uplift
+      simplifies the release management of your project through your
+      use of commit messages.
+
+      Built for Continuous Integration (CI), Uplift is incredibly
+      simple to use, and its modular design allows you to choose which
+      release cycle features you want to incorporate into your
+      workflow. It adheres to the Semantic Versioning specification
+      and plays nicely with other tools.
+    '';
+    homepage = "https://upliftci.dev";
+    changelog = "https://github.com/gembaadvantage/uplift/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/gembaadvantage/uplift";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "uplift";
+  };
+})
