From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python3.pkgs.pymorphy3: modernize attributes
Date: Wed, 22 Oct 2025 08:57:05 +0000
Message-ID: <454488.patch.1b8b13db3812@nixpkgs.nixlore.dev>
In-Reply-To: <454488@nixpkgs.nixlore.dev>
References: <454488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454488/commits/1b8b13db3812f81bb571840746944d509a348936
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy3/default.nix      | 30 +++++++++++++++----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pymorphy3/default.nix b/pkgs/development/python-modules/pymorphy3/default.nix
index b0a319fc7b2b..2dae40f22cb5 100644
--- a/pkgs/development/python-modules/pymorphy3/default.nix
+++ b/pkgs/development/python-modules/pymorphy3/default.nix
@@ -2,18 +2,25 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  click,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   dawg-python,
   docopt,
-  pytestCheckHook,
   pymorphy3-dicts-ru,
   pymorphy3-dicts-uk,
+
+  # tests
+  pytestCheckHook,
+  click,
 }:
 
 buildPythonPackage rec {
   pname = "pymorphy3";
   version = "2.0.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "no-plagiarism";
@@ -22,16 +29,27 @@ buildPythonPackage rec {
     hash = "sha256-Ula2OQ80dcGeMlXauehXnlEkHLjjm4jZn39eFNltbEA=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     dawg-python
     docopt
     pymorphy3-dicts-ru
     pymorphy3-dicts-uk
   ];
 
-  optional-dependencies.CLI = [ click ];
+  optional-dependencies = {
+    CLI = [
+      click
+    ];
+  };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.CLI;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "pymorphy3" ];
 
