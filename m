From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sca2d: 0.2.2 -> 0.4.0
Date: Tue, 29 Sep 2026 19:55:03 +0000
Message-ID: <568363.patch.1e009521ab3e@nixpkgs.nixlore.dev>
In-Reply-To: <568363@nixpkgs.nixlore.dev>
References: <568363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568363/commits/1e009521ab3e4161f79ec360804fc43d0ac5bf6f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sca2d/package.nix | 46 ++++++++++++-------------------
 1 file changed, 17 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/sc/sca2d/package.nix b/pkgs/by-name/sc/sca2d/package.nix
index f18a765769c2..4b532761f407 100644
--- a/pkgs/by-name/sc/sca2d/package.nix
+++ b/pkgs/by-name/sc/sca2d/package.nix
@@ -1,47 +1,35 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitLab,
-  fetchFromGitHub,
 }:
-let
-  python = python3.override {
-    packageOverrides = self: super: {
-      lark010 = super.lark.overridePythonAttrs (old: rec {
-        version = "0.10.0";
-
-        src = fetchFromGitHub {
-          owner = "lark-parser";
-          repo = "lark";
-          tag = version;
-          sha256 = "sha256-ctdPPKPSD4weidyhyj7RCV89baIhmuxucF3/Ojx1Efo=";
-        };
-
-        patches = [ ];
-
-        disabledTestPaths = [ "tests/test_nearley/test_nearley.py" ];
-      });
-    };
-    self = python;
-  };
-in
-python.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "sca2d";
-  version = "0.2.2";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "bath_open_instrumentation_group";
     repo = "sca2d";
     tag = "v${version}";
-    hash = "sha256-p0Bv8jcnjcOLBAXN5A4GspSIEG4G4NPA4o0aEtwe/LU=";
+    hash = "sha256-fXZndNkG8JtPfK1smNoCjUdxLGYMuNpYUoyQOfLelrs=";
   };
 
-  build-system = with python.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ hatchling ];
 
-  dependencies = with python.pkgs; [
-    lark010
+  dependencies = with python3Packages; [
+    lark
     colorama
+    pygments
+    jinja2
+    markdown
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # Requires network access to clone the OpenFlexure Microscope repository
+    "tests/integration_test.py"
   ];
 
   pythonImportsCheck = [ "sca2d" ];
