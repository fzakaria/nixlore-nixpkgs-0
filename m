From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/25] python2Packages.pluggy: drop
Date: Wed, 14 Jan 2026 08:37:51 +0000
Message-ID: <479971.patch.d0ebeb004e7f@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/d0ebeb004e7f2b4a5c68575bf2bdb4c76dfe1a36
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/pluggy/default.nix        | 32 -------------------
 pkgs/top-level/python2-packages.nix           |  2 +-
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/pluggy/default.nix

diff --git a/pkgs/development/python2-modules/pluggy/default.nix b/pkgs/development/python2-modules/pluggy/default.nix
deleted file mode 100644
index b01e63c5834f..000000000000
--- a/pkgs/development/python2-modules/pluggy/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildPythonPackage,
-  lib,
-  fetchPypi,
-  setuptools-scm,
-  importlib-metadata,
-}:
-
-buildPythonPackage rec {
-  pname = "pluggy";
-  version = "0.13.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "15b2acde666561e1298d71b523007ed7364de07029219b604cf808bfa1c765b0";
-  };
-
-  # To prevent infinite recursion with pytest
-  doCheck = false;
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ importlib-metadata ];
-
-  meta = {
-    description = "Plugin and hook calling mechanisms for Python";
-    homepage = "https://github.com/pytest-dev/pluggy";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 83d9bfdd2054..f141113e14dd 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -41,7 +41,7 @@ with super;
 
   pip = callPackage ../development/python2-modules/pip { };
 
-  pluggy = callPackage ../development/python2-modules/pluggy { };
+  pluggy = disabled super.pluggy;
 
   pycairo = disabled super.pycairo;
 
