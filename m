From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-dashboard-linter: init at 0.3.0
Date: Wed, 14 Oct 2026 23:43:01 +0000
Message-ID: <574193.patch.2aeca3fa29f6@nixpkgs.nixlore.dev>
In-Reply-To: <574193@nixpkgs.nixlore.dev>
References: <574193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574193/commits/2aeca3fa29f60cfe0fdc45247e2858456e03d228
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 .../gr/grafana-dashboard-linter/package.nix   | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/gr/grafana-dashboard-linter/package.nix

diff --git a/pkgs/by-name/gr/grafana-dashboard-linter/package.nix b/pkgs/by-name/gr/grafana-dashboard-linter/package.nix
new file mode 100644
index 000000000000..10245a50bdaa
--- /dev/null
+++ b/pkgs/by-name/gr/grafana-dashboard-linter/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "grafana-dashboard-linter";
+  version = "0.3.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "dashboard-linter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vKdfjlDZokVOd3tUlhMMRd9VXOrI5wBmxo1sjKcElZY=";
+  };
+
+  vendorHash = "sha256-rWJqlsmGoCVhEbt0ersZP5RFaKcG0xq5jHy4Tm7SoU0=";
+
+  ldflags = [ "-s" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dashboard-linter \
+      --bash <($out/bin/dashboard-linter completion bash) \
+      --fish <($out/bin/dashboard-linter completion fish) \
+      --zsh <($out/bin/dashboard-linter completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Linter for Grafana dashboards";
+    homepage = "https://github.com/grafana/dashboard-linter";
+    changelog = "https://github.com/grafana/dashboard-linter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kranzes ];
+    mainProgram = "dashboard-linter";
+  };
+})
