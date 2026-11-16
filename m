From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.perplexityai: 0.42.0 -> 0.46.1
Date: Mon, 16 Nov 2026 18:41:45 +0000
Message-ID: <589119.patch.e61d97312f2b@nixpkgs.nixlore.dev>
In-Reply-To: <589119@nixpkgs.nixlore.dev>
References: <589119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589119/commits/e61d97312f2b2a308fa5af4eb9239c87627debac
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped the [build-system] table, so use setuptools.

Assisted-by: Devin SWE2
---
 .../python-modules/perplexityai/default.nix   | 47 ++++++-------------
 1 file changed, 14 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/perplexityai/default.nix b/pkgs/development/python-modules/perplexityai/default.nix
index 6e7f1ec1e084..51282fb0c02c 100644
--- a/pkgs/development/python-modules/perplexityai/default.nix
+++ b/pkgs/development/python-modules/perplexityai/default.nix
@@ -4,55 +4,44 @@
   fetchFromGitHub,
 
   # build-system
-  hatch-fancy-pypi-readme,
-  hatchling,
+  setuptools,
 
   # dependencies (incl. optional)
+  aiohttp,
   anyio,
   distro,
+  httpx-aiohttp,
   httpx,
   pydantic,
   sniffio,
   typing-extensions,
-  aiohttp,
-  httpx-aiohttp,
 
   # tests
-  pyright,
-  mypy,
-  respx,
-  pytest,
-  pytest-asyncio,
-  ruff,
-  time-machine,
-  nox,
   dirty-equals,
-  importlib-metadata,
-  rich,
-  pytest-xdist,
+  pytest-asyncio,
+  pytestCheckHook,
+  respx,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "perplexityai";
-  version = "0.42.0";
+  version = "0.46.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "perplexityai";
     repo = "perplexity-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/JXcWvKTspVSoRrnHYoyhjZQsOaMZE/Xj1lVI3JKyTQ=";
+    hash = "sha256-+lX9vG2/a7OMzSyePMXDCm3ymf5DIdGhrMDHBynfAi0=";
   };
 
-  # Can't use pythonRelaxDeps as this is a version lock in the build system
+  # The license classifier conflicts with the SPDX license expression
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"hatchling==1.26.3"' '"hatchling"'
+    sed -i '/License :: OSI Approved/d' pyproject.toml
   '';
 
   build-system = [
-    hatch-fancy-pypi-readme
-    hatchling
+    setuptools
   ];
 
   dependencies = [
@@ -72,18 +61,10 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
-    pyright
-    mypy
-    respx
-    pytest
-    pytest-asyncio
-    ruff
-    time-machine
-    nox
     dirty-equals
-    importlib-metadata
-    rich
-    pytest-xdist
+    pytest-asyncio
+    pytestCheckHook
+    respx
   ]
   ++ finalAttrs.passthru.optional-dependencies.aiohttp;
 
