From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bcrypt: use finalAttrs
Date: Wed, 02 Dec 2026 17:16:57 +0000
Message-ID: <596715.patch.b3bfe727b8a6@nixpkgs.nixlore.dev>
In-Reply-To: <596715@nixpkgs.nixlore.dev>
References: <596715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596715/commits/b3bfe727b8a62a69e682d14e1a0395cee509589a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcrypt/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index 38d88245253c..2f8fff3db723 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -16,7 +16,7 @@
   twisted,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bcrypt";
   version = "5.1.0";
   pyproject = true;
@@ -24,13 +24,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "bcrypt";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-wGZb9lIB7hMHgBrEnMzTo9wjPejLtyVC1a5jfJp7+oE=";
   };
 
   cargoRoot = "src/_bcrypt";
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
@@ -65,10 +65,10 @@ buildPythonPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/pyca/bcrypt/blob/${src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/pyca/bcrypt/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Modern password hashing for your software and your servers";
     homepage = "https://github.com/pyca/bcrypt/";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
