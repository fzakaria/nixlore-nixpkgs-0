From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16
Date: Tue, 07 Apr 2026 11:27:20 +0000
Message-ID: <507572.patch.586c2d76acc2@nixpkgs.nixlore.dev>
In-Reply-To: <507572@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572/commits/586c2d76acc291a10f558e35a9ca65f919d25565
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-lxml/default.nix     | 52 ++++++++++++++-----
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 43 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
index 5a00863f96b3..139e3afc813c 100644
--- a/pkgs/development/python-modules/types-lxml/default.nix
+++ b/pkgs/development/python-modules/types-lxml/default.nix
@@ -1,17 +1,23 @@
 {
   lib,
+  basedpyright,
   beautifulsoup4,
   buildPythonPackage,
   cssselect,
   fetchFromGitHub,
+  fetchpatch2,
   html5lib,
   hypothesis,
   lxml,
   mypy,
   pdm-backend,
   pook,
+  pyrefly,
   pyright,
   pytestCheckHook,
+  pytest-revealtype-injector,
+  rnc2rng,
+  ty,
   typeguard,
   types-html5lib,
   typing-extensions,
@@ -20,16 +26,33 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-lxml";
-  version = "2026.01.01";
+  version = "2026.02.16";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "abelcheung";
     repo = "types-lxml";
     tag = finalAttrs.version;
-    hash = "sha256-odkIwuh2VxDliRd6cPTCBSz19zxIBOBlVN0Sisngkn0=";
+    hash = "sha256-bjJnVBFLjkuM/czbsEAcwWGbiuTyr9nyx9TCVLn/U+Y=";
   };
 
+  patches = [
+    # Support mypy 1.20
+    # https://github.com/abelcheung/types-lxml/pull/127
+    (fetchpatch2 {
+      url = "https://github.com/attilaolah/types-lxml/commit/b86b6cd719eb3ddb1267d1e0a3d6b1f3e4a51ec0.patch?full_index=1";
+      hash = "sha256-GFyZZbwctGn2n6pxBS8u77mOFsgRp7mxg35vLwTeoT4=";
+    })
+    # Support pyright 1.1.410 and basedpyright 1.39.8
+    # https://github.com/abelcheung/types-lxml/pull/128
+    (fetchpatch2 {
+      url = "https://github.com/attilaolah/types-lxml/commit/19b328abbb00820e4bb37d2cdc149ac4677c490b.patch?full_index=1";
+      hash = "sha256-lTwo/iXtRHXUBOlazWlLJJisOeNVmP7nvZ0i8kCYJew=";
+      excludes = [ "pyproject.toml" ];
+    })
+  ];
+
   pythonRelaxDeps = [ "beautifulsoup4" ];
 
   build-system = [ pdm-backend ];
@@ -47,12 +70,17 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    basedpyright
     beautifulsoup4
     html5lib
     hypothesis
     lxml
     pook
+    pyrefly
     pytestCheckHook
+    pytest-revealtype-injector
+    rnc2rng
+    ty
     typeguard
     urllib3
   ]
@@ -60,28 +88,28 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "lxml-stubs" ];
 
+  pytestFlags = [
+    "--revealtype-mypy-config=tests/mypy.ini"
+    "--revealtype-pyrefly-config=tests/pyrefly.toml"
+    # Upstream disables ty during runtime tests, see:
+    # https://github.com/abelcheung/types-lxml/issues/104
+    "--revealtype-disable-adapter=ty"
+  ];
+
   # there may only be one conftest.py
   preCheck = ''
     rm -r tests/static
     mv tests/runtime/* tests/
     rmdir tests/runtime
     substituteInPlace tests/conftest.py \
-      --replace-fail '"pytest-revealtype-injector",' "" \
       --replace-fail 'runtime.register_strategy' 'tests.register_strategy'
   '';
 
   disabledTests = [
-    "test_single_ns_all_tag_2"
-    "test_default_ns"
-    # Tests require network access
-    "TestRelaxNGInput"
-    "TestXmldtdid"
-    "TestIddict"
-    "TestParseid"
-    # BaseExceptionGroup: Hypothesis found 5 distinct failures. (5 sub-exceptions)
+    # BaseExceptionGroup: Hypothesis found multiple distinct failures.
+    "test_index_arg_bad_1"
     "test_start_arg_bad_1"
     "test_stop_arg_bad_1"
-    "test_index_arg_bad_1"
   ];
 
   meta = {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe721e72da92..f16a6d12778a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21775,7 +21775,9 @@ self: super: with self; {
 
   types-jsonschema = callPackage ../development/python-modules/types-jsonschema { };
 
-  types-lxml = callPackage ../development/python-modules/types-lxml { };
+  types-lxml = callPackage ../development/python-modules/types-lxml {
+    inherit (pkgs) basedpyright pyrefly;
+  };
 
   types-markdown = callPackage ../development/python-modules/types-markdown { };
 
