From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.pyemd: 1.0.0 -> 2.0.0
Date: Tue, 14 Jul 2026 15:38:49 +0000
Message-ID: <541843.patch.8be19173ac8b@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/8be19173ac8bdeb36a8a0ed59b98f5a93e26822d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wmayner/pyemd/releases/tag/2.0.0
---
 pkgs/development/python-modules/pyemd/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyemd/default.nix b/pkgs/development/python-modules/pyemd/default.nix
index 4ac6e9155541..7958bc874723 100644
--- a/pkgs/development/python-modules/pyemd/default.nix
+++ b/pkgs/development/python-modules/pyemd/default.nix
@@ -6,6 +6,7 @@
   numpy,
   oldest-supported-numpy,
   packaging,
+  pot,
   pytestCheckHook,
   setuptools-scm,
   setuptools,
@@ -13,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "pyemd";
-  version = "1.0.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-tCta57LRWx1N7mOBDqeYo5IX6Kdre0nA62OoTg/ZAP4=";
+    hash = "sha256-FZaflENcK+mOajakkwfINm49/BpnASrMMG6SyQtQP+U=";
   };
 
   build-system = [
@@ -33,7 +34,10 @@ buildPythonPackage rec {
     packaging
   ];
 
-  dependencies = [ numpy ];
+  dependencies = [
+    numpy
+    pot
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
