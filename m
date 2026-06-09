From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.fireworks-ai: 0.19.20 -> 1.2.0.alpha.71
Date: Tue, 09 Jun 2026 23:44:48 +0000
Message-ID: <530131.patch.050857a4ce0e@nixpkgs.nixlore.dev>
In-Reply-To: <530131@nixpkgs.nixlore.dev>
References: <530131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530131/commits/050857a4ce0e5c3ed41729859e7fe17b68bdc6f2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved from PyPi source to GitHub source.
---
 .../python-modules/fireworks-ai/default.nix   | 132 +++++++++---------
 1 file changed, 67 insertions(+), 65 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index 9fcd5105dfe8..d6df722bb5b7 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -1,107 +1,109 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
-  pdm-backend,
+  hatchling,
+  hatch-fancy-pypi-readme,
 
   # dependencies
-  asyncstdlib-fw,
-  betterproto-fw,
-  googleapis-common-protos,
-  grpcio,
-  grpclib,
-  httpx-sse,
-  httpx-ws,
   httpx,
-  mmh3,
-  openai,
-  pillow,
-  protobuf,
   pydantic,
-  python-dateutil,
-  rich,
-  toml,
   typing-extensions,
+  anyio,
+  distro,
+  sniffio,
+  aiohttp,
+  httpx-aiohttp,
 
   # optional dependencies
-  fastapi,
-  gitignore-parser,
-  openapi-spec-validator,
-  prance,
-  safetensors,
-  tabulate,
+  datasets,
+  numpy,
+  requests,
+  tiktoken,
+  # tinker -- not packaged yet
   torch,
-  tqdm,
+  transformers,
+  wandb,
+
+  # tests
+  dirty-equals,
+  pytest-asyncio,
+  pytestCheckHook,
+  respx,
+  time-machine,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fireworks-ai";
-  version = "0.19.20";
+  version = "1.2.0-alpha.71";
   pyproject = true;
+  __structuredAttrs = true;
+  strictDeps = true;
 
-  # no source available
-  src = fetchPypi {
-    pname = "fireworks_ai";
-    inherit version;
-    hash = "sha256-zK8lO+vFnMEPPl79QGfqPdemZT7kQdCqAPiCrcXdqYQ=";
+  src = fetchFromGitHub {
+    owner = "fw-ai-external";
+    repo = "python-sdk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-N5JjcYa3dRh1JTRjOIDpC8wykYzdj1rrMcU49UvWF7w=";
   };
 
-  build-system = [
-    pdm-backend
-  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.26.3" "hatchling>=1.26.3"
+  '';
 
-  pythonRelaxDeps = [
-    "attrs"
-    "protobuf"
+  build-system = [
+    hatchling
+    hatch-fancy-pypi-readme
   ];
 
   dependencies = [
-    asyncstdlib-fw
-    betterproto-fw
-    googleapis-common-protos
-    grpcio
-    grpclib
+    aiohttp
+    anyio
+    distro
     httpx
-    httpx
-    httpx-sse
-    httpx-ws
-    mmh3
-    openai
-    pillow
-    protobuf
+    httpx-aiohttp
     pydantic
-    python-dateutil
-    rich
-    toml
+    sniffio
     typing-extensions
   ];
 
   optional-dependencies = {
-    flumina = [
-      fastapi
-      gitignore-parser
-      openapi-spec-validator
-      prance
-      safetensors
-      tabulate
-      torch
-      tqdm
+    training-sdk = [
+      # tinker is not available in nixpkgs
+      requests
     ];
+    training = [
+      datasets
+      numpy
+      tiktoken
+      torch
+      transformers
+      wandb
+    ]
+    ++ finalAttrs.passthru.optional-dependencies.training-sdk;
   };
 
-  # no tests available
-  doCheck = false;
+  nativeCheckInputs = [
+    dirty-equals
+    pytest-asyncio
+    pytestCheckHook
+    respx
+    time-machine
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [
     "fireworks"
   ];
 
   meta = {
-    description = "Client library for the Fireworks.ai platform";
-    homepage = "https://pypi.org/project/fireworks-ai/";
+    description = "Client library for Fireworks.ai";
+    homepage = "https://github.com/fw-ai-external/python-sdk";
+    changelog = "https://github.com/fw-ai-external/python-sdk/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sarahec ];
   };
-}
+})
