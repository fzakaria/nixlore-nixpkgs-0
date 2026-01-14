From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] python2Packages.importlib-metadata: drop
Date: Wed, 14 Jan 2026 08:37:52 +0000
Message-ID: <479971.patch.04f7b4cd681b@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/04f7b4cd681b567482650ce9ec7b55a915190047
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../importlib-metadata/default.nix            | 45 -------------------
 pkgs/top-level/python2-packages.nix           |  2 +-
 2 files changed, 1 insertion(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/importlib-metadata/default.nix

diff --git a/pkgs/development/python2-modules/importlib-metadata/default.nix b/pkgs/development/python2-modules/importlib-metadata/default.nix
deleted file mode 100644
index 7aaa45854161..000000000000
--- a/pkgs/development/python2-modules/importlib-metadata/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
-  zipp,
-  pathlib2,
-  contextlib2,
-  configparser,
-  isPy3k,
-}:
-
-buildPythonPackage rec {
-  pname = "importlib-metadata";
-  version = "2.1.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    pname = "importlib_metadata";
-    inherit version;
-    sha256 = "1pdmsmwagimn0lsl4x7sg3skcr2fvzqpv2pjd1rh7yrm5gzrxpmq";
-  };
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [
-    zipp
-  ]
-  ++ lib.optionals (!isPy3k) [
-    pathlib2
-    contextlib2
-    configparser
-  ];
-
-  # Cyclic dependencies
-  doCheck = false;
-
-  pythonImportsCheck = [ "importlib_metadata" ];
-
-  meta = {
-    description = "Read metadata from Python packages";
-    homepage = "https://importlib-metadata.readthedocs.io/";
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index f141113e14dd..d40ed82fd1d8 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -23,7 +23,7 @@ with super;
 
   hypothesis = disabled super.hypothesis;
 
-  importlib-metadata = callPackage ../development/python2-modules/importlib-metadata { };
+  importlib-metadata = disabled super.importlib-metadata;
 
   jinja2 = disabled super.jinja2;
 
