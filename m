From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python2Packages.futures: drop
Date: Wed, 14 Jan 2026 02:46:23 +0000
Message-ID: <479915.patch.46bbd4592b12@nixpkgs.nixlore.dev>
In-Reply-To: <479915@nixpkgs.nixlore.dev>
References: <479915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479915/commits/46bbd4592b1245e782fea3bf8945f2f8630e2508
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/futures/default.nix       | 35 -------------------
 pkgs/top-level/python2-packages.nix           |  2 --
 2 files changed, 37 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/futures/default.nix

diff --git a/pkgs/development/python2-modules/futures/default.nix b/pkgs/development/python2-modules/futures/default.nix
deleted file mode 100644
index ac1b6ff2f9eb..000000000000
--- a/pkgs/development/python2-modules/futures/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  isPy3k,
-  python,
-  stdenv,
-}:
-
-buildPythonPackage rec {
-  pname = "futures";
-  version = "3.3.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "7e033af76a5e35f58e56da7a91e687706faf4e7bdfb2cbc3f2cca6b9bcda9794";
-  };
-
-  # This module is for backporting functionality to Python 2.x, it's builtin in py3k
-  disabled = isPy3k;
-
-  checkPhase = ''
-    ${python.interpreter} test_futures.py
-  '';
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  meta = {
-    description = "Backport of the concurrent.futures package from Python 3.2";
-    homepage = "https://github.com/agronholm/pythonfutures";
-    license = lib.licenses.bsd2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index b7f71728c1b2..801777d049b8 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -25,8 +25,6 @@ with super;
 
   filelock = callPackage ../development/python2-modules/filelock { };
 
-  futures = callPackage ../development/python2-modules/futures { };
-
   hypothesis = callPackage ../development/python2-modules/hypothesis { };
 
   importlib-metadata = callPackage ../development/python2-modules/importlib-metadata { };
