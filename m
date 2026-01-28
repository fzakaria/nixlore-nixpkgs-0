From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cytoolz: 1.0.1 -> 1.1.0
Date: Wed, 28 Jan 2026 18:11:29 +0000
Message-ID: <484805.patch.0049b7ecdc96@nixpkgs.nixlore.dev>
In-Reply-To: <484805@nixpkgs.nixlore.dev>
References: <484805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484805/commits/0049b7ecdc96d9aa57a731a8c93be52dd95b9361
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cytoolz/default.nix        | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/cytoolz/default.nix b/pkgs/development/python-modules/cytoolz/default.nix
index 7fb6f94d79be..6c0a27b2c2f7 100644
--- a/pkgs/development/python-modules/cytoolz/default.nix
+++ b/pkgs/development/python-modules/cytoolz/default.nix
@@ -2,46 +2,36 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPyPy,
   pytestCheckHook,
   cython,
   setuptools,
+  setuptools-git-versioning,
   toolz,
   python,
-  isPy27,
 }:
 
 buildPythonPackage rec {
   pname = "cytoolz";
-  version = "1.0.1";
+  version = "1.1.0";
   pyproject = true;
 
-  disabled = isPy27 || isPyPy;
-
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-icwxYbieG7Ptdjb3TtLlWYT9NVFpBPyHjK4hbkKyx9Y=";
+    hash = "sha256-E6e/JUw8DSixLiKQuCrtDwl3pMKiv4SFT83HeWop87A=";
   };
 
   nativeBuildInputs = [
     cython
     setuptools
+    setuptools-git-versioning
   ];
 
   propagatedBuildInputs = [ toolz ];
 
-  # tests are located in cytoolz/tests, however we can't import cytoolz
-  # from $PWD, as it will break relative imports
   preCheck = ''
-    cd cytoolz
-    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
+    cd $out/${python.sitePackages}
   '';
 
-  disabledTests = [
-    # https://github.com/pytoolz/cytoolz/issues/200
-    "test_inspect_wrapped_property"
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
