From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.cirq-ionq: migrate to finalAttrs
Date: Wed, 19 Aug 2026 16:09:07 +0000
Message-ID: <554353.patch.6b4f23e90380@nixpkgs.nixlore.dev>
In-Reply-To: <554353@nixpkgs.nixlore.dev>
References: <554353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554353/commits/6b4f23e90380f3210e51bf3e135c5ec7da8830e1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cirq-ionq/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-ionq/default.nix b/pkgs/development/python-modules/cirq-ionq/default.nix
index 21d95a5a7858..1ba075c0dea0 100644
--- a/pkgs/development/python-modules/cirq-ionq/default.nix
+++ b/pkgs/development/python-modules/cirq-ionq/default.nix
@@ -7,18 +7,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cirq-ionq";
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
@@ -42,4 +40,4 @@ buildPythonPackage rec {
     # DeprecationWarning: decompose_to_device was used but is deprecated.
     "test_decompose_operation_deprecated"
   ];
-}
+})
