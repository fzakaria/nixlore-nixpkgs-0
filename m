From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pipdeptree: 2.30.0 -> 3.1.0
Date: Wed, 10 Jun 2026 22:43:15 +0000
Message-ID: <530533.patch.51599c162df4@nixpkgs.nixlore.dev>
In-Reply-To: <530533@nixpkgs.nixlore.dev>
References: <530533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530533/commits/51599c162df4dce28a19608013e8b1ebe65a3ec6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/pipdeptree/compare/2.30.0...3.1.0
---
 .../python-modules/pipdeptree/default.nix     | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index 5e5d8dd7e8f4..c9a977fdd914 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -2,27 +2,28 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  diff-cover,
   graphviz,
   hatchling,
   hatch-vcs,
   packaging,
-  pytest-mock,
+  pip-requirements-parser,
   pytestCheckHook,
-  pip,
+  pytest-mock,
+  pytest-subprocess,
+  rich,
   virtualenv,
 }:
 
 buildPythonPackage rec {
   pname = "pipdeptree";
-  version = "2.30.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "pipdeptree";
     tag = version;
-    hash = "sha256-nDCd4Bk5P65+fnFM/kC3cbfPanj5P35/bta86/E65i0=";
+    hash = "sha256-poUults9ev+5aryrZPxnxF/X9u0iivnlc1ceLxB7dys=";
   };
 
   build-system = [
@@ -30,18 +31,21 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
-  dependencies = [
-    pip
-    packaging
-  ];
+  dependencies = [ packaging ];
 
   optional-dependencies = {
     graphviz = [ graphviz ];
+    index = [
+      # nab-index # Unstable + not packaged yet
+      # nab-python # Same
+      pip-requirements-parser
+    ];
+    rich = [ rich ];
   };
 
   nativeCheckInputs = [
-    diff-cover
     pytest-mock
+    pytest-subprocess
     pytestCheckHook
     virtualenv
   ]
