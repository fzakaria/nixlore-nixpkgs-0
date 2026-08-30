From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mcp-victoriametrics: init at 1.20.2
Date: Sun, 30 Aug 2026 14:19:26 +0000
Message-ID: <558054.patch.eb9aeb48214d@nixpkgs.nixlore.dev>
In-Reply-To: <558054@nixpkgs.nixlore.dev>
References: <558054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558054/commits/eb9aeb48214d9a3c70c61cdfaf300f568d3a5b5c
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 .../mc/mcp-victoriametrics/package.nix        | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-victoriametrics/package.nix

diff --git a/pkgs/by-name/mc/mcp-victoriametrics/package.nix b/pkgs/by-name/mc/mcp-victoriametrics/package.nix
new file mode 100644
index 000000000000..fca0ecb3caa5
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-victoriametrics/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nix-update-script,
+  nodejs,
+  npmHooks,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mcp-victoriametrics";
+  version = "1.20.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "VictoriaMetrics";
+    repo = "mcp-victoriametrics";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7kN7qwsvTL0scfBxMO/nrvikiysUxPY8nSFkhJsgGDM=";
+  };
+
+  vendorHash = null;
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/mcp-victoriametrics/..." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  npmDeps = fetchNpmDeps {
+    name = "mcp-victoriametrics-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/web";
+    hash = "sha256-Q6Ljqtbwz0pEvUcz8keps8Nr8xzOUusW0zBZq1mkz/Q=";
+  };
+
+  npmRoot = "web";
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  preBuild = ''
+    npm --prefix web run build
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MCP server for VictoriaMetrics";
+    homepage = "https://github.com/VictoriaMetrics/mcp-victoriametrics";
+    changelog = "https://github.com/VictoriaMetrics/mcp-victoriametrics/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers._1sixth ];
+    mainProgram = "mcp-victoriametrics";
+  };
+})
