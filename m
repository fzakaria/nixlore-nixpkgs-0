From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.git-sweep: modernize and migrate to pyproject
Date: Fri, 22 May 2026 00:57:01 +0000
Message-ID: <522869.patch.d19f8d866a32@nixpkgs.nixlore.dev>
In-Reply-To: <522869@nixpkgs.nixlore.dev>
References: <522869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522869/commits/d19f8d866a32dd78e2b3d2c159bf65a67cc107e2
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/git-sweep/default.nix          | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/git-sweep/default.nix b/pkgs/development/python-modules/git-sweep/default.nix
index e6f842343335..bbf3f44d5b48 100644
--- a/pkgs/development/python-modules/git-sweep/default.nix
+++ b/pkgs/development/python-modules/git-sweep/default.nix
@@ -3,22 +3,21 @@
   buildPythonPackage,
   fetchPypi,
   gitpython,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "git-sweep";
   version = "0.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-zSnxw3JHsFru9fOZSJZX+XOu144uJ0DaIKYlAtoHV7M=";
   };
 
-  propagatedBuildInputs = [ gitpython ];
-
-  # Module has no tests
-  doCheck = false;
+  build-system = [ setuptools ];
+  dependencies = [ gitpython ];
 
   pythonImportsCheck = [ "gitsweep" ];
 
@@ -29,4 +28,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pSub ];
   };
-}
+})
