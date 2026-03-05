From: "miruku" <miruku@miruku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.archinfo: 9.2.154 -> 9.2.204
Date: Thu, 05 Mar 2026 12:05:52 +0000
Message-ID: <496866.patch.3c470be58b68@nixpkgs.nixlore.dev>
In-Reply-To: <496866@nixpkgs.nixlore.dev>
References: <496866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496866/commits/3c470be58b6832ee84edfd7671da3148a186a838
X-GitHub-Login: misaka18931
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/archinfo/default.nix       | 56 ++++++++++++++++---
 1 file changed, 49 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
index 6a047838ef0b..1be02b0ecd7e 100644
--- a/pkgs/development/python-modules/archinfo/default.nix
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -1,30 +1,69 @@
 {
   lib,
-  backports-strenum,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
   pythonOlder,
   setuptools,
+  backports-strenum,
+  pypcode,
+  # check inputs
+  pytestCheckHook,
+  pytest,
+  pytest-xdist,
+  # docs
+  sphinxHook,
+  furo,
+  myst-parser,
+  sphinx,
+  sphinx-autodoc-typehints,
 }:
 
 buildPythonPackage rec {
   pname = "archinfo";
-  version = "9.2.154";
+  version = "9.2.204";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "archinfo";
     tag = "v${version}";
-    hash = "sha256-Vks7Rjd8x2zeHnJPs0laH56S4b8pnR1cK82SpK+XOgE=";
+    hash = "sha256-/6hoY34hUZtB0SazpZe7CEfoWQoLxgtszMjbY1jw4fM=";
   };
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  dependencies = lib.optionals (pythonOlder "3.11") [ backports-strenum ];
+
+  optional-dependencies = {
+    pcode = [ pypcode ];
+  };
+
+  nativeBuildInputs = [
+    sphinxHook
+    furo
+    myst-parser
+    sphinx
+    sphinx-autodoc-typehints
+  ];
+
+  sphinxBuilders = [
+    "html"
+    "man"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest
+    pytest-xdist
+  ];
 
   pythonImportsCheck = [ "archinfo" ];
 
@@ -32,6 +71,9 @@ buildPythonPackage rec {
     description = "Classes with architecture-specific information";
     homepage = "https://github.com/angr/archinfo";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      misaka18931
+    ];
   };
 }
