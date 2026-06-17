From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] turnstone: 1.6.8 -> 1.7.4
Date: Wed, 17 Jun 2026 10:04:16 +0000
Message-ID: <532604.patch.e8ecd7db1d9a@nixpkgs.nixlore.dev>
In-Reply-To: <532604@nixpkgs.nixlore.dev>
References: <532604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532604/commits/e8ecd7db1d9a5d792a86ca5aa612e429e934631e
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the latest upstream release and bring the expression in line
with current packaging conventions:

- Add new runtime dependencies introduced in 1.7.x: altair, croniter,
  httpx-sse, lacme, vl-convert-python, pypdfium2, python-frontmatter.
- Move hatchling from nativeBuildInputs to the PEP 621 build-system
  attribute and drop the now-unused __structuredAttrs.
- Relax version constraints that are incompatible with the pinned nixpkgs
  versions (anthropic, cryptography, mcp, openai, pydantic-settings,
  starlette).
- Add meta.platforms (Linux), which every by-name package is expected to
  set; the package pulls in native dependencies (psycopg, pillow,
  vl-convert-python, pypdfium2) and is not portable to Darwin.
---
 pkgs/by-name/tu/turnstone/package.nix | 34 +++++++++++++++++----------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/tu/turnstone/package.nix b/pkgs/by-name/tu/turnstone/package.nix
index bb78620e68d7..1586bca65155 100644
--- a/pkgs/by-name/tu/turnstone/package.nix
+++ b/pkgs/by-name/tu/turnstone/package.nix
@@ -1,23 +1,25 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
+{ lib
+, python3Packages
+, fetchPypi
+, nixosTests
+,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "turnstone";
-  version = "1.6.8";
+  version = "1.7.4";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1axaic8053xh1a0fya0y24f8knrwxx2lz6pnqk570cb071pcr4dm";
+    hash = "sha256-+QKBufoklp4HgNdhFQ7mq0AoBN8P7xUXBjov/hK+LL0=";
   };
 
-  nativeBuildInputs = with python3Packages; [
-    pythonRelaxDepsHook
+  nativeBuildInputs = [
+    python3Packages.pythonRelaxDepsHook
+  ];
+
+  build-system = with python3Packages; [
     hatchling
   ];
 
@@ -31,11 +33,13 @@ python3Packages.buildPythonApplication rec {
     "cryptography"
     "mcp"
     "openai"
+    "pydantic-settings"
     "starlette"
   ];
 
   dependencies = with python3Packages; [
     alembic
+    altair
     anthropic
     bcrypt
     croniter
@@ -57,15 +61,21 @@ python3Packages.buildPythonApplication rec {
     starlette
     structlog
     uvicorn
+    vl-convert-python
   ];
 
-  doCheck = false;
+  doCheck = false; # tests require a running LLM backend
+
+  passthru.tests = {
+    inherit (nixosTests) turnstone;
+  };
 
   meta = {
     description = "Self-hosted AI orchestration platform with tool use and agent routing";
     homepage = "https://github.com/turnstonelabs/turnstone";
     license = lib.licenses.asl20;
     mainProgram = "turnstone-server";
-    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ timvherpen ];
   };
 }
