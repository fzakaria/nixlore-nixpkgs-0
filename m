From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.petl: cleanup
Date: Tue, 04 Aug 2026 11:05:17 +0000
Message-ID: <549102.patch.84bc1d156edb@nixpkgs.nixlore.dev>
In-Reply-To: <549102@nixpkgs.nixlore.dev>
References: <549102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549102/commits/84bc1d156edb14143f1f8999049090a940ee86db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petl/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
index fadcfca9d596..2f8985ca97c5 100644
--- a/pkgs/development/python-modules/petl/default.nix
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -2,9 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+
+  # build-system
   setuptools,
   setuptools-scm,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -29,9 +33,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [
-    "petl"
-  ];
+  pythonImportsCheck = [ "petl" ];
 
   meta = {
     homepage = "https://github.com/petl-developers/petl";
