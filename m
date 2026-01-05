From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] python3Packages.spherogram: add checkPhase
Date: Mon, 05 Jan 2026 23:19:13 +0000
Message-ID: <477313.patch.b2a36cb64d7b@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/b2a36cb64d7b0b97c128eaa1ebaf88121f79e4eb
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spherogram/default.nix       | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/spherogram/default.nix b/pkgs/development/python-modules/spherogram/default.nix
index e71af9540741..1589a8520e0f 100644
--- a/pkgs/development/python-modules/spherogram/default.nix
+++ b/pkgs/development/python-modules/spherogram/default.nix
@@ -1,14 +1,19 @@
 {
   lib,
-  buildPythonPackage,
   fetchFromGitHub,
+  python,
+  buildPythonPackage,
+
+  # build-time dependencies
   setuptools,
   cython,
-  networkx,
+
+  # runtime dependencies
   decorator,
   knot-floer-homology,
-  snappy-manifolds,
+  networkx,
   snappy-15-knots,
+  snappy-manifolds,
 }:
 
 buildPythonPackage rec {
@@ -39,6 +44,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "spherogram" ];
 
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} -m spherogram.test
+    runHook postCheck
+  '';
+
   meta = {
     description = "Spherical diagrams for 3-manifold topology";
     homepage = "https://snappy.computop.org/spherogram.html";
