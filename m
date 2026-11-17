From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.isort: 8.0.1 -> 9.0.2
Date: Tue, 17 Nov 2026 09:42:50 +0000
Message-ID: <589427.patch.939eae5d7292@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/939eae5d729217e90870595d174e75a32047d8bc
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isort/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
index 6d404805eb06..df1bed8f9990 100644
--- a/pkgs/development/python-modules/isort/default.nix
+++ b/pkgs/development/python-modules/isort/default.nix
@@ -2,32 +2,41 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  black,
   colorama,
   hatchling,
+  hatch-mypyc,
   hatch-vcs,
   hypothesis,
+  mypy-extensions,
   pylama,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "isort";
-  version = "8.0.1";
+  version = "9.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "isort";
     tag = version;
-    hash = "sha256-adEAWbRY+bCji4TfnS8W5p5KvuSjmLQrqhi+n8mSQPA=";
+    hash = "sha256-y0Uh2OU3aVrHwyXsdAWpZBYW1qhItzTMTVA46wvNawU=";
   };
 
   build-system = [
     hatchling
+    hatch-mypyc
     hatch-vcs
   ];
 
+  dependencies = [
+    mypy-extensions
+  ];
+
   nativeCheckInputs = [
+    black
     colorama
     hypothesis
     pylama
@@ -73,8 +82,6 @@ buildPythonPackage rec {
     "test_value_assignment_list"
     # profiles not available
     "test_isort_supports_shared_profiles_issue_970"
-    # https://github.com/PyCQA/isort/issues/2234
-    "test_isort_should_warn_on_empty_custom_config_issue_1433"
   ];
 
   meta = {
