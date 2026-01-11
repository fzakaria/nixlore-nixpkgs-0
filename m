From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-wt: init at 0.12.1
Date: Sun, 11 Jan 2026 18:06:54 +0000
Message-ID: <479107.patch.adebc9b0e3c1@nixpkgs.nixlore.dev>
In-Reply-To: <479107@nixpkgs.nixlore.dev>
References: <479107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479107/commits/adebc9b0e3c1eb69ad990862cbda57e595d3d670
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Git subcommand that makes `git worktree` simple.
---
 pkgs/by-name/gi/git-wt/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-wt/package.nix

diff --git a/pkgs/by-name/gi/git-wt/package.nix b/pkgs/by-name/gi/git-wt/package.nix
new file mode 100644
index 000000000000..194a4d66eadc
--- /dev/null
+++ b/pkgs/by-name/gi/git-wt/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  git,
+}:
+
+buildGoModule rec {
+  pname = "git-wt";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "k1LoW";
+    repo = "git-wt";
+    rev = "v${version}";
+    hash = "sha256-poAKWBKvTOCIuBrDMm9S1TaYqsK5HweybTNO+p0FBfk=";
+  };
+
+  vendorHash = "sha256-K5geAvG+mvnKeixOyZt0C1T5ojSBFmx2K/Msol0HsSg=";
+
+  nativeCheckInputs = [ git ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/k1LoW/git-wt/version.Version=v${version}"
+  ];
+
+  meta = {
+    description = "Git subcommand that makes git worktree simple";
+    homepage = "https://github.com/k1LoW/git-wt";
+    changelog = "https://github.com/k1LoW/git-wt/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ryoppippi ];
+    mainProgram = "git-wt";
+  };
+}
