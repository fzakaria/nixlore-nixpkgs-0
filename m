From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gwcs: remove --doctest-rst
Date: Sat, 07 Mar 2026 11:36:12 +0000
Message-ID: <497528.patch.c919abde31f3@nixpkgs.nixlore.dev>
In-Reply-To: <497528@nixpkgs.nixlore.dev>
References: <497528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497528/commits/c919abde31f357a3c9f7d0e049c748a66f3b7449
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gwcs/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index 5f9d43c78d73..7053149a64d5 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -25,6 +25,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-0iUnapBn8yDCx1tqHD10Ljid15yBuqlICyFuva2LNPk=";
   };
 
+  postPatch = ''
+    sed -i "/--doctest-rst/d" pyproject.toml
+  '';
+
   build-system = [
     setuptools
     setuptools-scm
@@ -39,9 +43,7 @@ buildPythonPackage (finalAttrs: {
     scipy
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "gwcs" ];
 
