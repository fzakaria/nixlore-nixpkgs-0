From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastmcp-slim: fix Python 3.14 partial hints
Date: Mon, 17 Aug 2026 19:24:34 +0000
Message-ID: <553692.patch.c4022e8e2ba5@nixpkgs.nixlore.dev>
In-Reply-To: <553692@nixpkgs.nixlore.dev>
References: <553692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553692/commits/c4022e8e2ba5a3bc215255303d2ac801ebefd8be
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the upstream partial type-hint fix to the nested fastmcp_slim source tree and exercise the installed package on Python 3.14.

Assisted-by: Codex (GPT-5)
---
 .../python-modules/fastmcp-slim/default.nix   | 53 ++++++++++++++++++-
 1 file changed, 51 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
index 6eb705b108ba..3aa2ce687315 100644
--- a/pkgs/development/python-modules/fastmcp-slim/default.nix
+++ b/pkgs/development/python-modules/fastmcp-slim/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   buildPythonPackage,
+  fetchpatch,
+  pythonAtLeast,
   fastmcp,
 
   # build-system
@@ -40,6 +42,9 @@
   uvicorn,
   watchfiles,
   websockets,
+
+  # tests
+  anyio,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -48,6 +53,17 @@ buildPythonPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/fastmcp_slim";
   pyproject = true;
 
+  patches = [
+    # Fix python 3.14 compatibility (https://github.com/PrefectHQ/fastmcp/pull/4796)
+    # TODO: remove when updating to the next release
+    (fetchpatch {
+      url = "https://github.com/PrefectHQ/fastmcp/commit/6be0ac8e15d35ff8f5121266855bc34c1158c9a1.patch";
+      includes = [ "fastmcp/tools/function_tool.py" ];
+      stripLen = 1;
+      hash = "sha256-zAWIPAH7q9pIOmqWIup5DIDpVk1hOEDxdqQt7QuU8oI=";
+    })
+  ];
+
   build-system = [
     hatchling
     uv-dynamic-versioning
@@ -119,8 +135,41 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "fastmcp" ];
 
-  # tests are done in fastmcp package
-  doCheck = false;
+  nativeInstallCheckInputs = [
+    anyio
+    griffelib
+    jsonref
+    mcp
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    cd "$TMPDIR"
+    python - <<'PY'
+    from functools import partial
+
+    from fastmcp.tools.function_tool import _resolve_param_hints
+
+
+    class Item:
+        pass
+
+
+    async def base(prefix: str, items: list[Item]) -> str:
+        return prefix
+
+
+    hints = _resolve_param_hints(partial(base, "bound"))
+    assert hints["items"] == list[Item]
+    assert "prefix" not in hints
+    PY
+
+    runHook postInstallCheck
+  '';
+
+  # upstream tests are done in fastmcp package
+  doCheck = pythonAtLeast "3.14";
 
   meta = {
     description = "Dependency-slim FastMCP package";
