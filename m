From: "Guilherme" <guilherme.prokisch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sessiongrep: init at 0-unstable-2026-06-03
Date: Thu, 11 Jun 2026 17:17:00 +0000
Message-ID: <530796.patch.1c4c869f9efe@nixpkgs.nixlore.dev>
In-Reply-To: <530796@nixpkgs.nixlore.dev>
References: <530796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530796/commits/1c4c869f9efec4794023f10e76612728ce3e8310
X-GitHub-Login: guilhermeprokisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessiongrep/package.nix | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/se/sessiongrep/package.nix

diff --git a/pkgs/by-name/se/sessiongrep/package.nix b/pkgs/by-name/se/sessiongrep/package.nix
new file mode 100644
index 000000000000..e825c0111a8c
--- /dev/null
+++ b/pkgs/by-name/se/sessiongrep/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sessiongrep";
+  version = "0-unstable-2026-06-03";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "braincompany";
+    repo = "sessiongrep";
+    rev = "76e08a0a338a0e7b6f666c171d15bf275c9916cb";
+    hash = "sha256-hNMvHD7bgWII30+ySHzTGRzAb/InFBtkjiqNukEh61U=";
+  };
+
+  cargoHash = "sha256-Xvhux42slDfXN1h+JkJj+0tKYoLMNUD/TaMJm5r0d3k=";
+
+  meta = {
+    description = "Local-first search, inspection, export, and resume for Claude Code, Codex CLI, and Cursor sessions, with an MCP server for agent-driven recall";
+    homepage = "https://github.com/braincompany/sessiongrep";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guilhermeprokisch ];
+    mainProgram = "sessiongrep";
+  };
+})
