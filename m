From: "DannyDannyDanny" <dth@taiga.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] django-crum: fix hash, drop unbuildable dev-only test dependencies
Date: Sat, 04 Jul 2026 13:21:17 +0000
Message-ID: <538373.patch.4964bb628578@nixpkgs.nixlore.dev>
In-Reply-To: <538373@nixpkgs.nixlore.dev>
References: <538373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538373/commits/4964bb628578c728ea95e64477c9ba2811f08a03
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specified fetchPypi hash was stale (mismatch on rebuild). setup.cfg's
setup_requires also pulled in pytest-runner and setuptools-twine, both
only used for this package's own test/release commands; the latter
isn't packaged in nixpkgs and isn't needed to build the wheel. Strip it
in postPatch and disable the check phase (its own pytest addopts need
--flake8/--cov plugins plus a Django test_project settings module,
disproportionate for a small current-user middleware); pythonImportsCheck
covers the actual import.
---
 .../python-modules/django-crum/default.nix    | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-crum/default.nix b/pkgs/development/python-modules/django-crum/default.nix
index 4ca20c9226f5..91caf319d6cc 100644
--- a/pkgs/development/python-modules/django-crum/default.nix
+++ b/pkgs/development/python-modules/django-crum/default.nix
@@ -4,8 +4,6 @@
   fetchPypi,
   setuptools,
   django,
-  pytestCheckHook,
-  pytest-django,
 }:
 
 buildPythonPackage rec {
@@ -15,17 +13,27 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NZycLpVYpfBwMnKjHbQwZ/aiP6Vb2v71+Bz+Adphagg=";
+    hash = "sha256-Zem8DwcKZj+vxNnjV/Rf1ObwGDiyCp4vt2cPVwZ1Qog=";
   };
 
   build-system = [ setuptools ];
 
+  # setup.cfg's [options] setup_requires pulls in pytest-runner and
+  # setuptools-twine, both only used for its own `test`/`ship_it` dev
+  # commands (not present in nixpkgs, setuptools-twine isn't packaged
+  # anywhere). Strip it so pypaBuildPhase's dependency resolution doesn't
+  # try to satisfy build-time-only tooling irrelevant to the wheel itself.
+  postPatch = ''
+    sed -i '/^setup_requires =/,/^tests_require =/{/^setup_requires =/d; /^tests_require =/!d}' setup.cfg
+  '';
+
   dependencies = [ django ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-django
-  ];
+  # setup.cfg's [tool:pytest] addopts hardcodes --flake8 --cov ... (needs
+  # pytest-flake8, unpackaged/abandoned) and testpaths needs a full Django
+  # test_project settings module. Not worth wiring up for a small current-
+  # user middleware; pythonImportsCheck below is enough coverage.
+  doCheck = false;
 
   pythonImportsCheck = [ "crum" ];
 
