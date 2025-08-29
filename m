From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spdx-tools: fix tests
Date: Fri, 29 Aug 2025 23:28:44 +0000
Message-ID: <438427.patch.d7a76925c1a9@nixpkgs.nixlore.dev>
In-Reply-To: <438427@nixpkgs.nixlore.dev>
References: <438427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438427/commits/d7a76925c1a909d3f7b0f1e2160d693f256cd5fd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spdx-tools/default.nix     | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/spdx-tools/default.nix b/pkgs/development/python-modules/spdx-tools/default.nix
index dac04709b101..2519f3038bbe 100644
--- a/pkgs/development/python-modules/spdx-tools/default.nix
+++ b/pkgs/development/python-modules/spdx-tools/default.nix
@@ -4,10 +4,10 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
+  fetchpatch,
   license-expression,
   ply,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   rdflib,
   semantic-version,
@@ -20,9 +20,7 @@
 buildPythonPackage rec {
   pname = "spdx-tools";
   version = "0.8.3";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spdx";
@@ -31,12 +29,21 @@ buildPythonPackage rec {
     hash = "sha256-r7+RYGoq3LJYN1jYfwzb1r3fc/kL+CPd4pmGATFq8Pw=";
   };
 
-  nativeBuildInputs = [
+  patches = [
+    # https://github.com/spdx/tools-python/issues/844
+    (fetchpatch {
+      name = "beartype-0.20-compat.patch";
+      url = "https://github.com/spdx/tools-python/pull/841/commits/3b13bd5af36a2b78f5c87fdbadc3f2601d2dcd8d.patch";
+      hash = "sha256-8sQNGRss4R1olsw+xGps3NICyimBxKv47TaSrCcnVhA=";
+    })
+  ];
+
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     beartype
     click
     license-expression
