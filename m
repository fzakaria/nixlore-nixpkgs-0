From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python2Packages.enum: drop
Date: Wed, 14 Jan 2026 02:46:22 +0000
Message-ID: <479915.patch.7b46a2bdd21a@nixpkgs.nixlore.dev>
In-Reply-To: <479915@nixpkgs.nixlore.dev>
References: <479915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479915/commits/7b46a2bdd21ae6d3fbd2caa13f5eabfc207e556e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/enum/default.nix          | 28 -------------------
 pkgs/top-level/python2-packages.nix           |  2 --
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/enum/default.nix

diff --git a/pkgs/development/python2-modules/enum/default.nix b/pkgs/development/python2-modules/enum/default.nix
deleted file mode 100644
index 332fbc71f1d1..000000000000
--- a/pkgs/development/python2-modules/enum/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  isPy3k,
-  isPyPy,
-}:
-
-buildPythonPackage rec {
-  pname = "enum";
-  version = "0.4.7";
-  format = "setuptools";
-  disabled = isPy3k;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "001iq0yqs9f5bslvl793bhkcs71k5km9kv8yrj5h0lfsgrcg6z4c";
-  };
-
-  doCheck = !isPyPy;
-
-  meta = {
-    homepage = "https://pypi.python.org/pypi/enum/";
-    description = "Robust enumerated type support in Python";
-    license = lib.licenses.gpl2;
-  };
-
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index d1d1f9929dc0..b7f71728c1b2 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -23,8 +23,6 @@ with super;
 
   coverage = callPackage ../development/python2-modules/coverage { };
 
-  enum = callPackage ../development/python2-modules/enum { };
-
   filelock = callPackage ../development/python2-modules/filelock { };
 
   futures = callPackage ../development/python2-modules/futures { };
