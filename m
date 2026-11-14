From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amoco: 2.9.8 -> 2.9.11
Date: Sat, 14 Nov 2026 14:31:14 +0000
Message-ID: <588202.patch.e88b42aee52b@nixpkgs.nixlore.dev>
In-Reply-To: <588202@nixpkgs.nixlore.dev>
References: <588202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588202/commits/e88b42aee52b01d302c6ad81c63246addb549555
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bdcht/amoco/releases/tag/vv2.9.11
---
 pkgs/by-name/am/amoco/package.nix | 34 +++++++++++++++----------------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/am/amoco/package.nix b/pkgs/by-name/am/amoco/package.nix
index 6cdc661b65c0..edfacc8f89bd 100644
--- a/pkgs/by-name/am/amoco/package.nix
+++ b/pkgs/by-name/am/amoco/package.nix
@@ -6,26 +6,35 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "amoco";
-  version = "2.9.8";
+  version = "2.9.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdcht";
     repo = "amoco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3+1ssFyU7SKFJgDYBQY0kVjmTHOD71D2AjnH+4bfLXo=";
+    hash = "sha256-gqnlhJ7aDlRxMOcdWjMPIRvZ56Fs8IKIehnmIiVjJZc=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"pytest-runner",' ""
+  '';
+
+  pythonRelaxDeps = [
+    "grandalf"
+    "crysp"
   ];
 
+  build-system = with python3.pkgs; [ setuptools ];
+
   dependencies = with python3.pkgs; [
     blessed
     click
     crysp
     grandalf
     pyparsing
+    rich
     tqdm
     traitlets
   ];
@@ -41,19 +50,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ];
   };
 
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "'pytest-runner'," ""
-  '';
-
-  pythonRelaxDeps = [
-    "grandalf"
-    "crysp"
-  ];
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
   pythonImportsCheck = [
     "amoco"
@@ -66,9 +63,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Tool for analysing binaries";
-    mainProgram = "amoco";
     homepage = "https://github.com/bdcht/amoco";
+    changelog = "https://github.com/bdcht/amoco/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "amoco";
   };
 })
