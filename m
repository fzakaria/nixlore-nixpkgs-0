From: "Erik Jensen" <erikjensen@rkjnsn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-agent-acp: Actually set CLAUDE_CODE_EXECUTABLE
Date: Tue, 05 May 2026 23:34:13 +0000
Message-ID: <517063.patch.1d4aed5f795d@nixpkgs.nixlore.dev>
In-Reply-To: <517063@nixpkgs.nixlore.dev>
References: <517063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517063/commits/1d4aed5f795d04a393e2cbf2f59d700c769c31b5
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--prefix` is for prepending to variables like `PATH` that have multiple elements separated by a separator. Without a separator argument, it interprets `${lib.getExe claude-code}` as the separator with no following elements to prepend. As such, it ends up being a noop. `CLAUDE_CODE_EXECUTABLE` is just a single path, so `--set` is what we want, here.
---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index 3724448171e6..3d085a33500b 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -23,7 +23,7 @@ buildNpmPackage (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/claude-agent-acp \
-      --prefix CLAUDE_CODE_EXECUTABLE ${lib.getExe claude-code}
+      --set CLAUDE_CODE_EXECUTABLE ${lib.getExe claude-code}
   '';
 
   meta = {
