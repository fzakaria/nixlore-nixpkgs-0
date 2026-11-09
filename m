From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.formulas: fix issue with failing serve
Date: Mon, 09 Nov 2026 21:38:36 +0000
Message-ID: <585711.patch.f086c37c8381@nixpkgs.nixlore.dev>
In-Reply-To: <585711@nixpkgs.nixlore.dev>
References: <585711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585711/commits/f086c37c8381cae0056091c395d550001953fed0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/formulas/default.nix        | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/formulas/default.nix b/pkgs/development/python-modules/formulas/default.nix
index 45d71a7c4ff7..f7f7f32d35b1 100644
--- a/pkgs/development/python-modules/formulas/default.nix
+++ b/pkgs/development/python-modules/formulas/default.nix
@@ -16,6 +16,7 @@
   dictdiffer,
   ezodf,
   flask,
+  gunicorn,
   lxml,
   numpy,
   numpy-financial,
@@ -72,6 +73,7 @@ buildPythonPackage (finalAttrs: {
     dictdiffer
     ezodf
     flask
+    gunicorn
     lxml
     numpy
     numpy-financial
@@ -123,9 +125,19 @@ buildPythonPackage (finalAttrs: {
     sphinxcontrib-restbuilder
   ];
 
-  # itertools.count is not picklable on 3.14; schedula stores count().__next__
-  # https://github.com/python/cpython/issues/101588
-  postPatch = lib.optionalString (pythonAtLeast "3.14") ''
+  # TODO remove once https://github.com/vinci1it2000/formulas/pull/186 is released
+  postPatch = ''
+    touch formulas/gui/__init__.py
+    substituteInPlace formulas/cli.py --replace-fail \
+      "ctx.params['app'] = 'formulas.app:create_app'" \
+      "ctx.params['app'] = 'formulas.app:create_app()'"
+    substituteInPlace setup.py --replace-fail \
+      "'formulas.gui': ['*']" \
+      "'formulas.gui': ['templates/*']"
+  ''
+  + lib.optionalString (pythonAtLeast "3.14") ''
+    # itertools.count is not picklable on 3.14; schedula stores count().__next__
+    # https://github.com/python/cpython/issues/101588
     cat > test/conftest.py << 'EOF'
     import copyreg
     import itertools
