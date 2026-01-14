From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] python2Packages.packaging: drop
Date: Wed, 14 Jan 2026 08:37:56 +0000
Message-ID: <479971.patch.4d84f591ce8a@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/4d84f591ce8a1642f057b965e20bbd013b78598d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/packaging/default.nix     | 44 -------------------
 pkgs/top-level/python2-packages.nix           |  2 +-
 2 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/packaging/default.nix

diff --git a/pkgs/development/python2-modules/packaging/default.nix b/pkgs/development/python2-modules/packaging/default.nix
deleted file mode 100644
index b39721c46b3a..000000000000
--- a/pkgs/development/python2-modules/packaging/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pyparsing,
-  six,
-  pretend,
-}:
-
-# We keep 20.4 because it uses setuptools instead of flit-core
-# which requires Python 3 to build a universal wheel.
-
-buildPythonPackage rec {
-  pname = "packaging";
-  version = "20.4";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "4357f74f47b9c12db93624a82154e9b120fa8293699949152b22065d556079f8";
-  };
-
-  propagatedBuildInputs = [
-    pyparsing
-    six
-  ];
-
-  nativeCheckInputs = [
-    pretend
-  ];
-
-  # Prevent circular dependency
-  doCheck = false;
-
-  meta = {
-    description = "Core utilities for Python packages";
-    homepage = "https://github.com/pypa/packaging";
-    license = [
-      lib.licenses.bsd2
-      lib.licenses.asl20
-    ];
-    maintainers = with lib.maintainers; [ bennofs ];
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 930f7a495ae7..61a20515662a 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -37,7 +37,7 @@ with super;
   # build tool in Python 3, but it does not yet support Python 2
   ninja = pkgs.buildPackages.ninja;
 
-  packaging = callPackage ../development/python2-modules/packaging { };
+  packaging = disabled super.packaging;
 
   pip = callPackage ../development/python2-modules/pip { };
 
