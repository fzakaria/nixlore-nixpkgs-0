From: "Fang-Pen Lin" <hello@fangpenlin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.beanhub-cli: 3.0.1 -> 3.3.1
Date: Sun, 20 Sep 2026 23:09:25 +0000
Message-ID: <565366.patch.c4f07fa44a34@nixpkgs.nixlore.dev>
In-Reply-To: <565366@nixpkgs.nixlore.dev>
References: <565366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565366/commits/c4f07fa44a34d9ef47e2d6c5e1ee90d45ea53a17
X-GitHub-Login: fangpenlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes Hydra build with Rich 15 (from rich.logging import Console).
https://github.com/LaunchPlatform/beanhub-cli/releases/tag/3.3.1

Resolves #561941

Assisted-by: Cursor Grok 4.6
Co-authored-by: Cursor <cursoragent@cursor.com>
---
 .../python-modules/beanhub-cli/default.nix    | 28 +++++++++++++++++--
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/beanhub-cli/default.nix b/pkgs/development/python-modules/beanhub-cli/default.nix
index 6482c98427cc..d2165737162e 100644
--- a/pkgs/development/python-modules/beanhub-cli/default.nix
+++ b/pkgs/development/python-modules/beanhub-cli/default.nix
@@ -3,16 +3,22 @@
   fetchFromGitHub,
   buildPythonPackage,
   hatchling,
+  pyprojectVersionPatchHook,
 
   # dependencies
   beancount-black,
+  beancount-data,
+  beancount-exporter,
   beancount-parser,
+  beanhub-extract,
   beanhub-forms,
   beanhub-import,
   beanhub-inbox,
   click,
   fastapi,
+  fastapi-mcp,
   jinja2,
+  orjson,
   pydantic-settings,
   pydantic,
   pyyaml,
@@ -39,29 +45,40 @@
 
 buildPythonPackage rec {
   pname = "beanhub-cli";
-  version = "3.0.1";
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LaunchPlatform";
     repo = "beanhub-cli";
     tag = version;
-    hash = "sha256-hreVGsptCGW6L3rj6Ec8+lefZWpQ4tZtUEJI+NxTO7w=";
+    hash = "sha256-rac2qu9kqiflQjGASnJtoLEAKP4rEtC0yCntrqNa0cs=";
   };
 
-  pythonRelaxDeps = [ "rich" ];
+  pythonRelaxDeps = [
+    "httpx"
+    "rich"
+  ];
+
+  # Tag 3.3.1 left pyproject.toml at 3.3.0
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   build-system = [ hatchling ];
 
   dependencies = [
     beancount-black
+    beancount-data
+    beancount-exporter
     beancount-parser
+    beanhub-extract
     beanhub-forms
     beanhub-import
     beanhub-inbox
     click
     fastapi
+    fastapi-mcp
     jinja2
+    orjson
     pydantic
     pydantic-settings
     pyyaml
@@ -99,6 +116,11 @@ buildPythonPackage rec {
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
+  disabledTestPaths = [
+    # Requires pytest-benchmark
+    "tests/benchmark"
+  ];
+
   pythonImportsCheck = [ "beanhub_cli" ];
 
   meta = {
