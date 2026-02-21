From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shared: 0.0.27 -> 0.0.32
Date: Sat, 21 Feb 2026 21:04:26 +0000
Message-ID: <492864.patch.a9d61ddd7df6@nixpkgs.nixlore.dev>
In-Reply-To: <492864@nixpkgs.nixlore.dev>
References: <492864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492864/commits/a9d61ddd7df6a68025118e4b4c502827e5763ab6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing version requires a package we haven't packaged yet,
and the new one doesn't.

But the new one isn't tagged on GitHub. (And the changelog no longer exists.)

Fixes build failure on staging-next.
---
 pkgs/development/python-modules/shared/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/shared/default.nix b/pkgs/development/python-modules/shared/default.nix
index 25802258b13d..16a5510d0872 100644
--- a/pkgs/development/python-modules/shared/default.nix
+++ b/pkgs/development/python-modules/shared/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   kvf,
   paradict,
   probed,
@@ -10,14 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shared";
-  version = "0.0.27";
+  version = "0.0.32";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "pyrustic";
-    repo = "shared";
-    tag = finalAttrs.version;
-    hash = "sha256-5O/eaVL83gWoh0msparEjcTU+5K532f495OVwkoyJO8=";
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-cwityVwNqxTQyZY1zYBJ0fAEzH/vc5bT/kcyPDTsWMY=";
   };
 
   build-system = [ setuptools ];
@@ -36,7 +34,6 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Data exchange and persistence based on human-readable files";
     homepage = "https://github.com/pyrustic/shared";
-    changelog = "https://github.com/pyrustic/shared/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
