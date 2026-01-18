From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwq: init at 0.0.11
Date: Sun, 18 Jan 2026 13:54:53 +0000
Message-ID: <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
In-Reply-To: <481315@nixpkgs.nixlore.dev>
References: <481315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481315/commits/ac802be86ad5fa06f6b34733755abca1ce426d10
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwq/package.nix | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/gw/gwq/package.nix

diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
new file mode 100644
index 000000000000..2a8b7a60f47b
--- /dev/null
+++ b/pkgs/by-name/gw/gwq/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitMinimal,
+  installShellFiles,
+  testers,
+  writableTmpDirAsHomeHook,
+  gwq,
+}:
+
+buildGoModule rec {
+  pname = "gwq";
+  version = "0.0.11";
+
+  src = fetchFromGitHub {
+    owner = "d-kuro";
+    repo = "gwq";
+    tag = "v${version}";
+    hash = "sha256-T9G/sbI7P2I2yXNdX95SIr7Mzx87Z5oaqZmb6Y3Fooc=";
+  };
+
+  vendorHash = "sha256-c1vq9yETUYfY2BoXSEmRZj/Ceetu0NkIoVCM3wYy5iY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/d-kuro/gwq/cmd.version=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
+
+  postInstall = ''
+    installShellCompletion --cmd gwq \
+      --bash <($out/bin/gwq completion bash) \
+      --fish <($out/bin/gwq completion fish) \
+      --zsh <($out/bin/gwq completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = gwq;
+  };
+
+  meta = {
+    description = "Git worktree manager with fuzzy finder";
+    homepage = "https://github.com/d-kuro/gwq";
+    changelog = "https://github.com/d-kuro/gwq/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ryoppippi ];
+    mainProgram = "gwq";
+  };
+}
