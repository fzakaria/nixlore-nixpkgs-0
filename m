From: "Benjamin Tan" <benjamin@dev.ofcr.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-pkgs: init at 0.11.0
Date: Thu, 08 Jan 2026 23:24:09 +0000
Message-ID: <478226.patch.49c94e4ae86c@nixpkgs.nixlore.dev>
In-Reply-To: <478226@nixpkgs.nixlore.dev>
References: <478226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478226/commits/49c94e4ae86cb793d98dd3ae6e3462338674d31a
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-pkgs [0] is a git subcommand for analyzing package/dependency usage
in git repositories over time.

[0]: https://github.com/git-pkgs/git-pkgs
---
 pkgs/by-name/gi/git-pkgs/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-pkgs/package.nix

diff --git a/pkgs/by-name/gi/git-pkgs/package.nix b/pkgs/by-name/gi/git-pkgs/package.nix
new file mode 100644
index 000000000000..5b67fe053d4c
--- /dev/null
+++ b/pkgs/by-name/gi/git-pkgs/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+}:
+buildGoModule rec {
+  pname = "git-pkgs";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "git-pkgs";
+    repo = "git-pkgs";
+    tag = "v${version}";
+    hash = "sha256-XjW3qwybTmzW2CNgu1Edgs5ZZ9xl3+uS4sT8VWD3jyQ=";
+  };
+
+  vendorHash = "sha256-/LJwq17f7SAjSV2ZcLrdaKZYf9RVJ9wtYqEsW0ubT1Q=";
+
+  subPackages = [ "." ];
+
+  ldflags = [
+    "-X github.com/git-pkgs/git-pkgs/cmd.version=${version}"
+  ];
+
+  # Tries to access the internet.
+  doCheck = false;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postBuild = ''
+    go run scripts/generate-man.go
+    installManPage man/*.1
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd git-pkgs \
+      --bash <($out/bin/git-pkgs completion bash) \
+      --fish <($out/bin/git-pkgs completion fish) \
+      --zsh <($out/bin/git-pkgs completion zsh)
+  '';
+
+  meta = {
+    homepage = "https://github.com/git-pkgs/git-pkgs";
+    description = "Git subcommand for analyzing package/dependency usage in git repositories over time";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bnjmnt4n ];
+    platforms = lib.platforms.unix;
+    mainProgram = "git-pkgs";
+  };
+}
