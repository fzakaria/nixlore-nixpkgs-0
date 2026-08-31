From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.deprecation: migrate to pyproject
Date: Mon, 31 Aug 2026 14:52:56 +0000
Message-ID: <558429.patch.223a74cfb31c@nixpkgs.nixlore.dev>
In-Reply-To: <558429@nixpkgs.nixlore.dev>
References: <558429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558429/commits/223a74cfb31ce1625650051c03fc3396f94c4a39
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/deprecation/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/deprecation/default.nix b/pkgs/development/python-modules/deprecation/default.nix
index b1ac6b317eba..20824b8ae8e0 100644
--- a/pkgs/development/python-modules/deprecation/default.nix
+++ b/pkgs/development/python-modules/deprecation/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   fetchpatch,
+  setuptools,
   packaging,
   unittestCheckHook,
 }:
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "deprecation";
   version = "2.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -26,7 +27,9 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ packaging ];
+  build-system = [ setuptools ];
+
+  dependencies = [ packaging ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
