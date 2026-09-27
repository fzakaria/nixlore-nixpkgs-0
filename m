From: =?utf-8?q?Ga=C3=ABl_James?= <gael.james@aisin-europe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.fastmcp-slim: add optional dependencies
Date: Sun, 27 Sep 2026 22:39:45 +0000
Message-ID: <567684.patch.1446f01b9ad4@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684/commits/1446f01b9ad48314a5a7b136bf8fdd30adb78e67
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp-slim/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
index c58b8f66d55c..1ee2fe6862af 100644
--- a/pkgs/development/python-modules/fastmcp-slim/default.nix
+++ b/pkgs/development/python-modules/fastmcp-slim/default.nix
@@ -18,6 +18,7 @@
   google-genai,
   griffelib,
   httpx,
+  joserfc,
   jsonref,
   jsonschema-path,
   mcp,
@@ -37,6 +38,7 @@
   python-multipart,
   pyyaml,
   rich,
+  starlette,
   typing-extensions,
   uncalled-for,
   uvicorn,
@@ -46,7 +48,6 @@
   # tests
   anyio,
 }:
-
 buildPythonPackage (finalAttrs: {
   pname = "fastmcp-slim";
   inherit (fastmcp) version src;
@@ -90,6 +91,7 @@ buildPythonPackage (finalAttrs: {
     ];
     client = [
       authlib
+      py-key-value-aio
     ]
     ++ finalAttrs.passthru.optional-dependencies.mcp
     ++ py-key-value-aio.optional-dependencies.filetree
@@ -105,12 +107,14 @@ buildPythonPackage (finalAttrs: {
       httpx
       mcp
       opentelemetry-api
+      starlette
     ];
     openai = [ openai ];
     server = [
       authlib
       cyclopts
       griffelib
+      joserfc
       jsonref
       jsonschema-path
       openapi-pydantic
@@ -151,15 +155,12 @@ buildPythonPackage (finalAttrs: {
 
     from fastmcp.tools.function_tool import _resolve_param_hints
 
-
     class Item:
         pass
 
-
     async def base(prefix: str, items: list[Item]) -> str:
         return prefix
 
-
     hints = _resolve_param_hints(partial(base, "bound"))
     assert hints["items"] == list[Item]
     assert "prefix" not in hints
