From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diff-cover: 10.5.1 -> 10.6.0
Date: Wed, 21 Oct 2026 14:01:37 +0000
Message-ID: <576855.patch.b0b73319da32@nixpkgs.nixlore.dev>
In-Reply-To: <576855@nixpkgs.nixlore.dev>
References: <576855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576855/commits/b0b73319da320fdc2b44111e7a580c9b58a422e3
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Bachmann1234/diff_cover/releases/tag/v10.6.0

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 .../python-modules/diff-cover/default.nix     | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/diff-cover/default.nix b/pkgs/development/python-modules/diff-cover/default.nix
index cd0f94c3d789..56c4c4e0d005 100644
--- a/pkgs/development/python-modules/diff-cover/default.nix
+++ b/pkgs/development/python-modules/diff-cover/default.nix
@@ -3,10 +3,9 @@
   buildPythonPackage,
   chardet,
   fetchPypi,
+  hatchling,
   jinja2,
-  jinja2-pluralize,
   pluggy,
-  poetry-core,
   pycodestyle,
   pyflakes,
   pygments,
@@ -19,26 +18,28 @@
 
 buildPythonPackage rec {
   pname = "diff-cover";
-  version = "10.5.1";
+  version = "10.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "diff_cover";
     inherit version;
-    hash = "sha256-8clBfGIRHkCoHEgsaSxc3RMf+TMXuqmTBEyykZEuu6M=";
+    hash = "sha256-jRGU37U39wSArJfJxF3UByHPTDJsmQP76ZfbZ6TbYZU=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     chardet
     jinja2
-    jinja2-pluralize
     pluggy
     pygments
-    tomli
   ];
 
+  optional-dependencies = {
+    toml = [ tomli ];
+  };
+
   nativeCheckInputs = [
     pycodestyle
     pyflakes
@@ -48,16 +49,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # Tests check for flake8
-    "file_does_not_exist"
-    # Comparing console output doesn't work reliable
-    "console"
-    # Assertion failure
-    "test_html_with_external_css"
-    "test_style_defs"
-  ];
-
   pythonImportsCheck = [ "diff_cover" ];
 
   meta = {
@@ -66,5 +57,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/Bachmann1234/diff_cover/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dzabraev ];
+    mainProgram = "diff-cover";
   };
 }
