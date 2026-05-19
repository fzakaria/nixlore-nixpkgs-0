From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-vibe: 2.9.6 -> 2.10.0
Date: Tue, 19 May 2026 11:05:09 +0000
Message-ID: <521899.patch.989b409b3e49@nixpkgs.nixlore.dev>
In-Reply-To: <521899@nixpkgs.nixlore.dev>
References: <521899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521899/commits/989b409b3e4966df56842a12780c40b1b4f8fde6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/mistral-vibe/compare/v2.9.6...v2.10.0

Changelog: https://github.com/mistralai/mistral-vibe/blob/v2.10.0/CHANGELOG.md
---
 pkgs/by-name/mi/mistral-vibe/package.nix | 153 +++++++++++++++--------
 1 file changed, 100 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index d4879717113b..f3be54a2f694 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -37,7 +37,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "2.9.6";
+  version = "2.10.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4zfeMbqM43Gd/s7EDROEHste1+0+X9Qs3LUIxCp2Clg=";
+    hash = "sha256-Xf79PFhBguJQlLcdNhh3oSQ4w5EHrXZomnniiM99WZ4=";
   };
 
   build-system = with python3Packages; [
@@ -54,57 +54,103 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hatchling
   ];
 
-  pythonRelaxDeps = [
-    "agent-client-protocol"
-    "certifi"
-    "cryptography"
-    "gitpython"
-    "mistralai"
-    "opentelemetry-exporter-otlp-proto-http"
-    "opentelemetry-sdk"
-    "opentelemetry-semantic-conventions"
-    "pydantic-settings"
-    "zstandard"
-  ];
-  dependencies = with python3Packages; [
-    agent-client-protocol
-    anyio
-    cachetools
-    certifi
-    charset-normalizer
-    cryptography
-    gitpython
-    giturlparse
-    google-auth
-    httpx
-    jsonpatch
-    keyring
-    markdownify
-    mcp
-    mistralai
-    opentelemetry-api
-    opentelemetry-exporter-otlp-proto-http
-    opentelemetry-sdk
-    opentelemetry-semantic-conventions
-    packaging
-    pexpect
-    pydantic
-    pydantic-settings
-    pyperclip
-    python-dotenv
-    pyyaml
-    requests
-    rich
-    sounddevice
-    textual
-    textual-speedups
-    tomli-w
-    tree-sitter
-    tree-sitter-bash
-    watchfiles
-    websockets
-    zstandard
-  ];
+  pythonRelaxDeps = true;
+  dependencies =
+    with python3Packages;
+    [
+      agent-client-protocol
+      annotated-types
+      anyio
+      attrs
+      beautifulsoup4
+      cachetools
+      certifi
+      cffi
+      charset-normalizer
+      click
+      cryptography
+      eval-type-backport
+      gitdb
+      gitpython
+      giturlparse
+      google-auth
+      googleapis-common-protos
+      h11
+      httpcore
+      httpx
+      httpx-sse
+      idna
+      importlib-metadata
+      jaraco-classes
+      jaraco-context
+      jaraco-functools
+      jsonpatch
+      jsonpath-python
+      jsonpointer
+      jsonschema
+      jsonschema-specifications
+      keyring
+      linkify-it-py
+      markdown-it-py
+      markdownify
+      mcp
+      mdit-py-plugins
+      mdurl
+      mistralai
+      more-itertools
+      opentelemetry-api
+      opentelemetry-exporter-otlp-proto-common
+      opentelemetry-exporter-otlp-proto-http
+      opentelemetry-proto
+      opentelemetry-sdk
+      opentelemetry-semantic-conventions
+      packaging
+      pexpect
+      platformdirs
+      protobuf
+      ptyprocess
+      pyasn1
+      pyasn1-modules
+      pycparser
+      pydantic
+      pydantic-core
+      pydantic-settings
+      pygments
+      pyjwt
+      pyperclip
+      python-dateutil
+      python-dotenv
+      python-multipart
+      pyyaml
+      referencing
+      requests
+      rich
+      rpds-py
+      six
+      smmap
+      sounddevice
+      soupsieve
+      sse-starlette
+      starlette
+      textual
+      textual-speedups
+      tomli-w
+      tree-sitter
+      tree-sitter-bash
+      typing-extensions
+      typing-inspection
+      uc-micro-py
+      urllib3
+      uvicorn
+      watchfiles
+      websockets
+      zipp
+      zstandard
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      jeepney
+      secretstorage
+    ];
 
   pythonImportsCheck = [ "vibe" ];
 
@@ -114,6 +160,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.pytest-xdist
     python3Packages.pytestCheckHook
     python3Packages.respx
+    python3Packages.tomlkit
     uv
     versionCheckHook
     writableTmpDirAsHomeHook
