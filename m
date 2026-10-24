From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arch: fix build
Date: Sat, 24 Oct 2026 10:08:52 +0000
Message-ID: <578254.patch.be93b0c66eb5@nixpkgs.nixlore.dev>
In-Reply-To: <578254@nixpkgs.nixlore.dev>
References: <578254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578254/commits/be93b0c66eb5ea5c147b56ad0334e5065f96a49b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- drop property-cached (no longer used since arch 8, which relies on
  functools.cached_property) and add the missing packaging dependency
- relax the setuptools_scm<10 build-system pin
- fix the license (NCSA, not MIT)
- use finalAttrs and enable __structuredAttrs

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/arch/default.nix           | 40 +++++++++++++------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/arch/default.nix b/pkgs/development/python-modules/arch/default.nix
index 6614d78c7f67..e2b93ab1ce0c 100644
--- a/pkgs/development/python-modules/arch/default.nix
+++ b/pkgs/development/python-modules/arch/default.nix
@@ -3,43 +3,59 @@
   buildPythonPackage,
   python,
   fetchFromGitHub,
+
+  # build-system
   cython,
+  meson-python,
   numpy,
+  setuptools-scm,
+
+  # dependencies
+  packaging,
   pandas,
-  property-cached,
-  pytestCheckHook,
   scipy,
-  setuptools-scm,
   statsmodels,
-  meson-python,
+
+  # tests
+  pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "arch";
   version = "8.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bashtage";
     repo = "arch";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-qw8sSgsMu6YTiQlzsrePnDKkFBtrxD9RK6ZZE5jFeX0=";
   };
 
+  # nixpkgs ships setuptools-scm 10, upstream pins <10
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools_scm>=9.2.0,<10"' '"setuptools_scm"'
+  '';
+
   build-system = [
-    setuptools-scm
     cython
     meson-python
+    numpy
+    setuptools-scm
   ];
 
   dependencies = [
     numpy
+    packaging
     pandas
-    property-cached
     scipy
     statsmodels
   ];
 
+  pythonImportsCheck = [ "arch" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   # Replace the source tree's arch/ with symlinks to the installed package.
@@ -58,13 +74,11 @@ buildPythonPackage rec {
     "arch/tests/univariate/test_mean.py"
   ];
 
-  pythonImportsCheck = [ "arch" ];
-
   meta = {
     description = "Autoregressive Conditional Heteroskedasticity (ARCH) and other tools for financial econometrics";
     homepage = "https://github.com/bashtage/arch";
-    changelog = "https://github.com/bashtage/arch/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
+    changelog = "https://github.com/bashtage/arch/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.ncsa;
     maintainers = with lib.maintainers; [ jherland ];
   };
-}
+})
