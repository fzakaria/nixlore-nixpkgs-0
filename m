From: "Jose Storopoli" <jose@storopoli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claude-code-acp: init at 0.4.5
Date: Sun, 28 Sep 2025 23:57:12 +0000
Message-ID: <447029.patch.6e0d51b96438@nixpkgs.nixlore.dev>
In-Reply-To: <447029@nixpkgs.nixlore.dev>
References: <447029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447029/commits/6e0d51b96438921ceda97eba8f7a9c428c7931d2
X-GitHub-Login: storopoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code-acp/package.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-code-acp/package.nix

diff --git a/pkgs/by-name/cl/claude-code-acp/package.nix b/pkgs/by-name/cl/claude-code-acp/package.nix
new file mode 100644
index 000000000000..58701b21394f
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code-acp/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "claude-code-acp";
+  version = "0.4.5";
+
+  src = fetchFromGitHub {
+    owner = "zed-industries";
+    repo = "claude-code-acp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kkAQuYP2S5EwIGJV8TLrlYzHOC54vmxEHwwuZD5P1hI=";
+  };
+
+  npmDepsHash = "sha256-IR88NP1AiR6t/MLDdaZY1Np0AE7wfqEUfmnohaf0ymc=";
+
+  meta = {
+    description = "ACP-compatible coding agent powered by the Claude Code SDK";
+    homepage = "https://github.com/zed-industries/claude-code-acp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ storopoli ];
+    mainProgram = "claude-code-acp";
+  };
+})
