From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gh-do: init at 0.5.4
Date: Wed, 17 Dec 2025 20:07:45 +0000
Message-ID: <471786.patch.3fde6e523c7d@nixpkgs.nixlore.dev>
In-Reply-To: <471786@nixpkgs.nixlore.dev>
References: <471786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471786/commits/3fde6e523c7db56f8127cc3de7c79c773842b0d8
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gh-do is a GitHub CLI extension that allows you to "do and undo and
notify" with the GitHub CLI. It provides commands to perform actions
on GitHub resources with the ability to easily revert those actions.

Written in Go, it integrates seamlessly with the gh command line tool.

Homepage: https://github.com/k1LoW/gh-do
---
 pkgs/by-name/gh/gh-do/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-do/package.nix

diff --git a/pkgs/by-name/gh/gh-do/package.nix b/pkgs/by-name/gh/gh-do/package.nix
new file mode 100644
index 000000000000..2f873df9e472
--- /dev/null
+++ b/pkgs/by-name/gh/gh-do/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gh-do";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "k1LoW";
+    repo = "gh-do";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TzdaQ/E9D3gB1Q84SCRetLoA95c/BjJlgfZGbntjCVU=";
+  };
+
+  vendorHash = "sha256-TPHDiMzJtXXRBFd8lacXeMC+AB1Gc1pMyJPJeVLCkKo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Do and undo and notify with GitHub CLI";
+    homepage = "https://github.com/k1LoW/gh-do";
+    changelog = "https://github.com/k1LoW/gh-do/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryoppippi ];
+    mainProgram = "gh-do";
+  };
+})
