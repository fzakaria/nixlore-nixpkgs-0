From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepwave: fix build
Date: Sat, 07 Mar 2026 23:57:06 +0000
Message-ID: <497734.patch.601549302938@nixpkgs.nixlore.dev>
In-Reply-To: <497734@nixpkgs.nixlore.dev>
References: <497734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497734/commits/601549302938dcbaedc3f4d161ac216f08dd28ef
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepwave/default.nix       | 48 ++++++-------------
 1 file changed, 15 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
index 766a7727bef1..4d0cbb6b4866 100644
--- a/pkgs/development/python-modules/deepwave/default.nix
+++ b/pkgs/development/python-modules/deepwave/default.nix
@@ -2,21 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  cmake,
+  scikit-build-core,
   torch,
-  ninja,
-  scipy,
-  which,
-  pybind11,
-  pytest-xdist,
   pytestCheckHook,
+  scipy,
 }:
 
-let
-  linePatch = ''
-    import os
-    os.environ['PATH'] = os.environ['PATH'] + ':${ninja}/bin'
-  '';
-in
 buildPythonPackage rec {
   pname = "deepwave";
   version = "0.0.26";
@@ -29,36 +21,26 @@ buildPythonPackage rec {
     hash = "sha256-gjFbBn7fJiLZUm+97xf6xd7C+OkEoeFe3061tFkJhFk=";
   };
 
-  # unable to find ninja although it is available, most likely because it looks for its pip version
-  postPatch = ''
-    substituteInPlace setup.cfg --replace "ninja" ""
-
-    # Adding ninja to the path forcibly
-    mv src/deepwave/__init__.py tmp
-    echo "${linePatch}" > src/deepwave/__init__.py
-    cat tmp >> src/deepwave/__init__.py
-    rm tmp
-  '';
-
-  # The source files are compiled at runtime and cached at the
-  # $HOME/.cache folder, so for the check phase it is needed to
-  # have a temporary home. This is also the reason ninja is not
-  # needed at the nativeBuildInputs, since it will only be used
-  # at runtime.
+  # Return to project root to locate `pyproject.toml` for build
   preBuild = ''
-    export HOME=$(mktemp -d)
+    cd ..
   '';
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  build-system = [
+    scikit-build-core
+  ];
+
+  dependencies = [
     torch
-    pybind11
   ];
 
   nativeCheckInputs = [
-    which
-    scipy
-    pytest-xdist
     pytestCheckHook
+    scipy
   ];
 
   pythonImportsCheck = [ "deepwave" ];
