From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3.pkgs.slob: modernize
Date: Thu, 23 Oct 2025 17:26:07 +0000
Message-ID: <454973.patch.add0e6ab25fa@nixpkgs.nixlore.dev>
In-Reply-To: <454973@nixpkgs.nixlore.dev>
References: <454973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454973/commits/add0e6ab25fa68815e5484979cd1bf644efabd27
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slob/default.nix           | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/slob/default.nix b/pkgs/development/python-modules/slob/default.nix
index d0fe7dbf5cb9..22e6502a72cc 100644
--- a/pkgs/development/python-modules/slob/default.nix
+++ b/pkgs/development/python-modules/slob/default.nix
@@ -2,16 +2,21 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  isPy3k,
+
+  # dependencies
   pyicu,
+
+  # build-system
+  setuptools,
+
+  # tests
   python,
 }:
 
 buildPythonPackage {
   pname = "slob";
   version = "unstable-2020-06-26";
-  format = "setuptools";
-  disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "itkach";
@@ -20,8 +25,17 @@ buildPythonPackage {
     hash = "sha256-8JMi4ekSblRUESgHJnUpyRttgMuDBD7924xaCS8sKQQ=";
   };
 
-  propagatedBuildInputs = [ pyicu ];
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyicu
+  ];
 
+  # The tests are part of the same slob.py file, so unittestCheckHook which
+  # runs python -m unittest with the `discover` argument which doesn't discover
+  # any tests.
   checkPhase = ''
     ${python.interpreter} -m unittest slob
   '';
