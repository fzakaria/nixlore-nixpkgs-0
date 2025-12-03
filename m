From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dsearch: init at 0.0.7
Date: Wed, 03 Dec 2025 08:59:41 +0000
Message-ID: <467407.patch.56ecb95fe67c@nixpkgs.nixlore.dev>
In-Reply-To: <467407@nixpkgs.nixlore.dev>
References: <467407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467407/commits/56ecb95fe67c35594cb41cd4a04bee9a6abc7eff
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsearch/package.nix | 54 +++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ds/dsearch/package.nix

diff --git a/pkgs/by-name/ds/dsearch/package.nix b/pkgs/by-name/ds/dsearch/package.nix
new file mode 100644
index 000000000000..a6d3b8348a0e
--- /dev/null
+++ b/pkgs/by-name/ds/dsearch/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "dsearch";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "AvengeMedia";
+    repo = "danksearch";
+    tag = "v${version}";
+    hash = "sha256-rtfymtzsxEuto1mOm8A5ubREJzXKCai6dw9Na1Fa21Q=";
+  };
+
+  vendorHash = "sha256-65NFlAtix5ehyaRok3/0Z6+j6U7ccc0Kdye0KFepLLM=";
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X main.Version=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    install -Dm744 ./assets/dsearch.service $out/lib/systemd/user/dsearch.service
+    substituteInPlace $out/lib/systemd/user/dsearch.service \
+      --replace-fail /usr/local/bin/dsearch $out/bin/dsearch
+
+    installShellCompletion --cmd dsearch \
+      --bash <($out/bin/dsearch completion bash) \
+      --fish <($out/bin/dsearch completion fish) \
+      --zsh <($out/bin/dsearch completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Fast, configurable filesystem search with fuzzy matching";
+    homepage = "https://github.com/AvengeMedia/danksearch";
+    changelog = "https://github.com/AvengeMedia/danksearch/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luckshiba ];
+    mainProgram = "dsearch";
+    platforms = lib.platforms.unix;
+  };
+}
