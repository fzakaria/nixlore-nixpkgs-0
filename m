From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylsp-mypy: switch to PyPI for newest versions
Date: Sun, 12 Jul 2026 17:17:14 +0000
Message-ID: <541116.patch.2bfb5dc0decf@nixpkgs.nixlore.dev>
In-Reply-To: <541116@nixpkgs.nixlore.dev>
References: <541116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541116/commits/2bfb5dc0decfa9c00ccceaa341477cf3af544383
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/python-lsp/pylsp-mypy/issues/113 for context
---
 .../python-modules/pylsp-mypy/default.nix          | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pylsp-mypy/default.nix b/pkgs/development/python-modules/pylsp-mypy/default.nix
index 2aa61e09cb20..303995c0d783 100644
--- a/pkgs/development/python-modules/pylsp-mypy/default.nix
+++ b/pkgs/development/python-modules/pylsp-mypy/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
 
   # build-system
   setuptools,
@@ -17,11 +17,10 @@ buildPythonPackage (finalAttrs: {
   version = "0.7.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "python-lsp";
-    repo = "pylsp-mypy";
-    tag = finalAttrs.version;
-    hash = "sha256-rS0toZaAygNJ3oe3vfP9rKJ1A0avIdp5yjNx7oGOB4o=";
+  src = fetchPypi {
+    pname = "pylsp_mypy";
+    inherit (finalAttrs) version;
+    hash = "sha256-6U9THUzlIyIsKvdHGr45bP60zDxLGB1URi+21VPh4LM=";
   };
 
   build-system = [ setuptools ];
@@ -42,8 +41,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Mypy plugin for the Python LSP Server";
-    homepage = "https://github.com/python-lsp/pylsp-mypy";
-    changelog = "https://github.com/python-lsp/pylsp-mypy/releases/tag/${finalAttrs.version}";
+    homepage = "https://pypi.org/project/pylsp-mypy/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ cpcloud ];
   };
