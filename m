From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-mcp: init at 0.18.0
Date: Sun, 01 Nov 2026 00:25:53 +0000
Message-ID: <581602.patch.f54ff321ef31@nixpkgs.nixlore.dev>
In-Reply-To: <581602@nixpkgs.nixlore.dev>
References: <581602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581602/commits/f54ff321ef318af849e6fdf438623911118190f8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-mcp/package.nix | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-mcp/package.nix

diff --git a/pkgs/by-name/pr/prometheus-mcp/package.nix b/pkgs/by-name/pr/prometheus-mcp/package.nix
new file mode 100644
index 000000000000..dccc2e395080
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-mcp/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-mcp";
+  version = "0.18.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "prometheus-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-67pkE28hbORN+etTkon4u9HzWTKL0K1q0GNp8X2Oaqo=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-QAny2SDYHaUHgiUn0KNesDmwfwh5NWpUB3FtwsB2g/I=";
+
+  ldflags = [
+    "-s"
+    "-X github.com/tjhop/prometheus-mcp-server/internal/version.Version=${finalAttrs.version}"
+    "-X github.com/tjhop/prometheus-mcp-server/internal/version.BuildDate=unknown"
+    "-X github.com/tjhop/prometheus-mcp-server/internal/version.Commit=unknown"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MCP server for LLMs to interact with Prometheus";
+    homepage = "https://github.com/prometheus/prometheus-mcp";
+    changelog = "https://github.com/prometheus/prometheus-mcp/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      fpletz
+      Frostman
+      jpds
+    ];
+    mainProgram = "prometheus-mcp-server";
+  };
+})
