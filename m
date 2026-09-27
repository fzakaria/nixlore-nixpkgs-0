From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.isbnlib: add pkg-resources-backport
Date: Sun, 27 Sep 2026 20:32:09 +0000
Message-ID: <567633.patch.62c4412db2c6@nixpkgs.nixlore.dev>
In-Reply-To: <567633@nixpkgs.nixlore.dev>
References: <567633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567633/commits/62c4412db2c62e4d6e78bdec04489bfafba6955b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isbnlib/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/isbnlib/default.nix b/pkgs/development/python-modules/isbnlib/default.nix
index a6383e0573b1..7907cfcf76c7 100644
--- a/pkgs/development/python-modules/isbnlib/default.nix
+++ b/pkgs/development/python-modules/isbnlib/default.nix
@@ -6,6 +6,7 @@
 
   # build-system
   setuptools,
+  pkg-resources-backport,
 
   # tests
   pytestCheckHook,
@@ -29,9 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    setuptools # needed for 'pkg_resources'
-  ];
+  dependencies = [ pkg-resources-backport ];
 
   nativeCheckInputs = [
     pytestCheckHook
