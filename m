From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jiratui: 1.12.0 -> 1.18.0
Date: Sun, 08 Nov 2026 00:17:28 +0000
Message-ID: <584766.patch.2f62537a831e@nixpkgs.nixlore.dev>
In-Reply-To: <584766@nixpkgs.nixlore.dev>
References: <584766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584766/commits/2f62537a831ef4c71698f7b9a7e7d9226a45641e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jiratui/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
index 3ffd4d3d911e..08b610926095 100644
--- a/pkgs/by-name/ji/jiratui/package.nix
+++ b/pkgs/by-name/ji/jiratui/package.nix
@@ -3,23 +3,24 @@
   python3Packages,
   fetchFromGitHub,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "jiratui";
-  version = "1.12.0";
+  version = "1.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "whyisdifficult";
     repo = "jiratui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c+ycttouo6LZr1jaJ9lrS2aAODfsTRNhxyL4o4nqc/c=";
+    hash = "sha256-pjPk3xPOv/dQd/3YArIg1zEUNuCVyYoGk/2iMQVQ+UE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.2,<0.10.0" "uv_build>=0.9.2"
+      --replace-fail "uv_build>=0.12.5,<0.13.0" "uv_build>=0.12.5"
   '';
 
   build-system = with python3Packages; [
@@ -38,6 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       python-dateutil
       python-json-logger
       pyyaml
+      questionary
       textual
       textual-autocomplete
       textual-image
@@ -48,13 +50,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "click"
-    "marklas"
-    # upstream wants puremagic >= 2.2.0 but only uses puremagic.magic_string,
-    # which is compatible with 1.x; drop once puremagic >= 2.2.0 lands
-    "puremagic"
-    "pydantic-settings"
     "python-json-logger"
     "textual-image"
+    # Unused dependency: https://github.com/whyisdifficult/jiratui/pull/402
+    "urllib3"
   ];
 
   pythonImportsCheck = [
@@ -62,8 +61,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
   versionCheckProgramArg = "version";
+  # --version creates config dir, but versionCheckHook swallows env by default.
+  versionCheckKeepEnvironment = [ "HOME" ];
 
   meta = {
     description = "A Textual User Interface for interacting with Atlassian Jira from your shell";
