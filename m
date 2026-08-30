From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mcp-victorialogs: init at 1.9.0
Date: Sun, 30 Aug 2026 14:19:27 +0000
Message-ID: <558054.patch.0c100efbde24@nixpkgs.nixlore.dev>
In-Reply-To: <558054@nixpkgs.nixlore.dev>
References: <558054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558054/commits/0c100efbde242dfaa6d92501ab21fe1d68a348ae
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 pkgs/by-name/mc/mcp-victorialogs/package.nix | 64 ++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-victorialogs/package.nix

diff --git a/pkgs/by-name/mc/mcp-victorialogs/package.nix b/pkgs/by-name/mc/mcp-victorialogs/package.nix
new file mode 100644
index 000000000000..94bdac10f455
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-victorialogs/package.nix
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
+  pname = "mcp-victorialogs";
+  version = "1.9.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "VictoriaMetrics";
+    repo = "mcp-victorialogs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-esfd6Eg1j2BCgee1T5tiIdSPWVEBqhI4UGDKRFYyn3s=";
+  };
+
+  vendorHash = null;
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/mcp-victorialogs/..." ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  npmDeps = fetchNpmDeps {
+    name = "mcp-victorialogs-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/web";
+    hash = "sha256-B8kEHH7vv1Mp1gLwsFLaFkUyNZsq2ZZHH9U6+a7JlOA=";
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
+    description = "MCP server for VictoriaLogs";
+    homepage = "https://github.com/VictoriaMetrics/mcp-victorialogs";
+    changelog = "https://github.com/VictoriaMetrics/mcp-victorialogs/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers._1sixth ];
+    mainProgram = "mcp-victorialogs";
+  };
+})
