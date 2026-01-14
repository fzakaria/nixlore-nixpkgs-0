From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] python2Packages.contextlib2: drop
Date: Wed, 14 Jan 2026 08:37:53 +0000
Message-ID: <479971.patch.0a2a17a53716@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/0a2a17a5371666884d9dcb51efc7ff3d4dded805
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/contextlib2/default.nix   | 25 -------------------
 pkgs/top-level/python2-packages.nix           |  2 +-
 2 files changed, 1 insertion(+), 26 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/contextlib2/default.nix

diff --git a/pkgs/development/python2-modules/contextlib2/default.nix b/pkgs/development/python2-modules/contextlib2/default.nix
deleted file mode 100644
index 273fd278c528..000000000000
--- a/pkgs/development/python2-modules/contextlib2/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "contextlib2";
-  version = "0.6.0.post1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "01f490098c18b19d2bd5bb5dc445b2054d2fa97f09a4280ba2c5f3c394c8162e";
-  };
-
-  # requires unittest2, which has been removed
-  doCheck = false;
-
-  meta = {
-    description = "Backports and enhancements for the contextlib module";
-    homepage = "https://contextlib2.readthedocs.org/";
-    license = lib.licenses.psfl;
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index d40ed82fd1d8..62e9a844e9c7 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -15,7 +15,7 @@ with super;
 
   configparser = callPackage ../development/python2-modules/configparser { };
 
-  contextlib2 = callPackage ../development/python2-modules/contextlib2 { };
+  contextlib2 = disabled super.contextlib2;
 
   coverage = disabled super.coverage;
 
