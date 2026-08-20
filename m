From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.typed-argparse: 0.3.1-unstable-2025-05-09 -> 0.3.1-unstable-2026-08-20
Date: Thu, 20 Aug 2026 11:42:45 +0000
Message-ID: <554671.patch.a811d13eef66@nixpkgs.nixlore.dev>
In-Reply-To: <554671@nixpkgs.nixlore.dev>
References: <554671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554671/commits/a811d13eef66fedcc7cd481d6799b4e5d4964bc7
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/typed-argparse/typed-argparse/compare/989887701c5b4e8c835fac60d6124a9efa557e6f...f0e6f8995dfe45a3c9b5484b2806e3194397a1bf

Notably, this adds official support for Python 3.14, and means the
Nixpkgs packaging can run the full test suite again.
---
 .../python-modules/typed-argparse/default.nix | 33 +++----------------
 1 file changed, 5 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
index 5b3fe21438fe..ca0a1828b246 100644
--- a/pkgs/development/python-modules/typed-argparse/default.nix
+++ b/pkgs/development/python-modules/typed-argparse/default.nix
@@ -2,26 +2,25 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
-  setuptools,
+  hatchling,
   typing-extensions,
   pytestCheckHook,
   pytest-cov-stub,
 }:
 buildPythonPackage {
   pname = "typed-argparse";
-  version = "0.3.1-unstable-2025-05-09";
+  version = "0.3.1-unstable-2026-08-20";
 
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "typed-argparse";
     repo = "typed-argparse";
-    rev = "989887701c5b4e8c835fac60d6124a9efa557e6f";
-    hash = "sha256-RgOHIjODBacZdUMCrazZxhQerHtZrNO0BBXPkWPN47o=";
+    rev = "f0e6f8995dfe45a3c9b5484b2806e3194397a1bf";
+    hash = "sha256-uXL4NCgH2lnoH+cCJXmpeI/YiqZPiKo5Gx48mYtBz0A=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [ typing-extensions ];
 
@@ -30,28 +29,6 @@ buildPythonPackage {
     pytest-cov-stub
   ];
 
-  # The test suite checks for exact output in a way that seems fragile to
-  # cosmetic changes in Python's argparse output, and means some tests fail on
-  # more recent releases.  Disable the affected tests while we're waiting for
-  # upstream fixes.
-  #
-  # https://github.com/typed-argparse/typed-argparse/pull/82
-  # https://github.com/typed-argparse/typed-argparse/issues/84
-  disabledTests =
-    lib.optionals (pythonAtLeast "3.14") [
-      "test_nargs_with_choices__literal_illegal_default"
-      "test_nargs_with_choices__enum_illegal_default"
-      "test_bindings_check"
-      "test_check_reserved_names"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.13") [
-      "test_dynamic_choices"
-      "test_literal__basics"
-      "test_enum__basics[False]"
-      "test_enum__basics[True]"
-      "test_subparsers_common_args__subparser_after_positional"
-    ];
-
   pythonImportsCheck = [ "typed_argparse" ];
 
   meta = {
