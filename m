From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mcp-server-git: 2.4.0 -> 2.5.0
Date: Wed, 18 Nov 2026 20:56:51 +0000
Message-ID: <590068.patch.b959dae3226b@nixpkgs.nixlore.dev>
In-Reply-To: <590068@nixpkgs.nixlore.dev>
References: <590068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590068/commits/b959dae3226bafbdde0013926d7b3ddc15724660
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/modelcontextprotocol/servers/compare/v2.4.0...v2.5.0

Changelog: https://github.com/modelcontextprotocol/servers/releases/tag/2.5.0
---
 pkgs/by-name/mc/mcp-server-git/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
index d660c6d4d4b3..7032615bbc60 100644
--- a/pkgs/by-name/mc/mcp-server-git/package.nix
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -2,18 +2,20 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  gitMinimal,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-git";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "servers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-edwibnJdNuOAF31FbZQ/CVDxM5WyIxl0ycmebTkWroE=";
+    hash = "sha256-yYfNwuNwzgguvErZRzc+M7cDt/05pU7iZuiF1L3c4hE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/git/";
@@ -30,6 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = with python3Packages; [
+    gitMinimal
     pytestCheckHook
     pytest-asyncio
   ];
