From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/48] python: enable editable tests for cross compilation
Date: Mon, 12 Oct 2026 05:03:07 +0000
Message-ID: <573073.patch.b29fb45ec831@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/b29fb45ec8314bb70b633f255500e7f02fba386d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6-Astra xhigh
---
 pkgs/development/interpreters/python/editable.nix |  3 ++-
 pkgs/development/interpreters/python/tests.nix    | 10 ++++++----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/editable.nix b/pkgs/development/interpreters/python/editable.nix
index 102a31ac1d4c..05ccac3573c1 100644
--- a/pkgs/development/interpreters/python/editable.nix
+++ b/pkgs/development/interpreters/python/editable.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   lib,
   hatchling,
+  python,
   tomli-w,
 }:
 {
@@ -81,7 +82,7 @@ buildPythonPackage (
     pyproject = true;
 
     unpackPhase = ''
-      python -c "import json, os, tomli_w; attrs = json.load(open(os.environ['NIX_ATTRS_JSON_FILE'], 'r')); print(tomli_w.dumps(attrs['pyprojectContents']))" > pyproject.toml
+      ${python.executable} -c "import json, os, tomli_w; attrs = json.load(open(os.environ['NIX_ATTRS_JSON_FILE'], 'r')); print(tomli_w.dumps(attrs['pyprojectContents']))" > pyproject.toml
       echo 'import os.path, sys; sys.path.insert(0, os.path.expandvars("${root}"))' > _${pname}.pth
     '';
 
diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 8872fa533440..ef4d80121352 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -148,7 +148,7 @@ let
   # Test editable package support
   editableTests =
     let
-      testPython = python.override {
+      testPython = python.pythonOnBuildForHost.override {
         self = testPython;
         packageOverrides = pyfinal: pyprev: {
           # An editable package with a script that loads our mutable location
@@ -165,7 +165,8 @@ let
       };
 
     in
-    {
+    # mkPythonEditablePackage builds wheels with Hatchling.
+    lib.optionalAttrs (!testPython.pkgs.hatchling.disabled) {
       editable-script =
         runCommand "editable-test"
           {
@@ -180,7 +181,7 @@ let
             EOF
 
             test "$(my-script)" == "hello mutable"
-            test "$(python -c 'import sys; print(sys.path[1])')" == "$NIX_BUILD_TOP/src"
+            test "$(${testPython.executable} -c 'import sys; print(sys.path[1])')" == "$NIX_BUILD_TOP/src"
 
             touch $out
           '';
@@ -369,6 +370,7 @@ let
 
 in
 overrideTests
+// editableTests
 // lib.optionalAttrs (stdenv.hostPlatform == stdenv.buildPlatform) (
-  environmentTests // integrationTests // condaTests // editableTests
+  environmentTests // integrationTests // condaTests
 )
