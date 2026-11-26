From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcp-server-git: mark as insecure
Date: Thu, 26 Nov 2026 03:33:03 +0000
Message-ID: <593415.patch.24f6b43420d9@nixpkgs.nixlore.dev>
In-Reply-To: <593415@nixpkgs.nixlore.dev>
References: <593415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593415/commits/24f6b43420d97cc894c536e6ad9f3ae28176b164
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related security issues: CVE-2026-134465, GHSA-w766-5x43-whvw

Fix: https://github.com/NixOS/nixpkgs/issues/592891
(cherry picked from commit 98197b37ca2f014ea666fc09e5dca777d28a8dff)
---
 pkgs/by-name/mc/mcp-server-git/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
index 7032615bbc60..de1ca3729d8c 100644
--- a/pkgs/by-name/mc/mcp-server-git/package.nix
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -54,6 +54,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${finalAttrs.version}";
     description = "Model Context Protocol server providing tools to read, search, and manipulate Git repositories programmatically via LLMs";
     homepage = "https://github.com/modelcontextprotocol/servers";
+    knownVulnerabilities = [
+      "CVE-2026-134465"
+    ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];
     mainProgram = "mcp-server-git";
