From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyworld: fix build without pkg_resources
Date: Fri, 17 Jul 2026 15:56:09 +0000
Message-ID: <542989.patch.b20cadacbc71@nixpkgs.nixlore.dev>
In-Reply-To: <542989@nixpkgs.nixlore.dev>
References: <542989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542989/commits/b20cadacbc719b8fbaa9c67a99ec480c42bcc411
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyworld/default.nix        | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyworld/default.nix b/pkgs/development/python-modules/pyworld/default.nix
index 7ac0bb756cd0..2a64b379d65c 100644
--- a/pkgs/development/python-modules/pyworld/default.nix
+++ b/pkgs/development/python-modules/pyworld/default.nix
@@ -2,23 +2,37 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  numpy,
+
   cython,
+  numpy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyworld";
   version = "0.3.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-G5PlPN22eg5PqjTWz5GaxsZi/rHIwO2QHXG1las5aqM=";
   };
 
-  nativeBuildInputs = [ cython ];
+  # remove dependency on pkg_resources
+  # See: https://github.com/JeremyCCHsu/Python-Wrapper-for-World-Vocoder/pull/99
+  postPatch = ''
+    substituteInPlace pyworld/__init__.py \
+      --replace-fail "import pkg_resources" "import importlib.metadata" \
+      --replace-fail "pkg_resources.get_distribution('pyworld').version" "importlib.metadata.version('pyworld')"
+  '';
+
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [ numpy ];
 
   pythonImportsCheck = [ "pyworld" ];
 
