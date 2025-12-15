From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.fastjet: 3.5.1.2 -> 3.5.1.4
Date: Mon, 15 Dec 2025 21:18:49 +0000
Message-ID: <471154.patch.70872587f0fe@nixpkgs.nixlore.dev>
In-Reply-To: <471154@nixpkgs.nixlore.dev>
References: <471154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471154/commits/70872587f0fee3bfa8e0a80bfc3c6eea5bbf419f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/scikit-hep/fastjet/releases/tag/v3.5.1.4
---
 .../python-modules/fastjet/default.nix        | 91 ++++++++-----------
 1 file changed, 39 insertions(+), 52 deletions(-)

diff --git a/pkgs/development/python-modules/fastjet/default.nix b/pkgs/development/python-modules/fastjet/default.nix
index da7a6cb1a206..b74816bc1269 100644
--- a/pkgs/development/python-modules/fastjet/default.nix
+++ b/pkgs/development/python-modules/fastjet/default.nix
@@ -1,76 +1,63 @@
 {
   lib,
-  fetchPypi,
   buildPythonPackage,
-  pytestCheckHook,
-  pkgs,
-  awkward,
-  numpy,
+  fetchFromGitHub,
+
+  # build-system
+  cmake,
+  ninja,
   pybind11,
-  python,
-  setuptools,
+  scikit-build-core,
   setuptools-scm,
+
+  # nativeBuildInputs
+  swig,
+
+  # dependencies
+  awkward,
+  numpy,
   vector,
-}:
 
-let
-  fastjet =
-    (pkgs.fastjet.override {
-      inherit python;
-      withPython = true;
-    }).overrideAttrs
-      (prev: {
-        postInstall = (prev.postInstall or "") + ''
-          mv "$out/${python.sitePackages}/"{fastjet.py,_fastjet_swig.py}
-        '';
-      });
-  fastjet-contrib = pkgs.fastjet-contrib.override {
-    inherit fastjet;
-  };
-in
+  # tests
+  pytestCheckHook,
+}:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fastjet";
-  version = "3.5.1.2";
+  version = "3.5.1.4";
   pyproject = true;
+  __structuredAttrs = true;
 
-  src = fetchPypi {
-    pname = "fastjet";
-    inherit version;
-    hash = "sha256-dDvlFBZrTWhpNhngKuAvu9zpbcLWvz7IpRQsmctvaW0=";
+  src = fetchFromGitHub {
+    owner = "scikit-hep";
+    repo = "fastjet";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-Q2ukR7aA12d0+mRm/y8hAMpOo3vRkFo3B/fx6XChARI=";
   };
 
-  # unvendor fastjet/fastjet-contrib
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'cmdclass={"build_ext": FastJetBuild, "install": FastJetInstall},' "" \
-      --replace-fail 'str(OUTPUT / "include")' "" \
-      --replace-fail 'str(OUTPUT / "lib")' ""
-    for file in src/fastjet/*.py; do
-      substituteInPlace "$file" \
-        --replace-warn "fastjet._swig" "_fastjet_swig"
-    done
-    sed -i src/fastjet/_pyjet.py -e '1iimport _fastjet_swig'
-  '';
-
-  strictDeps = true;
-
   build-system = [
-    setuptools
+    cmake
+    ninja
+    pybind11
+    scikit-build-core
     setuptools-scm
   ];
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    swig
+  ];
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
 
   dependencies = [
     awkward
-    fastjet
     numpy
     vector
   ];
 
-  buildInputs = [
-    pybind11
-    fastjet-contrib
-  ];
+  pythonImportsCheck = [ "fastjet" ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -79,8 +66,8 @@ buildPythonPackage rec {
   meta = {
     description = "Jet-finding in the Scikit-HEP ecosystem";
     homepage = "https://github.com/scikit-hep/fastjet";
-    changelog = "https://github.com/scikit-hep/fastjet/releases/tag/v${version}";
+    changelog = "https://github.com/scikit-hep/fastjet/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
