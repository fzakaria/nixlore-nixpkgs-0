From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py3nvml: fix, refactor, modernize
Date: Sun, 08 Feb 2026 01:27:53 +0000
Message-ID: <488162.patch.c5aa1c13d872@nixpkgs.nixlore.dev>
In-Reply-To: <488162@nixpkgs.nixlore.dev>
References: <488162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488162/commits/c5aa1c13d872ddf5f9b1863d6f38346f1ac5e527
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modernizes the package and patches the CDLL lookup to look into our
driverLink library path to find libnvidia-ml.so.1.
---
 .../python-modules/py3nvml/default.nix        | 30 +++++++++++++------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/py3nvml/default.nix b/pkgs/development/python-modules/py3nvml/default.nix
index c38d11fac618..7e20245990b6 100644
--- a/pkgs/development/python-modules/py3nvml/default.nix
+++ b/pkgs/development/python-modules/py3nvml/default.nix
@@ -1,32 +1,44 @@
 {
   lib,
+  addDriverRunpath,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   xmltodict,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "py3nvml";
   version = "0.2.7";
-  format = "setuptools";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Ce4dBFmKbmZOJEZfgEzjv+EZpv21Ni3xwWj4qpKfvXM=";
+  src = fetchFromGitHub {
+    owner = "fbcotter";
+    repo = "py3nvml";
+    tag = finalAttrs.version;
+    hash = "sha256-NZHpjUFeByhe290R9QWZHsVEtwScP5I3LXRh9OQIUgQ=";
   };
 
-  propagatedBuildInputs = [ xmltodict ];
+  postPatch = ''
+    substituteInPlace py3nvml/py3nvml.py \
+      --replace-fail "libnvidia-ml.so.1" "${addDriverRunpath.driverLink}/lib/libnvidia-ml-so.1"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ xmltodict ];
 
   pythonImportsCheck = [ "py3nvml" ];
 
   meta = {
+    changelog = "https://github.com/fbcotter/py3nvml/releases/tag/${finalAttrs.src.tag}";
     description = "Python 3 Bindings for the NVIDIA Management Library";
     mainProgram = "py3smi";
-    homepage = "https://pypi.org/project/py3nvml/";
+    homepage = "https://github.com/fbcotter/py3nvml";
     license = with lib.licenses; [
       bsd3
       bsd2
     ];
     maintainers = with lib.maintainers; [ happysalada ];
   };
-}
+})
