From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pymorphy2: fix runtime with setuptools 83 and Python 3.11+
Date: Sun, 27 Sep 2026 03:21:46 +0000
Message-ID: <567326.patch.238ec259a48c@nixpkgs.nixlore.dev>
In-Reply-To: <567326@nixpkgs.nixlore.dev>
References: <567326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567326/commits/238ec259a48cbb88516f86b9ea06258b6c5507f2
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymorphy2/default.nix       | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/python-modules/pymorphy2/default.nix b/pkgs/development/python-modules/pymorphy2/default.nix
index 989b9b95ea53..89c015e3f9db 100644
--- a/pkgs/development/python-modules/pymorphy2/default.nix
+++ b/pkgs/development/python-modules/pymorphy2/default.nix
@@ -3,6 +3,7 @@
   fetchPypi,
   buildPythonPackage,
   isPy3k,
+  python,
   dawg-python,
   docopt,
   pymorphy2-dicts-ru,
@@ -20,6 +21,15 @@ buildPythonPackage rec {
     hash = "sha256-hsRHFX3uLrI0HvvkU44SgadUdWuhqjLad6iWFMWLVgw=";
   };
 
+  postPatch = ''
+    substituteInPlace pymorphy2/analyzer.py \
+      --replace-fail "import pkg_resources" "from importlib.metadata import entry_points" \
+      --replace-fail "ws = pkg_resources.WorkingSet()" "" \
+      --replace-fail "return ws.iter_entry_points(*args, **kwargs)" "return entry_points(group=args[0])"
+    substituteInPlace pymorphy2/units/base.py \
+      --replace-fail "args, varargs, kw, default = inspect.getargspec(cls.__init__)" "args = inspect.getfullargspec(cls.__init__).args"
+  '';
+
   propagatedBuildInputs = [
     dawg-python
     docopt
@@ -28,6 +38,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pymorphy2" ];
 
+  # Substitute for the sdist not packaging tests
+  installCheckPhase = ''
+    runHook preInstallCheck
+    PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH" \
+      python -c "import pymorphy2; pymorphy2.MorphAnalyzer()"
+    runHook postInstallCheck
+  '';
+
   meta = {
     description = "Morphological analyzer/inflection engine for Russian and Ukrainian";
     mainProgram = "pymorphy";
