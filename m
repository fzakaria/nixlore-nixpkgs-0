From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] roborev: init at 0.39.0
Date: Mon, 02 Mar 2026 15:36:04 +0000
Message-ID: <495870.patch.f0bc5d5a7e79@nixpkgs.nixlore.dev>
In-Reply-To: <495870@nixpkgs.nixlore.dev>
References: <495870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495870/commits/f0bc5d5a7e79cc9628aaa64f7813bf79c61dacc9
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made-with: Cursor
---
 pkgs/by-name/ro/roborev/package.nix | 57 +++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ro/roborev/package.nix

diff --git a/pkgs/by-name/ro/roborev/package.nix b/pkgs/by-name/ro/roborev/package.nix
new file mode 100644
index 000000000000..bf455a7459da
--- /dev/null
+++ b/pkgs/by-name/ro/roborev/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  installShellFiles,
+  testers,
+  roborev,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "roborev";
+  version = "0.39.0";
+
+  src = fetchFromGitHub {
+    owner = "roborev-dev";
+    repo = "roborev";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oxiJwGxiEkxJH2Ao6aHXwYuqerZii26sIYydLfCZA6g=";
+  };
+
+  vendorHash = "sha256-9jLxJ4iKuuAAxF8eNbRCoTMv+WmQjGIOl3PC0HZOi6M=";
+
+  subPackages = [ "cmd/roborev" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/roborev-dev/roborev/internal/version.Version=v${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs = [ git ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd roborev \
+      --bash <($out/bin/roborev completion bash) \
+      --fish <($out/bin/roborev completion fish) \
+      --zsh <($out/bin/roborev completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = roborev;
+    command = "roborev version";
+    version = "v${finalAttrs.version}";
+  };
+
+  meta = {
+    description = "Continuous background code review for coding agents";
+    homepage = "https://github.com/roborev-dev/roborev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+    mainProgram = "roborev";
+  };
+})
