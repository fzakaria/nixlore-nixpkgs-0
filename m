From: "ManUtopiK" <emmanuel.salomon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skillshare: init at 0.37.1
Date: Wed, 28 Oct 2026 20:07:33 +0000
Message-ID: <580216.patch.ff5f8b3742d4@nixpkgs.nixlore.dev>
In-Reply-To: <580216@nixpkgs.nixlore.dev>
References: <580216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580216/commits/ff5f8b3742d402c5414083eefab160aaf3896d31
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sk/skillshare/package.nix | 75 ++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/sk/skillshare/package.nix

diff --git a/pkgs/by-name/sk/skillshare/package.nix b/pkgs/by-name/sk/skillshare/package.nix
new file mode 100644
index 000000000000..5e327d9c19ae
--- /dev/null
+++ b/pkgs/by-name/sk/skillshare/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  versionCheckHook,
+  gitMinimal,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "skillshare";
+  version = "0.37.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "runkids";
+    repo = "skillshare";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bjpSZUqmmME9KItYhQHGpjwwtXQraU9bjk2pvaDXSwc=";
+  };
+
+  vendorHash = "sha256-5iibokVMQSfNcy2TlS2tQlGYFk4jZihpwOuvraKIw5w=";
+
+  subPackages = [ "cmd/skillshare" ];
+
+  # Same flags as upstream's .goreleaser.yaml. The web UI is not embedded:
+  # the binary downloads it to its cache on first `skillshare ui`.
+  env.CGO_ENABLED = 0;
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  # Several tests shell out to `git init` / `git commit` in a temp HOME.
+  nativeCheckInputs = [ gitMinimal ];
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    git config --global user.name nixbld
+    git config --global user.email nixbld@localhost
+  '';
+
+  # Installing, syncing, pushing and pulling skills all shell out to git.
+  postInstall = ''
+    wrapProgram $out/bin/skillshare \
+      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd skillshare \
+      --bash <($out/bin/skillshare completion bash) \
+      --fish <($out/bin/skillshare completion fish) \
+      --zsh <($out/bin/skillshare completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "Sync skills, agents, MCP servers and plugins across AI CLI tools from a single source";
+    homepage = "https://github.com/runkids/skillshare";
+    changelog = "https://github.com/runkids/skillshare/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ManUtopiK ];
+    mainProgram = "skillshare";
+    platforms = lib.platforms.unix;
+  };
+})
