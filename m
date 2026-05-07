From: "Charles Ellis" <hamled@hamled.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-agent-acp: build wrapper with set-default
Date: Thu, 07 May 2026 00:15:35 +0000
Message-ID: <517480.patch.748385d9a648@nixpkgs.nixlore.dev>
In-Reply-To: <517480@nixpkgs.nixlore.dev>
References: <517480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517480/commits/748385d9a6488a524770cdb74df2c958fbc59929
X-GitHub-Login: Hamled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index 3724448171e6..1674d26ac144 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -23,7 +23,7 @@ buildNpmPackage (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/claude-agent-acp \
-      --prefix CLAUDE_CODE_EXECUTABLE ${lib.getExe claude-code}
+      --set-default CLAUDE_CODE_EXECUTABLE ${lib.getExe claude-code}
   '';
 
   meta = {
