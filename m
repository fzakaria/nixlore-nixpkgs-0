From: "Yechiel Worenklein" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ast-cli: init at 2.3.65
Date: Tue, 15 Sep 2026 12:32:27 +0000
Message-ID: <563567.patch.15c24939ed95@nixpkgs.nixlore.dev>
In-Reply-To: <563567@nixpkgs.nixlore.dev>
References: <563567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563567/commits/15c24939ed9575f41d42bacfc3e503d9ef4488b2
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ast-cli/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/as/ast-cli/package.nix

diff --git a/pkgs/by-name/as/ast-cli/package.nix b/pkgs/by-name/as/ast-cli/package.nix
new file mode 100644
index 000000000000..c1a0bf73decb
--- /dev/null
+++ b/pkgs/by-name/as/ast-cli/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "ast-cli";
+  version = "2.3.65";
+
+  src = fetchFromGitHub {
+    owner = "Checkmarx";
+    repo = "ast-cli";
+    rev = version;
+    hash = "sha256-uFWHjZvrEKIq8hVwCgOZg+0be9RsPNZyvT0hX6lwbE4=";
+  };
+
+  vendorHash = "sha256-B3fMoLzC7MIEwe3i+o4sQj7gGWiDM7UtRxiiUJFnP90=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/checkmarx/ast-cli/internal/params.Version=${version}"
+  ];
+
+  # Upstream's tests are not sandbox-safe: they use production polling delays,
+  # download the ASCA engine, and compare maps with assert.Equal.
+  doCheck = false;
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    mv "$out/bin/cmd" "$out/bin/cx"
+    installShellCompletion --cmd cx \
+      --bash <("$out/bin/cx" completion bash) \
+      --zsh <("$out/bin/cx" completion zsh) \
+      --fish <("$out/bin/cx" completion fish)
+  '';
+
+  meta = {
+    description = "A CLI project wrapping application security testing (AST) APIs";
+    homepage = "https://github.com/Checkmarx/ast-cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yechielw ];
+    mainProgram = "cx";
+  };
+}
