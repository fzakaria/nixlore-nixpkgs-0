From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.before-after: migrate to pyproject
Date: Sat, 06 Jun 2026 08:46:15 +0000
Message-ID: <528721.patch.08cf3d9531e4@nixpkgs.nixlore.dev>
In-Reply-To: <528721@nixpkgs.nixlore.dev>
References: <528721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528721/commits/08cf3d9531e45dc02bd78e0ff5f499b60461baa1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/before-after/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/before-after/default.nix b/pkgs/development/python-modules/before-after/default.nix
index af65c35dc576..692af2f66298 100644
--- a/pkgs/development/python-modules/before-after/default.nix
+++ b/pkgs/development/python-modules/before-after/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchPypi,
   fetchpatch,
+  setuptools,
   pytestCheckHook,
   lib,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "before-after";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "before_after";
@@ -29,6 +30,8 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "before_after" ];
