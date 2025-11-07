From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ratarmount: 1.1.2 -> 1.2.0
Date: Fri, 07 Nov 2025 07:27:45 +0000
Message-ID: <459393.patch.b2c8bf9101fd@nixpkgs.nixlore.dev>
In-Reply-To: <459393@nixpkgs.nixlore.dev>
References: <459393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459393/commits/b2c8bf9101fde4d3c4b0d3a95d7536b2fc653a9f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ratarmount/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ratarmount/default.nix b/pkgs/development/python-modules/ratarmount/default.nix
index c6ae9038fb85..e3149b56ec57 100644
--- a/pkgs/development/python-modules/ratarmount/default.nix
+++ b/pkgs/development/python-modules/ratarmount/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fusepy,
+  mfusepy,
   indexed-gzip,
   indexed-zstd,
   libarchive-c,
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "ratarmount";
-  version = "1.1.2";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XiwtmZ7HGZwjJJrUD3TOP3o19RBwB/Yu09xdwK13+hk=";
+    hash = "sha256-rMpOWAPHX1D5TUx16tX0SqTEZhyed9UOsl0Ydub03sk=";
   };
 
   pythonRelaxDeps = [ "python-xz" ];
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    fusepy
+    mfusepy
     indexed-gzip
     indexed-zstd
     libarchive-c
@@ -56,5 +56,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with lib.maintainers; [ mxmlnkn ];
     mainProgram = "ratarmount";
+    platforms = lib.platforms.linux;
   };
 }
