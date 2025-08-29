From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.treelib: fix build
Date: Fri, 29 Aug 2025 11:41:12 +0000
Message-ID: <438230.patch.dc683065d9bd@nixpkgs.nixlore.dev>
In-Reply-To: <438230@nixpkgs.nixlore.dev>
References: <438230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438230/commits/dc683065d9bd488008f56e8b7c5928563300001a
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was broken since the automated upgrade in #431074 as 1.8.0 now uses
poetry to build instead of setuptools.
---
 pkgs/development/python-modules/treelib/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/treelib/default.nix b/pkgs/development/python-modules/treelib/default.nix
index 77b3fc634047..d0e25cbc1caf 100644
--- a/pkgs/development/python-modules/treelib/default.nix
+++ b/pkgs/development/python-modules/treelib/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  poetry-core,
   six,
   pytestCheckHook,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "treelib";
   version = "1.8.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "caesar0301";
@@ -20,6 +21,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ six ];
 
+  build-system = [ poetry-core ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "treelib" ];
