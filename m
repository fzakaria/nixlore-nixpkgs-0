From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mcp-victoriatraces: init at 1.5.0
Date: Sun, 30 Aug 2026 14:19:28 +0000
Message-ID: <558054.patch.a0d30f0b37da@nixpkgs.nixlore.dev>
In-Reply-To: <558054@nixpkgs.nixlore.dev>
References: <558054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558054/commits/a0d30f0b37da65c36cad4d41cad9a2871c86e24b
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 .../by-name/mc/mcp-victoriatraces/package.nix | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-victoriatraces/package.nix

diff --git a/pkgs/by-name/mc/mcp-victoriatraces/package.nix b/pkgs/by-name/mc/mcp-victoriatraces/package.nix
new file mode 100644
index 000000000000..dbc9bdb7beff
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-victoriatraces/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mcp-victoriatraces";
+  version = "1.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "VictoriaMetrics";
+    repo = "mcp-victoriatraces";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-As1ERHKytCmFRqg3ndcSQFBFg0MBs6M5zyaGUmIntuU=";
+  };
+
+  vendorHash = null;
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/mcp-victoriatraces/..." ];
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
+    description = "MCP server for VictoriaTraces";
+    homepage = "https://github.com/VictoriaMetrics/mcp-victoriatraces";
+    changelog = "https://github.com/VictoriaMetrics/mcp-victoriatraces/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers._1sixth ];
+    mainProgram = "mcp-victoriatraces";
+  };
+})
