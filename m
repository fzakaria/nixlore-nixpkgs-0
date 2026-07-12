From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trove-classifiers: use finalAttrs
Date: Sun, 12 Jul 2026 17:02:39 +0000
Message-ID: <541108.patch.7b1cb1ff8997@nixpkgs.nixlore.dev>
In-Reply-To: <541108@nixpkgs.nixlore.dev>
References: <541108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541108/commits/7b1cb1ff899744ec4823c740a616569009e2a959
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trove-classifiers/default.nix             | 77 +++++++++----------
 1 file changed, 37 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/trove-classifiers/default.nix b/pkgs/development/python-modules/trove-classifiers/default.nix
index 96094ed0074b..083bb90e8fcd 100644
--- a/pkgs/development/python-modules/trove-classifiers/default.nix
+++ b/pkgs/development/python-modules/trove-classifiers/default.nix
@@ -7,44 +7,41 @@
   setuptools,
 }:
 
-let
-  self = buildPythonPackage rec {
-    pname = "trove-classifiers";
-    version = "2026.6.1.19";
-    pyproject = true;
-
-    src = fetchPypi {
-      pname = "trove_classifiers";
-      inherit version;
-      hash = "sha256-xRMrS2GoKdEc+9LXLpfyCkXtbtuV5Fxe/eteAINrJ0U=";
-    };
-
-    postPatch = ''
-      substituteInPlace tests/test_cli.py \
-        --replace-fail "BINDIR = Path(sys.executable).parent" "BINDIR = '$out/bin'"
-    '';
-
-    build-system = [
-      calver
-      setuptools
-    ];
-
-    doCheck = false; # avoid infinite recursion with hatchling
-
-    nativeCheckInputs = [ pytestCheckHook ];
-
-    pythonImportsCheck = [ "trove_classifiers" ];
-
-    passthru.tests.trove-classifiers = self.overridePythonAttrs { doCheck = true; };
-
-    meta = {
-      description = "Canonical source for classifiers on PyPI";
-      homepage = "https://github.com/pypa/trove-classifiers";
-      changelog = "https://github.com/pypa/trove-classifiers/releases/tag/${version}";
-      license = lib.licenses.asl20;
-      mainProgram = "trove-classifiers";
-      maintainers = with lib.maintainers; [ dotlambda ];
-    };
+buildPythonPackage (finalAttrs: {
+  pname = "trove-classifiers";
+  version = "2026.6.1.19";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "trove_classifiers";
+    inherit (finalAttrs) version;
+    hash = "sha256-xRMrS2GoKdEc+9LXLpfyCkXtbtuV5Fxe/eteAINrJ0U=";
   };
-in
-self
+
+  postPatch = ''
+    substituteInPlace tests/test_cli.py \
+      --replace-fail "BINDIR = Path(sys.executable).parent" "BINDIR = '$out/bin'"
+  '';
+
+  build-system = [
+    calver
+    setuptools
+  ];
+
+  doCheck = false; # avoid infinite recursion with hatchling
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "trove_classifiers" ];
+
+  passthru.tests.trove-classifiers = finalAttrs.finalPackage.overrideAttrs { doInstallCheck = true; };
+
+  meta = {
+    description = "Canonical source for classifiers on PyPI";
+    homepage = "https://github.com/pypa/trove-classifiers";
+    changelog = "https://github.com/pypa/trove-classifiers/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "trove-classifiers";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+})
