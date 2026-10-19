From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bumps: build from GitHub, enable tests
Date: Mon, 19 Oct 2026 22:52:25 +0000
Message-ID: <576155.patch.2adb410d5ed9@nixpkgs.nixlore.dev>
In-Reply-To: <576155@nixpkgs.nixlore.dev>
References: <576155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576155/commits/2adb410d5ed9a0490dec21885e456458205b34cc
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bumps/default.nix          | 42 +++++++++++++------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/bumps/default.nix b/pkgs/development/python-modules/bumps/default.nix
index 321914eb59ea..1098e0b8b48d 100644
--- a/pkgs/development/python-modules/bumps/default.nix
+++ b/pkgs/development/python-modules/bumps/default.nix
@@ -1,21 +1,28 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   aiohttp,
   blinker,
-  buildPythonPackage,
   cloudpickle,
   dill,
-  fetchPypi,
   h5py,
   matplotlib,
   msgpack,
   numpy,
   plotly,
   python-socketio,
-  python,
   scipy,
-  setuptools,
-  versioningit,
+  uncertainties,
+
+  # testing
+  pytestCheckHook,
+  pytest-cov-stub,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -24,18 +31,27 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-mpfKnzG8TV364kE7VmWa2Rzc0/6mZOmMvczPEHEDqjo=";
+  src = fetchFromGitHub {
+    owner = "bumps";
+    repo = "bumps";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s+SZRH53R5itCUww+lCxk7iEm4tgZcGkvIDyI12fKcY=";
   };
 
+  postPatch = ''
+    # Upstream uses versioningit to set the version
+    substituteInPlace pyproject.toml \
+      --replace-fail 'requires = ["setuptools", "versioningit"]' 'requires = ["setuptools"]'
+    sed -i '/^name =.*/a version = "${finalAttrs.version}"' pyproject.toml
+    sed -i "/dynamic =/d" pyproject.toml
+  '';
+
   pythonRemoveDeps = [
     "mpld3" # not packaged
   ];
 
   build-system = [
     setuptools
-    versioningit
   ];
 
   dependencies = [
@@ -48,14 +64,16 @@ buildPythonPackage (finalAttrs: {
     msgpack
     numpy
     plotly
-    python
     python-socketio
     scipy
+    uncertainties
     # mpld3 # not packaged
   ];
 
-  # Module has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
 
   pythonImportsCheck = [ "bumps" ];
 
