From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygsl: 2.6.5 -> 2.6.7
Date: Mon, 07 Dec 2026 13:17:03 +0000
Message-ID: <598763.patch.98785ba06fd1@nixpkgs.nixlore.dev>
In-Reply-To: <598763@nixpkgs.nixlore.dev>
References: <598763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598763/commits/98785ba06fd15847cb4e69f0e14f245e319f4eb9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e21b879a752f30276304fcb382e3cf7741cb3a8e)
---
 pkgs/development/python-modules/pygsl/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pygsl/default.nix b/pkgs/development/python-modules/pygsl/default.nix
index 77658e68af7f..350e2104350b 100644
--- a/pkgs/development/python-modules/pygsl/default.nix
+++ b/pkgs/development/python-modules/pygsl/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pygsl";
-  version = "2.6.5";
+  version = "2.6.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygsl";
     repo = "pygsl";
     tag = "v${version}";
-    hash = "sha256-o1bJUebv9nP7oMI/UscLe7Bya82wwl3NPr8WerZ1K9I=";
+    hash = "sha256-rr34Xvnwq5OvZUa2BqkpUgj8w1GGgKUMxVHDioJ7G0o=";
   };
 
   nativeBuildInputs = [
@@ -31,14 +31,6 @@ buildPythonPackage rec {
     gsl
   ];
 
-  patches = [
-    # Fix gcc 15 -Wincompatible-pointer-types errors in arraycopy.c.
-    (fetchpatch2 {
-      url = "https://src.fedoraproject.org/rpms/pygsl/raw/c35177ef7f8f5104a2b96a87d909248140ee6009/f/pygsl-incompatible-pointer.patch";
-      hash = "sha256-o7hZScnRqD7rxRn2EOxoys2F1U4GVOS9BmcxjTsh/vc=";
-    })
-  ];
-
   build-system = [
     meson-python
     numpy
