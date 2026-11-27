From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylama: use finalAttrs
Date: Fri, 27 Nov 2026 05:14:17 +0000
Message-ID: <593971.patch.cbf6d6c13f2b@nixpkgs.nixlore.dev>
In-Reply-To: <593971@nixpkgs.nixlore.dev>
References: <593971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593971/commits/cbf6d6c13f2b78f23fa8142de65ed941f24fa774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylama/default.nix         | 111 +++++++++---------
 1 file changed, 54 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index 7fa4d11ca3ad..d2bdf047e04d 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -16,72 +16,69 @@
   pytestCheckHook,
 }:
 
-let
-  pylama = buildPythonPackage rec {
-    pname = "pylama";
-    version = "8.4.1";
-    pyproject = true;
+buildPythonPackage (finalAttrs: {
+  pname = "pylama";
+  version = "8.4.1";
+  pyproject = true;
 
-    src = fetchFromGitHub {
-      owner = "klen";
-      repo = "pylama";
-      rev = version;
-      hash = "sha256-WOGtZ412tX3YH42JCd5HIngunluwtMmQrOSUZp23LPU=";
-    };
+  src = fetchFromGitHub {
+    owner = "klen";
+    repo = "pylama";
+    tag = finalAttrs.version;
+    hash = "sha256-WOGtZ412tX3YH42JCd5HIngunluwtMmQrOSUZp23LPU=";
+  };
 
-    patches = [
-      (replaceVars ./paths.patch {
-        git = "${lib.getBin git}/bin/git";
-      })
-      ./pytest-9.1-compat.patch
-      ./setuptools-82-compat.patch
-    ];
+  patches = [
+    (replaceVars ./paths.patch {
+      git = "${lib.getBin git}/bin/git";
+    })
+    ./pytest-9.1-compat.patch
+    ./setuptools-82-compat.patch
+  ];
 
-    build-system = [ setuptools_80 ];
+  build-system = [ setuptools_80 ];
 
-    dependencies = [
-      eradicate
-      mccabe
-      mypy
-      pycodestyle
-      pydocstyle
-      pyflakes
-      vulture
-    ];
+  dependencies = [
+    eradicate
+    mccabe
+    mypy
+    pycodestyle
+    pydocstyle
+    pyflakes
+    vulture
+  ];
 
-    # escape infinite recursion pylint -> isort -> pylama
-    doCheck = false;
+  # escape infinite recursion pylint -> isort -> pylama
+  doCheck = false;
 
-    nativeCheckInputs = [
-      pylint
-      pytestCheckHook
-    ];
+  nativeCheckInputs = [
+    pylint
+    pytestCheckHook
+  ];
 
-    preCheck = ''
-      export HOME=$TEMP
-    '';
+  preCheck = ''
+    export HOME=$TEMP
+  '';
 
-    disabledTests = [
-      "test_quotes" # FIXME package pylama-quotes
-      "test_radon" # FIXME package radon
-    ];
+  disabledTests = [
+    "test_quotes" # FIXME package pylama-quotes
+    "test_radon" # FIXME package radon
+  ];
 
-    pythonImportsCheck = [ "pylama.main" ];
+  pythonImportsCheck = [ "pylama.main" ];
 
-    passthru.tests = {
-      check = pylama.overridePythonAttrs (_: {
-        doCheck = true;
-      });
-    };
+  passthru.tests = {
+    check = finalAttrs.finalPackage.overrideAttrs (_: {
+      doInstallCheck = true;
+    });
+  };
 
-    meta = {
-      description = "Code audit tool for python";
-      mainProgram = "pylama";
-      homepage = "https://github.com/klen/pylama";
-      changelog = "https://github.com/klen/pylama/blob/${version}/Changelog";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ dotlambda ];
-    };
+  meta = {
+    description = "Code audit tool for python";
+    mainProgram = "pylama";
+    homepage = "https://github.com/klen/pylama";
+    changelog = "https://github.com/klen/pylama/blob/${finalAttrs.src.tag}/Changelog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
-in
-pylama
+})
