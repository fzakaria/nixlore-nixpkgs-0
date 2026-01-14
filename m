From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] python2Packages.filelock: drop
Date: Wed, 14 Jan 2026 08:37:42 +0000
Message-ID: <479971.patch.123a63462926@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/123a63462926edb13153c90e74bef89492421727
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/filelock/default.nix      | 28 -------------------
 pkgs/top-level/python2-packages.nix           |  2 +-
 2 files changed, 1 insertion(+), 29 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/filelock/default.nix

diff --git a/pkgs/development/python2-modules/filelock/default.nix b/pkgs/development/python2-modules/filelock/default.nix
deleted file mode 100644
index 8f6358ffd654..000000000000
--- a/pkgs/development/python2-modules/filelock/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
-}:
-
-buildPythonPackage rec {
-  pname = "filelock";
-  version = "3.2.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1qry67zv2pmz8px6wdfbjqv75nmryy2ac7asqgs6q6db2722kpcw";
-  };
-
-  nativeBuildInputs = [
-    setuptools-scm
-  ];
-
-  meta = {
-    homepage = "https://github.com/benediktschmitt/py-filelock";
-    description = "Platform independent file lock for Python";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ henkkalkwater ];
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index f6a1d61337a8..eaa91cdda3d2 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -23,7 +23,7 @@ with super;
 
   coverage = callPackage ../development/python2-modules/coverage { };
 
-  filelock = callPackage ../development/python2-modules/filelock { };
+  filelock = disabled super.filelock;
 
   hypothesis = callPackage ../development/python2-modules/hypothesis { };
 
