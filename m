From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcp-server-git: mark as insecure
Date: Wed, 25 Nov 2026 10:52:58 +0000
Message-ID: <592983.patch.98197b37ca2f@nixpkgs.nixlore.dev>
In-Reply-To: <592983@nixpkgs.nixlore.dev>
References: <592983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592983/commits/98197b37ca2f014ea666fc09e5dca777d28a8dff
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related security issues: CVE-2026-134465, GHSA-w766-5x43-whvw

Fix: https://github.com/NixOS/nixpkgs/issues/592891
---
 pkgs/by-name/mc/mcp-server-git/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
index f5f78899a692..ad1af8558823 100644
--- a/pkgs/by-name/mc/mcp-server-git/package.nix
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -39,6 +39,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${finalAttrs.version}";
     description = "Model Context Protocol server providing tools to read, search, and manipulate Git repositories programmatically via LLMs";
     homepage = "https://github.com/modelcontextprotocol/servers";
+    knownVulnerabilities = [
+      "CVE-2026-134465"
+    ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];
     mainProgram = "mcp-server-git";
