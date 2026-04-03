From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Fri, 03 Apr 2026 22:48:04 +0000
Message-ID: <506426.patch.128448d581f9@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426/commits/128448d581f9025a67d2e5390216530d1679dfc5
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/docling-project/docling-mcp/compare/v1.3.3...v3.2.0

Changelog: https://github.com/docling-project/docling-mcp/blob/v3.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/docling-mcp/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/docling-mcp/default.nix b/pkgs/development/python-modules/docling-mcp/default.nix
index ea2216b2cd9a..3c605b082655 100644
--- a/pkgs/development/python-modules/docling-mcp/default.nix
+++ b/pkgs/development/python-modules/docling-mcp/default.nix
@@ -26,18 +26,19 @@
   smolagents,
   torch,
   transformers,
+  typer,
 }:
 
 buildPythonPackage rec {
   pname = "docling-mcp";
-  version = "1.3.3";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-mcp";
     tag = "v${version}";
-    hash = "sha256-OyLL8g9fh1H9N3i5ok885IzC5pFckMoqsjd8oX/HdRY=";
+    hash = "sha256-bHlgkRZqV5Fi/cNEjntNa6dCTChvoRTdtVurbkMua1U=";
   };
 
   pythonRemoveDeps = [
@@ -54,6 +55,7 @@ buildPythonPackage rec {
     pydantic
     pydantic-settings
     python-dotenv
+    typer
   ];
 
   optional-dependencies = {
@@ -81,12 +83,13 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
+    typer
   ];
 
   pythonImportsCheck = [ "docling_mcp" ];
 
   disabledTestPaths = [
-    # Tests require network access
+    # Tests require network access / MCP server setup not available in nix build sandbox
     "tests/test_mcp_server.py"
     "tests/test_conversion_tools.py"
   ];
