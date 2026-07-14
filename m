From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.gwcs: add pytest-doctestplus to test deps
Date: Tue, 14 Jul 2026 15:39:03 +0000
Message-ID: <541843.patch.3099bd3f2268@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/3099bd3f2268b30002649d7e423bdc7409906963
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ERROR: Unknown config option: doctest_plus
---
 pkgs/development/python-modules/gwcs/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index 7053149a64d5..d808f4bdd6bc 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -7,6 +7,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   numpy,
+  pytest-doctestplus,
   pytestCheckHook,
   scipy,
   setuptools-scm,
@@ -43,7 +44,10 @@ buildPythonPackage (finalAttrs: {
     scipy
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-doctestplus
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "gwcs" ];
 
