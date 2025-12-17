From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gh-nippou: init at 4.2.42
Date: Wed, 17 Dec 2025 20:00:12 +0000
Message-ID: <471785.patch.bd337f2afa23@nixpkgs.nixlore.dev>
In-Reply-To: <471785@nixpkgs.nixlore.dev>
References: <471785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471785/commits/bd337f2afa2356f8efb06ac0a8b43d9da1fa83e0
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

github-nippou is a CLI tool written in Go that generates daily
activity summaries from GitHub. It prints your GitHub activity
for issues and pull requests, making it useful for writing daily
work reports (nippou in Japanese means "daily report").

Features:
- Customisable output formatting via Gist configuration
- Support for date-range filtering
- Shell completion scripts
- Integration with Git global configuration

Homepage: https://github.com/masutaka/github-nippou
---
 pkgs/by-name/gh/gh-nippou/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-nippou/package.nix

diff --git a/pkgs/by-name/gh/gh-nippou/package.nix b/pkgs/by-name/gh/gh-nippou/package.nix
new file mode 100644
index 000000000000..fc7a2e6cebbb
--- /dev/null
+++ b/pkgs/by-name/gh/gh-nippou/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gh-nippou";
+  version = "4.2.42";
+
+  src = fetchFromGitHub {
+    owner = "masutaka";
+    repo = "github-nippou";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/dZ93CICUOPCI2dcT3d8o1HZL4JEsjwzYfC6PEOVixQ=";
+  };
+
+  vendorHash = "sha256-Bi79YKQGfmaDXGslG1kdtT+iBOEVh96LooT8id3G8e4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/masutaka/github-nippou/v4/cmd.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Print today's your GitHub activity for issues and pull requests";
+    homepage = "https://github.com/masutaka/github-nippou";
+    changelog = "https://github.com/masutaka/github-nippou/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryoppippi ];
+    mainProgram = "github-nippou";
+  };
+})
