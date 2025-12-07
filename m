From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyupgrade: 3.21.1 -> 3.21.2
Date: Sun, 07 Dec 2025 00:02:00 +0000
Message-ID: <468572.patch.fafaf811d620@nixpkgs.nixlore.dev>
In-Reply-To: <468572@nixpkgs.nixlore.dev>
References: <468572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468572/commits/fafaf811d620a8597449e2b6d7b2a1c5189591d6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asottile/pyupgrade/compare/v3.21.1...v3.21.2
---
 .../python-modules/pyupgrade/default.nix            | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyupgrade/default.nix b/pkgs/development/python-modules/pyupgrade/default.nix
index ba8440a8597b..c087eb95de61 100644
--- a/pkgs/development/python-modules/pyupgrade/default.nix
+++ b/pkgs/development/python-modules/pyupgrade/default.nix
@@ -4,24 +4,25 @@
   fetchFromGitHub,
   pythonOlder,
   pytestCheckHook,
+  setuptools,
   tokenize-rt,
 }:
 
 buildPythonPackage rec {
   pname = "pyupgrade";
-  version = "3.21.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "3.21.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "asottile";
     repo = "pyupgrade";
     rev = "v${version}";
-    hash = "sha256-zbj1NvD74LawB1GIchLtWI/x4iHIHepxu2+5S74vPdo=";
+    hash = "sha256-u4iudzPhVuAOS9cL3z6FCVpWKJZHg7UGpe9aHnN7Byc=";
   };
 
-  propagatedBuildInputs = [ tokenize-rt ];
+  build-system = [ setuptools ];
+
+  dependencies = [ tokenize-rt ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
