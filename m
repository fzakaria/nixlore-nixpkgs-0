From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] claude-agent-acp: 0.31.4 -> 0.32.0
Date: Mon, 04 May 2026 05:09:30 +0000
Message-ID: <516333.patch.4f7fcfb5bdf5@nixpkgs.nixlore.dev>
In-Reply-To: <516333@nixpkgs.nixlore.dev>
References: <516333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516333/commits/4f7fcfb5bdf52c0732ff80d3b3b53c491e18548c
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add caniko as maintainer
- Add passthru.updateScript via nix-update-script
---
 pkgs/by-name/cl/claude-agent-acp/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/claude-agent-acp/package.nix b/pkgs/by-name/cl/claude-agent-acp/package.nix
index d0c2eaa57825..b7168db9bb18 100644
--- a/pkgs/by-name/cl/claude-agent-acp/package.nix
+++ b/pkgs/by-name/cl/claude-agent-acp/package.nix
@@ -3,21 +3,22 @@
   buildNpmPackage,
   fetchFromGitHub,
   makeWrapper,
+  nix-update-script,
   claude-code,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "claude-agent-acp";
-  version = "0.31.4";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "agentclientprotocol";
     repo = "claude-agent-acp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cXTtDekC0+n1NCgTzIyGSqHEgpgdHP6EVI23L4nCbWE=";
+    hash = "sha256-egYGwkN8iexw42EIhUgKb+QuAKfH4lKts0lftzfHAiY=";
   };
 
-  npmDepsHash = "sha256-PmcE99h303iOH5OJ4wCwxgR+0zVJM8O5A3ZyBgPxJeM=";
+  npmDepsHash = "sha256-sUB/S3EycM3FGibAaZMA1T7tCyDu2XfkSg86qcABmYk=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -26,12 +27,15 @@ buildNpmPackage (finalAttrs: {
       --prefix CLAUDE_CODE_EXECUTABLE ${lib.getExe claude-code}
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "ACP-compatible coding agent powered by the Claude Agent SDK";
     homepage = "https://github.com/agentclientprotocol/claude-agent-acp";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       amadejkastelic
+      caniko
       storopoli
     ];
     mainProgram = "claude-agent-acp";
