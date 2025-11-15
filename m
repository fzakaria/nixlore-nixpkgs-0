From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.types-awscrt: remove disabled
Date: Sat, 15 Nov 2025 22:19:48 +0000
Message-ID: <462060.patch.9aff82470503@nixpkgs.nixlore.dev>
In-Reply-To: <462060@nixpkgs.nixlore.dev>
References: <462060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462060/commits/9aff82470503405104588e7ab5ab4fe4cb769dd4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-awscrt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/types-awscrt/default.nix b/pkgs/development/python-modules/types-awscrt/default.nix
index 69dbecefa95e..d4a9f4a9dc0f 100644
--- a/pkgs/development/python-modules/types-awscrt/default.nix
+++ b/pkgs/development/python-modules/types-awscrt/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pythonOlder,
   setuptools,
 }:
 
@@ -11,8 +10,6 @@ buildPythonPackage rec {
   version = "0.28.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchPypi {
     pname = "types_awscrt";
     inherit version;
@@ -23,6 +20,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "awscrt-stubs" ];
 
+  # Module has no tests
+  doCheck = false;
+
   meta = with lib; {
     description = "Type annotations and code completion for awscrt";
     homepage = "https://github.com/youtype/types-awscrt";
