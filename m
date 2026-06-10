From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyscss: migrate to pyproject
Date: Wed, 10 Jun 2026 18:07:16 +0000
Message-ID: <530446.patch.db9fe4c23f30@nixpkgs.nixlore.dev>
In-Reply-To: <530446@nixpkgs.nixlore.dev>
References: <530446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530446/commits/db9fe4c23f3044f8db22a64e526653b99c6cc64c
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscss/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyscss/default.nix b/pkgs/development/python-modules/pyscss/default.nix
index 26e9bdec6d3f..278aa7b1c247 100644
--- a/pkgs/development/python-modules/pyscss/default.nix
+++ b/pkgs/development/python-modules/pyscss/default.nix
@@ -3,13 +3,14 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  setuptools,
   six,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyscss";
   version = "1.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -20,9 +21,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-z0y4z+/JE6rZWHAvps/taDZvutyVhxxs2gMujV5rNu4=";
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
 
-  propagatedBuildInputs = [ six ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   # Test suite is broken.
   # See https://github.com/Kronuz/pyScss/issues/415
