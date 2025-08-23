From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bonsai: 1.5.3 -> 1.5.4
Date: Sat, 23 Aug 2025 03:16:02 +0000
Message-ID: <436063.patch.d46d689c862c@nixpkgs.nixlore.dev>
In-Reply-To: <436063@nixpkgs.nixlore.dev>
References: <436063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436063/commits/d46d689c862cb2ad010c22ee3afda6133dafafaa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noirello/bonsai/compare/v1.5.3...v1.5.4

Changelog: https://github.com/noirello/bonsai/blob/v1.5.4/CHANGELOG.rst
---
 pkgs/development/python-modules/bonsai/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/bonsai/default.nix b/pkgs/development/python-modules/bonsai/default.nix
index ad14127686ce..d2d0d18f187a 100644
--- a/pkgs/development/python-modules/bonsai/default.nix
+++ b/pkgs/development/python-modules/bonsai/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   cyrus_sasl,
@@ -14,17 +13,14 @@
 
 buildPythonPackage rec {
   pname = "bonsai";
-  version = "1.5.3";
-
-  disabled = pythonOlder "3.8";
-
+  version = "1.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "noirello";
     repo = "bonsai";
-    rev = "v${version}";
-    hash = "sha256-SAP/YeWqow5dqXlXDzjnTWIfJhMwVeZSSUfWr1Mgmng=";
+    tag = "v${version}";
+    hash = "sha256-1AKdayvkRIY8F9UhuEvGg3uboYh7A/4BkmJ11RkYI9w=";
   };
 
   build-system = [ setuptools ];
@@ -60,7 +56,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "bonsai" ];
 
   meta = {
-    changelog = "https://github.com/noirello/bonsai/blob/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/noirello/bonsai/blob/${src.tag}/CHANGELOG.rst";
     description = "Python 3 module for accessing LDAP directory servers";
     homepage = "https://github.com/noirello/bonsai";
     license = lib.licenses.mit;
