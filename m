From: "takeaship" <spiral.spirit.spider@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apm-cli: 0.21.0 -> 0.29.0
Date: Mon, 31 Aug 2026 13:54:51 +0000
Message-ID: <558404.patch.bc53125e25b1@nixpkgs.nixlore.dev>
In-Reply-To: <558404@nixpkgs.nixlore.dev>
References: <558404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558404/commits/bc53125e25b15c2c435348fc638ab8a21772e613
X-GitHub-Login: takeaship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5.4)
Assisted-by: OpenAI Codex (GPT-5.6-sol)
Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ap/apm-cli/package.nix | 36 +++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ap/apm-cli/package.nix b/pkgs/by-name/ap/apm-cli/package.nix
index 4730ddb4720a..23d53fde4dbc 100644
--- a/pkgs/by-name/ap/apm-cli/package.nix
+++ b/pkgs/by-name/ap/apm-cli/package.nix
@@ -2,11 +2,12 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "apm-cli";
-  version = "0.21.0";
+  version = "0.29.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,14 +16,21 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "microsoft";
     repo = "apm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wotyqsg/1nbjttMk+4wpGK76+kaL7j6oMH61NwsTuNc=";
+    hash = "sha256-0aVqPRRaVjV3qoE+Fh3L98HUmBlAtu3pMiTSxVDj4Ak=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '"llm-github-models>=0.1.0",' ""
+    # The wheel does not include scripts/, so RuntimeManager's
+    # repository-relative fallback does not work after installation.
+    substituteInPlace src/apm_cli/runtime/manager.py \
+      --replace-fail 'repo_root = current_file.parent.parent.parent.parent  # Go up to repo root' 'repo_root = Path("${placeholder "out"}/share/apm-cli")'
   '';
 
+  pythonRemoveDeps = [
+    # Not packaged in nixpkgs.
+    "llm-github-models"
+  ];
+
   build-system = with python3Packages; [
     setuptools
   ];
@@ -33,8 +41,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     filelock
     gitpython
     llm
-    # Not in nixpkgs and the game is not worth the candle for this package.
-    # llm-github-models
     python-frontmatter
     pyyaml
     requests
@@ -42,8 +48,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rich-click
     ruamel-yaml
     toml
-    tomli
+    tomlkit
+    truststore
     watchdog
+    websockets
   ];
 
   optional-dependencies = with python3Packages; {
@@ -51,12 +59,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pyinstaller
     ];
     dev = [
+      hypothesis
       jsonschema
       mypy
+      # Not packaged in nixpkgs.
+      # mutmut
       pylint
       pytest
       pytest-cov
-      pytest-split
+      # Not packaged in nixpkgs.
+      # pytest-split
       pytest-xdist
       ruff
     ];
@@ -66,12 +78,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "apm_cli"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
   meta = {
     description = "Agent Package Manager";
     homepage = "https://github.com/microsoft/apm";
     changelog = "https://github.com/microsoft/apm/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ drupol ];
-    mainProgram = "apm-cli";
+    mainProgram = "apm";
   };
 })
