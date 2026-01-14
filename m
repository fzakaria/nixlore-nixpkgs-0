From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/25] python2Packages.zipp: drop
Date: Wed, 14 Jan 2026 08:37:54 +0000
Message-ID: <479971.patch.e675728e4936@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/e675728e4936c5120e2835aff28ffd5ceebfe814
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/zipp/default.nix          | 31 -------------------
 pkgs/top-level/python2-packages.nix           |  3 +-
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/zipp/default.nix

diff --git a/pkgs/development/python2-modules/zipp/default.nix b/pkgs/development/python2-modules/zipp/default.nix
deleted file mode 100644
index ed94f8e364a5..000000000000
--- a/pkgs/development/python2-modules/zipp/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools-scm,
-  more-itertools,
-}:
-
-buildPythonPackage rec {
-  pname = "zipp";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0v3qayhqv7vyzydpydwcp51bqciw8p2ajddw68x5k8zppc0vx3yk";
-  };
-
-  nativeBuildInputs = [ setuptools-scm ];
-
-  propagatedBuildInputs = [ more-itertools ];
-
-  # Prevent infinite recursion with pytest
-  doCheck = false;
-
-  meta = {
-    description = "Pathlib-compatible object wrapper for zip files";
-    homepage = "https://github.com/jaraco/zipp";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 62e9a844e9c7..6418e30ce386 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -71,6 +71,5 @@ with super;
 
   zeek = disabled super.zeek;
 
-  zipp = callPackage ../development/python2-modules/zipp { };
-
+  zipp = disabled super.zipp;
 }
