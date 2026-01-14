From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] python2Packages.coverage: drop
Date: Wed, 14 Jan 2026 08:37:43 +0000
Message-ID: <479971.patch.619374137170@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/61937413717028a2521f4db441a505a76210537e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/coverage/default.nix      | 27 -------------------
 .../python2-modules/hypothesis/default.nix    |  2 --
 pkgs/top-level/python2-packages.nix           |  2 +-
 3 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/coverage/default.nix

diff --git a/pkgs/development/python2-modules/coverage/default.nix b/pkgs/development/python2-modules/coverage/default.nix
deleted file mode 100644
index 7bf3247d8768..000000000000
--- a/pkgs/development/python2-modules/coverage/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  mock,
-}:
-
-buildPythonPackage rec {
-  pname = "coverage";
-  version = "5.5";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "ebe78fe9a0e874362175b02371bdfbee64d8edc42a044253ddf4ee7d3c15212c";
-  };
-
-  # No tests in archive
-  doCheck = false;
-  nativeCheckInputs = [ mock ];
-
-  meta = {
-    description = "Code coverage measurement for python";
-    homepage = "https://coverage.readthedocs.io/";
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/development/python2-modules/hypothesis/default.nix b/pkgs/development/python2-modules/hypothesis/default.nix
index 70fe9682b824..89331389b4d5 100644
--- a/pkgs/development/python2-modules/hypothesis/default.nix
+++ b/pkgs/development/python2-modules/hypothesis/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   attrs,
-  coverage,
   pexpect,
   doCheck ? true,
   pytest,
@@ -34,7 +33,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     attrs
-    coverage
     sortedcontainers
   ];
 
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index eaa91cdda3d2..41f4914c7421 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -21,7 +21,7 @@ with super;
 
   contextlib2 = callPackage ../development/python2-modules/contextlib2 { };
 
-  coverage = callPackage ../development/python2-modules/coverage { };
+  coverage = disabled super.coverage;
 
   filelock = disabled super.filelock;
 
