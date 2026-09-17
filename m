From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/40] python3Packages.tsfresh: 0.21.1 -> 0.21.2
Date: Thu, 17 Sep 2026 21:42:24 +0000
Message-ID: <564353.patch.5e244f0bdae0@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/5e244f0bdae05482a016992beb9f6dd3a40a59cc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tsfresh/default.nix        | 90 +++++++++++--------
 1 file changed, 54 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
index fd4763090c48..52fbd4235f6f 100644
--- a/pkgs/development/python-modules/tsfresh/default.nix
+++ b/pkgs/development/python-modules/tsfresh/default.nix
@@ -3,41 +3,47 @@
   buildPythonPackage,
   fetchFromGitHub,
   stdenv,
-  requests,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  cloudpickle,
+  dask,
+  distributed,
   numpy,
   pandas,
-  scipy,
-  statsmodels,
   patsy,
+  pywavelets,
+  requests,
   scikit-learn,
-  tqdm,
-  dask,
-  distributed,
+  scipy,
+  statsmodels,
   stumpy,
-  cloudpickle,
-  pytestCheckHook,
-  pytest-cov-stub,
-  pytest-xdist,
-  mock,
-  matplotlib,
-  seaborn,
+  tqdm,
+
+  # testing
   ipython,
+  matplotlib,
+  mock,
   notebook,
   pandas-datareader,
-  setuptools,
-  pywavelets,
+  pytest-cov-stub,
+  pytest-xdist,
+  pytestCheckHook,
+  seaborn,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tsfresh";
-  version = "0.21.1";
+  version = "0.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blue-yonder";
     repo = "tsfresh";
-    tag = "v${version}";
-    hash = "sha256-KwUI33t5KFcTUWdSDg81OPbNn5SYv4Gw/0dPjCB502w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rOEzcAQ2kiskHsFezPee+GNI0IuuZomqtMB6ev0uop8=";
   };
 
   patches = [
@@ -45,21 +51,33 @@ buildPythonPackage rec {
     ./remove-pyscaffold.patch
   ];
 
-  dependencies = [
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "requires = [\"setuptools<70\", \"wheel\", \"pyscaffold>=3.3a0,<4\"]" \
+      "requires = [\"setuptools\", \"wheel\"]" \
+  '';
+
+  build-system = [
     setuptools
-    requests
+  ];
+
+  # Upstream doesn't supply a version field anywhere, so patching it is out of the question.
+  dontCheckPythonMetadata = true;
+
+  dependencies = [
+    cloudpickle
+    dask
+    distributed
     numpy
     pandas
-    scipy
-    statsmodels
     patsy
+    pywavelets
+    requests
     scikit-learn
-    tqdm
-    dask
-    distributed
+    scipy
+    statsmodels
     stumpy
-    cloudpickle
-    pywavelets
+    tqdm
   ]
   ++ dask.optional-dependencies.dataframe;
 
@@ -67,15 +85,15 @@ buildPythonPackage rec {
   doCheck = !pandas-datareader.disabled;
 
   nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-    pytest-xdist
-    mock
-    matplotlib
-    seaborn
     ipython
+    matplotlib
+    mock
     notebook
     pandas-datareader
+    pytest-cov-stub
+    pytest-xdist
+    pytestCheckHook
+    seaborn
   ];
 
   disabledTests = [
@@ -103,8 +121,8 @@ buildPythonPackage rec {
     description = "Automatic extraction of relevant features from time series";
     mainProgram = "run_tsfresh";
     homepage = "https://github.com/blue-yonder/tsfresh";
-    changelog = "https://github.com/blue-yonder/tsfresh/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/blue-yonder/tsfresh/blob/${finalAttrs.src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
