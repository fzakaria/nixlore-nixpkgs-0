From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] oterm: 0.14.7 -> 0.26.0
Date: Sun, 27 Sep 2026 22:39:47 +0000
Message-ID: <567684.patch.a3d7065d8899@nixpkgs.nixlore.dev>
In-Reply-To: <567684@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684/commits/a3d7065d88994d8068569312be96e6367ca19349
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/oterm/package.nix | 64 ++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
index f3beaafaf1a5..d861535c8bf3 100644
--- a/pkgs/by-name/ot/oterm/package.nix
+++ b/pkgs/by-name/ot/oterm/package.nix
@@ -7,51 +7,63 @@
   nix-update-script,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # mcp v2 breaks fastmcp-slim
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "oterm";
-  version = "0.14.7";
+  version = "0.26.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ggozad";
     repo = "oterm";
     tag = finalAttrs.version;
-    hash = "sha256-f8UUWQtn+lG0mzO7i6LWDoNwGBLFbIbGdqAptNgoek4=";
+    hash = "sha256-WlUgwOpXX4/AkCzWY+NYMSNVIXZyfpOEaXKYuXpBSJg=";
   };
 
-  pythonRelaxDeps = [
-    "aiosql"
-    "aiosqlite"
-    "httpx"
-    "ollama"
-    "packaging"
-    "pillow"
-    "pydantic"
-    "textual"
-    "typer"
-    "fastmcp"
-  ];
+  pythonRelaxDeps = true;
 
-  build-system = with python3Packages; [ hatchling ];
+  build-system = with pythonPackages; [ hatchling ];
 
-  dependencies = with python3Packages; [
-    aiohttp
+  dependencies =
+    with pythonPackages;
+    [
     aiosql
     aiosqlite
-    fastmcp
-    httpx
-    mcp
     ollama
     packaging
     pillow
-    pyperclip
+      pydantic
+      pydantic-ai-harness
+      pydantic-ai-slim
     python-dotenv
-    rich-pixels
+      python-multipart
     textual
     textual-image
+      textual-speedups
     textualeffects
     typer
-  ];
+    ]
+    ++ pydantic-ai-slim.optional-dependencies.anthropic
+    ++ pydantic-ai-slim.optional-dependencies.bedrock
+    ++ pydantic-ai-slim.optional-dependencies.cohere
+    ++ pydantic-ai-slim.optional-dependencies.duckduckgo
+    ++ pydantic-ai-slim.optional-dependencies.google
+    ++ pydantic-ai-slim.optional-dependencies.groq
+    ++ pydantic-ai-slim.optional-dependencies.huggingface
+    ++ pydantic-ai-slim.optional-dependencies.logfire
+    ++ pydantic-ai-slim.optional-dependencies.mcp
+    ++ pydantic-ai-slim.optional-dependencies.mistral
+    ++ pydantic-ai-slim.optional-dependencies.openai
+    ++ pydantic-ai-slim.optional-dependencies.web-fetch;
 
   pythonImportsCheck = [ "oterm" ];
 
@@ -62,9 +74,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     versionCheckHook
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Text-based terminal client for Ollama";
