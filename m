From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: patch python package versions
Date: Fri, 30 Oct 2026 22:25:39 +0000
Message-ID: <581161.patch.a9ad8d14e71d@nixpkgs.nixlore.dev>
In-Reply-To: <581161@nixpkgs.nixlore.dev>
References: <581161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581161/commits/a9ad8d14e71d004e3a125a96f81c4a50c28b0016
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: gpt-6.1-sol, gpt-6.0-luna (Codex, high)
---
 .../python-modules/cinemagoer/default.nix         |  3 +++
 .../json-schema-for-humans/default.nix            |  3 +++
 .../python-modules/planetary-computer/default.nix |  3 +++
 .../python-modules/pydiffx/default.nix            |  2 ++
 pkgs/development/python-modules/pyfcm/default.nix |  5 +++++
 .../python-modules/python-tsp/default.nix         |  3 +++
 .../python-modules/quantulum3/default.nix         |  5 +++++
 .../python-modules/sharp-aquos-rc/default.nix     |  6 ++++++
 .../python-modules/stups-pierone/default.nix      | 11 +++++++----
 .../python-modules/stups-zign/default.nix         | 15 ++++++++++-----
 10 files changed, 47 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/cinemagoer/default.nix b/pkgs/development/python-modules/cinemagoer/default.nix
index c396fae1272d..aac2f2f3b6fa 100644
--- a/pkgs/development/python-modules/cinemagoer/default.nix
+++ b/pkgs/development/python-modules/cinemagoer/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  pyprojectVersionPatchHook,
   lxml,
   sqlalchemy,
   python,
@@ -26,6 +27,8 @@ buildPythonPackage {
 
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     lxml
     sqlalchemy
diff --git a/pkgs/development/python-modules/json-schema-for-humans/default.nix b/pkgs/development/python-modules/json-schema-for-humans/default.nix
index a974077e8830..d92bba5d55a0 100644
--- a/pkgs/development/python-modules/json-schema-for-humans/default.nix
+++ b/pkgs/development/python-modules/json-schema-for-humans/default.nix
@@ -9,6 +9,7 @@
   jinja2,
   markdown2,
   poetry-core,
+  pyprojectVersionPatchHook,
   pygments,
   pytestCheckHook,
   pytz,
@@ -30,6 +31,8 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     click
     dataclasses-json
diff --git a/pkgs/development/python-modules/planetary-computer/default.nix b/pkgs/development/python-modules/planetary-computer/default.nix
index 375d06d21c83..66d99d1d7318 100644
--- a/pkgs/development/python-modules/planetary-computer/default.nix
+++ b/pkgs/development/python-modules/planetary-computer/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pyprojectVersionPatchHook,
 
   # build-system
   setuptools,
@@ -41,6 +42,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   dependencies = [
     click
     packaging
diff --git a/pkgs/development/python-modules/pydiffx/default.nix b/pkgs/development/python-modules/pydiffx/default.nix
index 940f08682275..dde71258e357 100644
--- a/pkgs/development/python-modules/pydiffx/default.nix
+++ b/pkgs/development/python-modules/pydiffx/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
   sourceRoot = "${src.name}/python";
 
   postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail 'tag_build = .dev' 'tag_build ='
     substituteInPlace pydiffx/tests/testcases.py \
       --replace-fail "assertRaisesRegexp" "assertRaisesRegex"
   '';
diff --git a/pkgs/development/python-modules/pyfcm/default.nix b/pkgs/development/python-modules/pyfcm/default.nix
index 700dc4e722d8..b6d58b07a277 100644
--- a/pkgs/development/python-modules/pyfcm/default.nix
+++ b/pkgs/development/python-modules/pyfcm/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-lpSbb0DDXLHne062s7g27zRpvTuOHiqQkqGOtWvuWdI=";
   };
 
+  postPatch = ''
+    substituteInPlace pyfcm/__meta__.py \
+      --replace-fail '__version__ = "2.0.0"' '__version__ = "${version}"'
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/python-tsp/default.nix b/pkgs/development/python-modules/python-tsp/default.nix
index 7751fdc448d5..7ce0d116f527 100644
--- a/pkgs/development/python-modules/python-tsp/default.nix
+++ b/pkgs/development/python-modules/python-tsp/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   # Build system
   poetry-core,
+  pyprojectVersionPatchHook,
   # Dependencies
   numpy,
   requests,
@@ -41,6 +42,8 @@ buildPythonPackage rec {
       --replace-fail "poetry.masonry.api" "poetry.core.masonry.api"
   '';
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   nativeCheckInputs = [
     pytestCheckHook
     mock
diff --git a/pkgs/development/python-modules/quantulum3/default.nix b/pkgs/development/python-modules/quantulum3/default.nix
index 912aaa82c3d4..c463061da140 100644
--- a/pkgs/development/python-modules/quantulum3/default.nix
+++ b/pkgs/development/python-modules/quantulum3/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage {
     hash = "sha256-fHztPeTbMp1aYsj+STYWzHgwdY0Q9078qXpXxtA8pPs=";
   };
 
+  postPatch = ''
+    substituteInPlace quantulum3/__init__.py \
+      --replace-fail 'VERSION = (0, 9, 0)' 'VERSION = (0, 10, 0)'
+  '';
+
   propagatedBuildInputs = [
     inflect
     num2words
diff --git a/pkgs/development/python-modules/sharp-aquos-rc/default.nix b/pkgs/development/python-modules/sharp-aquos-rc/default.nix
index 178594e4483d..da6d46b4e299 100644
--- a/pkgs/development/python-modules/sharp-aquos-rc/default.nix
+++ b/pkgs/development/python-modules/sharp-aquos-rc/default.nix
@@ -20,6 +20,12 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ setuptools ];
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version = '0.3.3'" "version = '${version}'" \
+      --replace-fail "tarball/0.3.3" "tarball/${version}"
+  '';
+
   propagatedBuildInputs = [ pyyaml ];
 
   # No tests
diff --git a/pkgs/development/python-modules/stups-pierone/default.nix b/pkgs/development/python-modules/stups-pierone/default.nix
index d22d3cff3cd2..c3bb1a3ee28f 100644
--- a/pkgs/development/python-modules/stups-pierone/default.nix
+++ b/pkgs/development/python-modules/stups-pierone/default.nix
@@ -8,6 +8,7 @@
   stups-zign,
   pytestCheckHook,
   hypothesis,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-OypGYHfiFUfcUndylM2N2WfPnfXXJ4gvWypUbltYAYE=";
   };
 
+  postPatch = ''
+    substituteInPlace pierone/__init__.py \
+      --replace-fail "__version__ = '0.22'" "__version__ = '${version}'"
+  '';
+
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [ "stups-zign" ];
@@ -32,13 +38,10 @@ buildPythonPackage rec {
     stups-zign
   ];
 
-  preCheck = ''
-    export HOME=$TEMPDIR
-  '';
-
   nativeCheckInputs = [
     pytestCheckHook
     hypothesis
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "pierone" ];
diff --git a/pkgs/development/python-modules/stups-zign/default.nix b/pkgs/development/python-modules/stups-zign/default.nix
index 92f7be5c29ee..327c121bfb94 100644
--- a/pkgs/development/python-modules/stups-zign/default.nix
+++ b/pkgs/development/python-modules/stups-zign/default.nix
@@ -7,6 +7,7 @@
   stups-tokens,
   stups-cli-support,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
   isPy3k,
 }:
 
@@ -31,6 +32,11 @@ buildPythonPackage rec {
     })
   ];
 
+  postPatch = ''
+    substituteInPlace zign/__init__.py \
+      --replace-fail "__version__ = '2016.0.dev1'" "__version__ = '${version}'"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -38,11 +44,10 @@ buildPythonPackage rec {
     stups-cli-support
   ];
 
-  preCheck = "
-    export HOME=$TEMPDIR
-  ";
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   meta = {
     description = "OAuth2 token management command line utility";
