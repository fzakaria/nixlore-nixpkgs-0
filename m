From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.fastmcp: 3.4.7 -> 4.0.2
Date: Sat, 05 Sep 2026 04:19:24 +0000
Message-ID: <560102.patch.16b39391041a@nixpkgs.nixlore.dev>
In-Reply-To: <560102@nixpkgs.nixlore.dev>
References: <560102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560102/commits/16b39391041ad641c17da266e79fb30b0db6adbc
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PrefectHQ/fastmcp/compare/v3.4.7...v4.0.2

Changelog: https://github.com/PrefectHQ/fastmcp/releases/tag/v4.0.2

FastMCP 4 targets MCP SDK 2 (protocol revision 2026-07-28):

- fastmcp-slim now depends on mcp-types and, in the mcp extra, on httpx2
  and starlette (>= 1.0.1, CVE-2026-48710) instead of httpx; the server
  extra gains joserfc.
- The tasks extra moved to a separate, unpackaged fastmcp-tasks
  distribution, so pydocket is no longer a dependency.
- Drop the Python 3.14 patch, which is included in 4.0.2.
---
 .../python-modules/fastmcp-slim/default.nix   | 26 ++++++-------------
 .../python-modules/fastmcp/default.nix        | 18 +++----------
 2 files changed, 11 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
index 3aa2ce687315..60e79566e955 100644
--- a/pkgs/development/python-modules/fastmcp-slim/default.nix
+++ b/pkgs/development/python-modules/fastmcp-slim/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  fetchpatch,
   pythonAtLeast,
   fastmcp,
 
@@ -17,10 +16,12 @@
   exceptiongroup,
   google-genai,
   griffelib,
-  httpx,
+  httpx2,
+  joserfc,
   jsonref,
   jsonschema-path,
   mcp,
+  mcp-types,
   openai,
   openapi-pydantic,
   opentelemetry-api,
@@ -30,13 +31,13 @@
   pydantic,
   pydantic-monty,
   pydantic-settings,
-  pydocket,
   pyjwt,
   pyperclip,
   python-dotenv,
   python-multipart,
   pyyaml,
   rich,
+  starlette,
   typing-extensions,
   uncalled-for,
   uvicorn,
@@ -53,23 +54,13 @@ buildPythonPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/fastmcp_slim";
   pyproject = true;
 
-  patches = [
-    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
-    # TODO: remove when updating to the next release
-    (fetchpatch {
-      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
-      includes = [ "fastmcp/tools/function_tool.py" ];
-      stripLen = 1;
-      hash = "sha256-zAWIPAH7q9pIOmqWIup5DIDpVk1hOEDxdqQt7QuU8oI=";
-    })
-  ];
-
   build-system = [
     hatchling
     uv-dynamic-versioning
   ];
 
   dependencies = [
+    mcp-types
     platformdirs
     pydantic
     pydantic-settings
@@ -102,15 +93,17 @@ buildPythonPackage (finalAttrs: {
     ];
     mcp = [
       exceptiongroup
-      httpx
+      httpx2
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
@@ -128,9 +121,6 @@ buildPythonPackage (finalAttrs: {
     ++ py-key-value-aio.optional-dependencies.filetree
     ++ py-key-value-aio.optional-dependencies.keyring
     ++ py-key-value-aio.optional-dependencies.memory;
-    tasks = [
-      pydocket
-    ];
   };
 
   pythonImportsCheck = [ "fastmcp" ];
diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 1154fc8668d6..ffcee8a5a384 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   writableTmpDirAsHomeHook,
 
   # build-system
@@ -30,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastmcp";
-  version = "3.4.7";
+  version = "4.0.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,19 +37,9 @@ buildPythonPackage (finalAttrs: {
     owner = "PrefectHQ";
     repo = "fastmcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EysVbtFbop5ENupc9T5EmtUSZ8osVtQSzpwa6rea/OQ=";
+    hash = "sha256-YW7cd7AkuZbYulaPOWi6GmM6tWeI+Wc1vt2G7nkj2ak=";
   };
 
-  patches = [
-    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
-    # TODO: remove when updating to the next release
-    (fetchpatch {
-      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
-      includes = [ "fastmcp_slim/fastmcp/tools/function_tool.py" ];
-      hash = "sha256-7N86b5sslWLgoB2dS2Xh3JfZX3oTHeXfeSJOaWKI5b0=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "timeout = 5" "timeout = 50"
@@ -74,7 +63,7 @@ buildPythonPackage (finalAttrs: {
     code-mode = fastmcp-slim.optional-dependencies.code-mode;
     gemini = fastmcp-slim.optional-dependencies.gemini;
     openai = fastmcp-slim.optional-dependencies.openai;
-    tasks = fastmcp-slim.optional-dependencies.tasks;
+    # tasks = [ fastmcp-tasks ]; # unpackaged (split out of fastmcp-slim in 4.0)
   };
 
   pythonImportsCheck = [ "fastmcp" ];
@@ -100,7 +89,6 @@ buildPythonPackage (finalAttrs: {
   ++ finalAttrs.passthru.optional-dependencies.code-mode
   ++ finalAttrs.passthru.optional-dependencies.gemini
   ++ finalAttrs.passthru.optional-dependencies.openai
-  ++ finalAttrs.passthru.optional-dependencies.tasks
   ++ inline-snapshot.optional-dependencies.dirty-equals;
 
   disabledTests = [
