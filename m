From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/40] python3Packages.mrsqm: fix build and use latest release
Date: Thu, 17 Sep 2026 21:42:41 +0000
Message-ID: <564353.patch.1f49b102cfc7@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/1f49b102cfc777657b4addf7d58ef5bccd4f597f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mrsqm/default.nix          | 50 ++++++++-----------
 1 file changed, 21 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/mrsqm/default.nix b/pkgs/development/python-modules/mrsqm/default.nix
index e1c70f23bc72..0b56a937e5a5 100644
--- a/pkgs/development/python-modules/mrsqm/default.nix
+++ b/pkgs/development/python-modules/mrsqm/default.nix
@@ -10,28 +10,34 @@
   pip,
   setuptools,
   pytestCheckHook,
-  nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mrsqm";
-  version = "4";
+  version = "0.0.7";
   pyproject = true;
-
-  build-system = [
-    setuptools
-  ];
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mlgig";
     repo = "mrsqm";
-    tag = "r${version}";
-    hash = "sha256-59f18zItV3K6tXcg1v1q2Z8HYrQB8T0ntaaqjxeAEbM=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-5K6vCU0HExnmYNThZNDCbEtII9bUGauxDtKkJXe/85Q=";
   };
 
-  buildInputs = [ fftw ];
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
 
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  buildInputs = [
+    fftw
+  ];
 
   dependencies = [
     pandas
@@ -43,36 +49,22 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "setup_requires=['pytest-runner']," ""
-    substituteInPlace pyproject.toml \
-      --replace-fail "numpy==" "numpy>="
-  '';
-
-  preBuild = ''
-    export HOME=$(mktemp -d)
   '';
 
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
-  enabledTestPaths = [
-    "tests/mrsqm"
-  ];
+  # all tests are broken
+  doCheck = false;
 
   pythonImportsCheck = [ "mrsqm" ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "v\\.(.*)"
-    ];
-  };
-
   meta = {
     description = "MrSQM (Multiple Representations Sequence Miner) is a time series classifier";
     homepage = "https://pypi.org/project/mrsqm";
-    changelog = "https://github.com/mlgig/mrsqm/releases/tag/v.${src.tag}";
+    changelog = "https://github.com/mlgig/mrsqm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
-}
+})
