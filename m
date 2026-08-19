From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Pakcges.cirq-aqt: migrate to finalAttrs
Date: Wed, 19 Aug 2026 16:09:05 +0000
Message-ID: <554353.patch.c2a2dce5e3a0@nixpkgs.nixlore.dev>
In-Reply-To: <554353@nixpkgs.nixlore.dev>
References: <554353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554353/commits/c2a2dce5e3a0518fb06d8a081cb76a366bd51075
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cirq-aqt/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-aqt/default.nix b/pkgs/development/python-modules/cirq-aqt/default.nix
index e14be31559b1..1cac281082cb 100644
--- a/pkgs/development/python-modules/cirq-aqt/default.nix
+++ b/pkgs/development/python-modules/cirq-aqt/default.nix
@@ -7,18 +7,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cirq-aqt";
   pyproject = true;
   inherit (cirq-core) version src meta;
 
-  sourceRoot = "${src.name}/${pname}";
+  sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "requests"
-  ];
+  pythonRelaxDeps = [ "requests" ];
 
   dependencies = [
     cirq-core
@@ -37,4 +35,4 @@ buildPythonPackage rec {
     # No need to test the version number
     "cirq_aqt/_version_test.py"
   ];
-}
+})
