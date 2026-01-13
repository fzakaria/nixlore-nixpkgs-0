From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vina: change 'format = "pyproject"' to 'pyproject = true'
Date: Tue, 13 Jan 2026 23:15:22 +0000
Message-ID: <479856.patch.58363f061cd2@nixpkgs.nixlore.dev>
In-Reply-To: <479856@nixpkgs.nixlore.dev>
References: <479856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479856/commits/58363f061cd223239971483979072aa1bf72a1bd
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/autodock-vina/python-bindings.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix b/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
index 2b57a7d3f89b..53fc0a0d6b51 100644
--- a/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
+++ b/pkgs/applications/science/chemistry/autodock-vina/python-bindings.nix
@@ -19,7 +19,7 @@ buildPythonPackage {
     meta
     ;
 
-  format = "pyproject";
+  pyproject = true;
 
   sourceRoot = "${autodock-vina.src.name}/build/python";
 
@@ -29,7 +29,7 @@ buildPythonPackage {
     substituteInPlace setup.py \
       --replace "python_requires='>=3.5.*'" "python_requires='>=3.5'"
 
-    # setupPyBuildFlags are not applied with `format = "pyproject"`
+    # setupPyBuildFlags are not applied with `pyproject = true`
     substituteInPlace setup.py \
       --replace "= locate_boost()" "= '${lib.getDev boost}/include', '${boost}/lib'"
 
